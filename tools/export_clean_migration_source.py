import csv
import json
import re
import shutil
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path


REPO = Path(__file__).resolve().parents[1]
SOURCE_ROOT = REPO / "decrypted_full_apk" / "assets" / "GameResources"
GAME_ROOT = SOURCE_ROOT / "trssgshz"
APKTOOL_GAME_ROOT = REPO / "apktool" / "assets" / "GameResources" / "trssgshz"
OUT_ROOT = REPO / "migration_source" / "trssgshz_clean_source"
ENGINE_OUT_ROOT = Path(r"D:\ccz_tactics_engine\build\legacy_exports\trssgshz_clean_source")

DISABLED_MENU_NAMES = {
    "firstpay",
    "signactivity",
    "yunying",
    "fund",
    "rank",
    "giftpush",
    "turn1",
    "turn2",
    "return1",
    "return2",
    "gonggao",
    "youxiang",
}

DISABLED_JSON_FILES = {
    "assist_trgames.json": [],
    "dynamic.json": [],
    "dic_youmiVideoBonus.json": [],
    "turn_config.json": [],
    "dic_randturn.json": [],
}

BRAWL_MARKERS = ("乱斗", "涔辨枟")
HEAVY_DIRS = ("img", "Musics", "Sounds", "Scenes", "globalres")
SMALL_COPY_DIRS = ("json", "terrainJson", "Scenes_json")
URL_RE = re.compile(r"https?://[^\s\"'<>()]+", re.IGNORECASE)
SECRETISH_KEYS = {
    "wxsecret",
    "wxappid",
    "wxmchid",
    "leancloudappid",
    "leancloudkey",
    "talkingdataappid",
    "talkingdatachannelid",
    "buglysdkappid_android",
    "buglysdkappid_ios",
    "servercertproductenv",
    "servercertdevelopenv",
    "ktplaykeyios",
    "ktplaysecretios",
    "ktplaykeyandroid",
    "ktplaysecretandroid",
}


def read_text(path: Path) -> str:
    return path.read_text(encoding="utf-8-sig")


def strip_line_comments(text: str) -> str:
    return re.sub(r"(?m)^\s*//.*(?:\r?\n|$)", "", text)


def read_json(path: Path):
    return json.loads(strip_line_comments(read_text(path)))


def write_json(path: Path, value) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + "\n", encoding="utf-8", newline="\n")


