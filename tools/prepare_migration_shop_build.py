import json
from pathlib import Path


ROOT = Path(r"E:\trssgshz_reverse_repo\apktool\assets\GameResources\trssgshz\json")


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


def read_json(name):
    with (ROOT / name).open("r", encoding="utf-8-sig") as f:
        return json.load(f)


def write_json(name, value):
    with (ROOT / name).open("w", encoding="utf-8-sig", newline="\n") as f:
        json.dump(value, f, ensure_ascii=False, indent=2)
        f.write("\n")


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
                "content": product.get("subject", charge_id),
                "charge_id": charge_id,
            }
        )
    return sorted(buy_charge, key=lambda item: item["id"])


def remove_brawl_stages(stages):
    return [item for item in stages if item.get("stageMode") != "乱斗"]


def remove_brawl_achievements(achievements):
    return [
        item
        for item in achievements
        if "乱斗" not in str(item.get("name", ""))
        and "乱斗" not in str(item.get("detail", ""))
    ]


def remove_brawl_achievement_types(types):
    return [item for item in types if "乱斗" not in str(item.get("name", ""))]


def build_migration_shop_manifest(products, good_charge, buy_charge):
    item_shop_ids = {item["charge_id"] for item in good_charge}
    unlock_ids = {item["charge_id"] for item in buy_charge}
    rows = []
    for charge_id in sorted(products):
        product = products[charge_id]
        kind = "item_shop" if charge_id in item_shop_ids else "unlock_shop"
        if charge_id not in item_shop_ids and charge_id not in unlock_ids:
            kind = "product_catalog"
        rows.append(
            {
                "charge_id": charge_id,
                "shop_kind": kind,
                "subject": product.get("subject", charge_id),
                "price_fen": product.get("price", 0),
                "price_yuan": round(float(product.get("price", 0)) / 100.0, 2),
                "source": "trpay.json",
            }
        )
    return rows


def main():
    report = {}

    menu = read_json("menu_config.json")
    new_menu = compact_menu(menu)
    write_json("menu_config.json", new_menu)
    report["menu_removed"] = len(menu) - len(new_menu)
    report["menu_removed_names"] = sorted(
        {item.get("name") for item in menu} - {item.get("name") for item in new_menu}
    )

    trpay = read_json("trpay.json")
    products = trpay_by_id(trpay)

    good_charge = read_json("good_charge.json")
    write_json("good_charge.json", normalize_good_charge(good_charge))
    report["good_charge_visible_ids"] = [item["charge_id"] for item in good_charge]

    buy_charge = read_json("buy_charge.json")
    buy_charge = ensure_buy_charge_entries(buy_charge, products)
    write_json("buy_charge.json", buy_charge)
    report["buy_charge_ids"] = [item["charge_id"] for item in buy_charge]

    stages = read_json("dic_gk.json")
    new_stages = remove_brawl_stages(stages)
    write_json("dic_gk.json", new_stages)
    report["brawl_stages_removed"] = len(stages) - len(new_stages)

    achievement_types = read_json("dic_achievementType.json")
    new_achievement_types = remove_brawl_achievement_types(achievement_types)
    write_json("dic_achievementType.json", new_achievement_types)
    report["brawl_achievement_types_removed"] = len(achievement_types) - len(new_achievement_types)

    achievements = read_json("dic_achievement.json")
    new_achievements = remove_brawl_achievements(achievements)
    write_json("dic_achievement.json", new_achievements)
    report["brawl_achievements_removed"] = len(achievements) - len(new_achievements)

    migration_shop = build_migration_shop_manifest(products, good_charge, buy_charge)
    write_json("migration_shop_products.json", migration_shop)
    report["migration_shop_product_ids"] = [item["charge_id"] for item in migration_shop]

    report_path = Path(r"E:\trssgshz_reverse_repo\dist\migration_shop_cleanup_report.json")
    report_path.parent.mkdir(parents=True, exist_ok=True)
    with report_path.open("w", encoding="utf-8", newline="\n") as f:
        json.dump(report, f, ensure_ascii=False, indent=2)
        f.write("\n")

    print(json.dumps(report, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