def write_text(path: Path, value: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(value, encoding="utf-8", newline="\n")


def reset_generated_dir(path: Path, expected: Path) -> None:
    resolved = path.resolve()
    if resolved != expected.resolve():
        raise RuntimeError(f"refusing to reset unexpected output path: {path}")
    if path.exists():
        shutil.rmtree(path)
    path.mkdir(parents=True, exist_ok=True)


def compact_menu(menu):
    kept = [item for item in menu if item.get("name") not in DISABLED_MENU_NAMES]
    next_pos = {}
    for item in kept:
        pos_type = item.get("posType")
        next_pos[pos_type] = next_pos.get(pos_type, 0) + 1
        item["pos"] = next_pos[pos_type]
    return kept


def trpay_by_id(trpay):
    return {item["charge_id"]: item for item in trpay}


def normalize_good_charge(good_charge):
    for item in good_charge:
        item["is_display"] = 1
        item["rebuy"] = 1
        item["gk_id"] = 1
        item["level_strict"] = 1
    return good_charge


def ensure_buy_charge_entries(buy_charge, products):
    by_charge = {item.get("charge_id"): item for item in buy_charge}
    for charge_id in ("trssgshz01", "trssgshz02"):
        if charge_id in by_charge:
            continue
        product = products[charge_id]
        buy_charge.append(
            {
                "id": 10000 + int(charge_id[-2:]),
                "content": clean_product_title(product.get("subject", charge_id)),
                "charge_id": charge_id,
            }
        )
    return sorted(buy_charge, key=lambda item: item["id"])


def has_brawl_text(value) -> bool:
    return any(marker in str(value) for marker in BRAWL_MARKERS)


def remove_brawl_stages(stages):
    return [item for item in stages if not has_brawl_text(item.get("stageMode", ""))]


def remove_brawl_achievements(achievements):
    return [item for item in achievements if not has_brawl_text(item.get("name", "")) and not has_brawl_text(item.get("detail", ""))]


def remove_brawl_achievement_types(types):
    return [item for item in types if not has_brawl_text(item.get("name", ""))]


def clean_product_title(title: str) -> str:
    title = title.replace("同人圣三国蜀汉传-", "")
    title = title.replace("同人圣三国蜀汉传", "圣三国蜀汉传")
    title = title.replace("《心悦Game》", "")
    title = title.replace("心悦Game", "")
    title = title.strip(" -")
    return title or "商品"


def ios_product_ids(product) -> list[str]:
    ids = []
    for channel in product.get("channel", []):
        ios_id = channel.get("ios_productID")
        if ios_id and ios_id not in ids:
            ids.append(ios_id)
    return ids


def product_kind(charge_id: str, item_shop_ids: set[str], unlock_ids: set[str]) -> str:
    if charge_id in unlock_ids:
        return "unlock_shop"
    if charge_id in item_shop_ids:
        return "item_shop"
    return "product_catalog"


def fulfillment_hint(charge_id: str, title: str) -> dict:
    if charge_id == "trssgshz01":
        return {"type": "unlock_game"}
    if charge_id == "trssgshz02":
        return {"type": "unlock_stage_lock"}
    yuanbao = re.search(r"元宝x(\d+)", title)
    if yuanbao:
        return {"type": "currency", "currency": "yuanbao", "amount": int(yuanbao.group(1))}
    if "礼盒" in title:
        return {"type": "bundle"}
    if "专属套装" in title:
        return {"type": "exclusive_equipment_bundle"}
    return {"type": "manual_review"}


def build_products(products, good_charge, buy_charge):
    item_shop_ids = {item["charge_id"] for item in good_charge}
    unlock_ids = {item["charge_id"] for item in buy_charge}
    rows = []
    for charge_id in sorted(products):
        product = products[charge_id]
        legacy_title = product.get("subject", charge_id)
        title = clean_product_title(legacy_title)
        price_fen = product.get("price", 0)
        rows.append(
            {
                "product_id": charge_id,
                "legacy_charge_id": charge_id,
                "kind": product_kind(charge_id, item_shop_ids, unlock_ids),
                "title": title,
                "legacy_title": legacy_title,
                "price_fen": price_fen,
                "price_yuan": round(float(price_fen) / 100.0, 2),
                "image": product.get("img", ""),
                "legacy_ios_product_ids": ios_product_ids(product),
                "fulfillment": fulfillment_hint(charge_id, title),
                "source": "trpay.json",
            }
        )
    return rows


def sanitize_urls(value):
    if isinstance(value, dict):
        return {k: sanitize_urls(v) for k, v in value.items()}
    if isinstance(value, list):
        return [sanitize_urls(v) for v in value]
    if isinstance(value, str):
        return "" if URL_RE.search(value) else value
    return value


def sanitize_brand_text(value):
    if isinstance(value, dict):
        return {k: sanitize_brand_text(v) for k, v in value.items()}
    if isinstance(value, list):
        return [sanitize_brand_text(v) for v in value]
    if isinstance(value, str):
        return value.replace("《心悦Game》", "").replace("心悦Game", "").replace("同人工作室", "")
    return value


def sanitize_config_value(key: str, value):
    lowered = key.lower()
    if lowered in SECRETISH_KEYS:
        return "" if isinstance(value, str) else False
    if isinstance(value, str) and URL_RE.search(value):
        return ""
    return sanitize_brand_text(sanitize_urls(value))


def clean_function_config():
    config = read_json(SOURCE_ROOT / "function.txt")
    for key in list(config):
        config[key] = sanitize_config_value(key, config[key])
    config.update(
        {
            "GameName": "圣三国蜀汉传",
            "GamePath": "trssgshz",
            "PackageName": "com.ccz.trssgshz",
            "EncryptResource": False,
            "EnableTalkingData": False,
            "EnableKTPlay": False,
            "LoginLayerVisible": False,
            "OpenTransactionOrder": False,
            "OpenThirdLogin": False,
            "offlineMode": True,
        }
    )
    return config


def offline_init_config():
    return [
        {
            "isUseNewHotUpdate": 0,
            "isCheckUpdate": 0,
            "isCheckHotUpdate": 0,
            "isCheckForceUpdate": 0,
            "checkUpdate": 0,
            "checkHotUpdate": 0,
            "checkForceUpdate": 0,
            "forceUpdate": 0,
            "hotUpdate": 0,
            "skipUpdate": 1,
            "offlineMode": 1,
            "ENVIRONMENT_TYPE": 0,
            "updateSeverUrl": "",
            "updateSeverUrl_test": "",
            "updateSeverUrl_oversea_test": "",
            "updateSeverUrl_oversea": "",
            "TRGE_GAME_VERSION": "999.99.99",
            "TRGE_GAME_RESOURCEVERSION": 999999,
        }
    ]


def clean_const_developer_use():
    raw = read_json(GAME_ROOT / "json" / "const_developer_use.json")
    clean = sanitize_urls(raw)
    for obj in clean if isinstance(clean, list) else [clean]:
        if not isinstance(obj, dict):
            continue
        for key in list(obj):
            if "url" in key.lower() or "server" in key.lower() or "cert" in key.lower():
                obj[key] = ""
            if key.lower() in SECRETISH_KEYS:
                obj[key] = ""
    return clean


def clean_trpay(trpay):
    clean = []
    for product in trpay:
        item = json.loads(json.dumps(product, ensure_ascii=False))
        item["subject"] = clean_product_title(item.get("subject", item.get("charge_id", "商品")))
        clean.append(item)
    return clean


def terrain_relative_image(value: str) -> str:
    normalized = value.replace("\\", "/")
    marker = "/trssgshz/"
    if marker in normalized:
        return normalized.split(marker, 1)[1]
    hm = "/HM/"
    if hm in normalized:
        return "img/HM/" + normalized.rsplit("/", 1)[-1]
    return normalized.rsplit("/", 1)[-1]


def clean_terrain_json(value):
    if isinstance(value, dict) and isinstance(value.get("img"), str):
        value["img"] = terrain_relative_image(value["img"])
    return sanitize_urls(value)


def copy_small_sources(clean_root: Path, commerce_root: Path, report: dict) -> None:
    for dirname in SMALL_COPY_DIRS:
        src_dir = GAME_ROOT / dirname
        dst_dir = clean_root / "GameResources" / "trssgshz" / dirname
        dst_dir.mkdir(parents=True, exist_ok=True)
        for src in src_dir.rglob("*"):
            if src.is_dir():
                continue
            rel = src.relative_to(src_dir)
            dst = dst_dir / rel
            dst.parent.mkdir(parents=True, exist_ok=True)
            if dirname in ("json", "terrainJson") and src.suffix.lower() == ".json":
                try:
                    value = read_json(src)
                    if dirname == "terrainJson":
                        value = clean_terrain_json(value)
                    else:
                        value = sanitize_brand_text(sanitize_urls(value))
                    write_json(dst, value)
                except Exception:
                    shutil.copy2(src, dst)
            else:
                shutil.copy2(src, dst)

    json_dir = clean_root / "GameResources" / "trssgshz" / "json"
    trpay = read_json(GAME_ROOT / "json" / "trpay.json")
    products_by_id = trpay_by_id(trpay)

    menu = read_json(GAME_ROOT / "json" / "menu_config.json")
    new_menu = compact_menu(menu)
    write_json(json_dir / "menu_config.json", new_menu)
    report["menu_removed"] = len(menu) - len(new_menu)
    report["menu_removed_names"] = sorted({item.get("name") for item in menu} - {item.get("name") for item in new_menu})

    write_json(json_dir / "trpay.json", clean_trpay(trpay))

    good_charge = normalize_good_charge(read_json(GAME_ROOT / "json" / "good_charge.json"))
    buy_charge = ensure_buy_charge_entries(read_json(GAME_ROOT / "json" / "buy_charge.json"), products_by_id)
    write_json(json_dir / "good_charge.json", good_charge)
    write_json(json_dir / "buy_charge.json", buy_charge)
    report["good_charge_visible_ids"] = [item["charge_id"] for item in good_charge]
    report["buy_charge_ids"] = [item["charge_id"] for item in buy_charge]

    stages = read_json(GAME_ROOT / "json" / "dic_gk.json")
    new_stages = remove_brawl_stages(stages)
    write_json(json_dir / "dic_gk.json", new_stages)
    report["brawl_stages_removed"] = len(stages) - len(new_stages)

    achievement_types = read_json(GAME_ROOT / "json" / "dic_achievementType.json")
    new_achievement_types = remove_brawl_achievement_types(achievement_types)
    write_json(json_dir / "dic_achievementType.json", new_achievement_types)
    report["brawl_achievement_types_removed"] = len(achievement_types) - len(new_achievement_types)

    achievements = read_json(GAME_ROOT / "json" / "dic_achievement.json")
    new_achievements = remove_brawl_achievements(achievements)
    write_json(json_dir / "dic_achievement.json", new_achievements)
    report["brawl_achievements_removed"] = len(achievements) - len(new_achievements)

    for filename, replacement in DISABLED_JSON_FILES.items():
        write_json(json_dir / filename, replacement)

    write_json(json_dir / "const_developer_use.json", clean_const_developer_use())
    report["disabled_json_files"] = sorted(DISABLED_JSON_FILES)
    report["migration_shop_product_ids"] = sorted(products_by_id)

    products = build_products(products_by_id, good_charge, buy_charge)
    write_json(commerce_root / "products.json", products)
    write_products_csv(commerce_root / "products.csv", products)
    write_json(commerce_root / "legacy_trpay_source.json", trpay)
    write_json(commerce_root / "legacy_good_charge_source.json", read_json(GAME_ROOT / "json" / "good_charge.json"))
    write_json(commerce_root / "legacy_buy_charge_source.json", read_json(GAME_ROOT / "json" / "buy_charge.json"))


def write_products_csv(path: Path, products: list[dict]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fields = [
        "product_id",
        "kind",
        "title",
        "price_fen",
        "price_yuan",
        "image",
        "legacy_ios_product_ids",
        "fulfillment_type",
        "fulfillment_amount",
    ]
    with path.open("w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=fields)
        writer.writeheader()
        for product in products:
            fulfillment = product["fulfillment"]
            writer.writerow(
                {
                    "product_id": product["product_id"],
                    "kind": product["kind"],
                    "title": product["title"],
                    "price_fen": product["price_fen"],
                    "price_yuan": product["price_yuan"],
                    "image": product["image"],
                    "legacy_ios_product_ids": "|".join(product["legacy_ios_product_ids"]),
                    "fulfillment_type": fulfillment.get("type", ""),
                    "fulfillment_amount": fulfillment.get("amount", ""),
                }
            )


def scan_text_hits(root: Path, patterns: list[re.Pattern]) -> list[dict]:
    hits = []
    for path in root.rglob("*"):
        rel_parts = path.relative_to(root).parts
        if rel_parts and rel_parts[0] == "indexes":
            continue
        if not path.is_file() or path.suffix.lower() not in {".json", ".txt", ".xml", ".md", ".csv"}:
            continue
        try:
            text = path.read_text(encoding="utf-8")
        except UnicodeDecodeError:
            continue
        for i, line in enumerate(text.splitlines(), start=1):
            for pattern in patterns:
                if pattern.search(line):
                    hits.append({"path": str(path.relative_to(root)).replace("\\", "/"), "line": i, "text": line[:240]})
                    break
    return hits


def is_preserved_product_id_hit(hit: dict) -> bool:
    text = hit["text"]
    path = hit["path"]
    if "com.bantu.trssgshz" not in text:
        return False
    return (
        path.startswith("commerce/")
        or path.endswith("/trpay.json")
        or path.endswith("legacy_trpay_source.json")
    )


def count_bgt1_magic(root: Path) -> int:
    count = 0
    for path in root.rglob("*"):
        if not path.is_file():
            continue
        try:
            with path.open("rb") as f:
                if f.read(4) == b"BGT1":
                    count += 1
        except OSError:
            continue
    return count


def heavy_asset_summary() -> tuple[list[dict], list[dict]]:
    summary = []
    rows = []
    for dirname in HEAVY_DIRS:
        src_dir = GAME_ROOT / dirname
        if not src_dir.exists():
            continue
        files = list(src_dir.rglob("*"))
        total = 0
        ext_counts = Counter()
        file_count = 0
        for path in files:
            if not path.is_file():
                continue
            size = path.stat().st_size
            total += size
            file_count += 1
            ext_counts[path.suffix.lower() or "<none>"] += 1
            rows.append(
                {
                    "asset_group": dirname,
                    "relative_path": str(path.relative_to(GAME_ROOT)).replace("\\", "/"),
                    "bytes": size,
                }
            )
        summary.append(
            {
                "asset_group": dirname,
                "source_path": str(src_dir),
                "files": file_count,
                "bytes": total,
                "megabytes": round(total / 1024 / 1024, 2),
                "extensions": dict(sorted(ext_counts.items())),
            }
        )
    return summary, rows


def write_asset_index(path: Path, rows: list[dict]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=["asset_group", "relative_path", "bytes"])
        writer.writeheader()
        writer.writerows(rows)


def write_readme(clean_root: Path, manifest: dict) -> None:
    readme = f"""# 圣三国蜀汉传 Clean Migration Source

这个目录是从本机已解密的旧 APK 资源导出的迁移源，不需要联网，不依赖旧引擎的 BGT1 资源加密。

## 内容

- `clean/GameResources/`: 清理后的明文表、地形、脚本源。
- `commerce/products.json`: 商城商品清单，保留 `trssgshz01` 到 `trssgshz19`。
- `commerce/products.csv`: 同一份商品清单，方便人工核对。
- `indexes/heavy_assets_index.csv`: 图片、音乐、音效等大资源索引，不重复复制 900MB 资源。
- `manifest.json`: 本次导出审计结果。

## 已清理

- `function.txt` 中 `EncryptResource=false`，登录层、第三方登录、订单通道、统计开关改为离线。
- 强更/热更 `init.json` 改为离线配置，所有更新服务器 URL 为空。
- `const_developer_use.json`、协议/广告/论坛等 URL 已置空。
- 首充、签到、运营、排行、邮件、转盘等旧菜单入口从 `menu_config.json` 清掉，商城 `shangcheng` 保留。
- 乱斗相关关卡/成就条目清理，旧转盘/视频奖励/联运推荐文件置为空数组。
- 商品 ID 和价格保留，旧 iOS product ID 只作为迁移字段保存在商品清单里。

## 大资源

大资源仍以明文形式保留在：

`{GAME_ROOT}`

本导出只写索引，避免再复制一份大包。需要真正打包进新引擎时，按 `indexes/heavy_assets_index.csv` 从上面的目录取文件。

## 快速核对

- 商品数量：{manifest["commerce"]["product_count"]}
- 清理后 URL 命中：{manifest["audit"]["clean_url_hits"]}
- 可见旧品牌名命中：{manifest["audit"]["visible_studio_name_hits"]}
- 仅商品 ID 保留命中：{manifest["audit"]["preserved_product_id_hits"]}
- 清理后 BGT1 命中：{manifest["audit"]["clean_bgt1_files"]}
"""
    write_text(clean_root / "README.md", readme)


def mirror_to_engine(clean_root: Path) -> None:
    ENGINE_OUT_ROOT.parent.mkdir(parents=True, exist_ok=True)
    shutil.copytree(clean_root, ENGINE_OUT_ROOT, dirs_exist_ok=True)


def main() -> None:
    reset_generated_dir(OUT_ROOT, REPO / "migration_source" / "trssgshz_clean_source")
    clean_root = OUT_ROOT / "clean"
    commerce_root = OUT_ROOT / "commerce"
    report: dict = {}
    copy_small_sources(clean_root, commerce_root, report)

    write_json(clean_root / "GameResources" / "function.txt", clean_function_config())
    write_json(clean_root / "GameResources" / "def_encrypt" / "init.json", offline_init_config())

    asset_summary, asset_rows = heavy_asset_summary()
    write_asset_index(OUT_ROOT / "indexes" / "heavy_assets_index.csv", asset_rows)

    url_hits = scan_text_hits(OUT_ROOT, [URL_RE])
    raw_studio_hits = scan_text_hits(
        OUT_ROOT,
        [
            re.compile(r"同人工作室"),
            re.compile(r"心悦Game"),
            re.compile(r"\bBantu\b", re.IGNORECASE),
            re.compile(r"\bbantu\b", re.IGNORECASE),
        ],
    )
    preserved_product_id_hits = [hit for hit in raw_studio_hits if is_preserved_product_id_hit(hit)]
    studio_hits = [hit for hit in raw_studio_hits if not is_preserved_product_id_hit(hit)]
    bgt1_count = count_bgt1_magic(OUT_ROOT)

    products = read_json(OUT_ROOT / "commerce" / "products.json")
    manifest = {
        "generated_at": datetime.now(timezone.utc).isoformat(),
        "source": {
            "decrypted_game_root": str(GAME_ROOT),
            "apktool_game_root": str(APKTOOL_GAME_ROOT),
            "note": "No network access is required to reproduce this export.",
        },
        "outputs": {
            "canonical": str(OUT_ROOT),
            "engine_mirror": str(ENGINE_OUT_ROOT),
        },
        "commerce": {
            "product_count": len(products),
            "product_ids": [product["product_id"] for product in products],
        },
        "cleanup": report,
        "heavy_assets": asset_summary,
        "audit": {
            "clean_url_hits": len(url_hits),
            "visible_studio_name_hits": len(studio_hits),
            "preserved_product_id_hits": len(preserved_product_id_hits),
            "clean_bgt1_files": bgt1_count,
        },
    }
    write_json(OUT_ROOT / "manifest.json", manifest)
    write_json(OUT_ROOT / "indexes" / "clean_url_hits.json", url_hits)
    write_json(OUT_ROOT / "indexes" / "studio_name_review_hits.json", studio_hits)
    write_json(OUT_ROOT / "indexes" / "preserved_product_id_hits.json", preserved_product_id_hits)
    write_readme(OUT_ROOT, manifest)
    reset_generated_dir(ENGINE_OUT_ROOT, Path(r"D:\ccz_tactics_engine\build\legacy_exports\trssgshz_clean_source"))
    mirror_to_engine(OUT_ROOT)
    print(json.dumps(manifest, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
