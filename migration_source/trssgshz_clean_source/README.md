# 圣三国蜀汉传 Clean Migration Source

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

`E:\trssgshz_reverse_repo\decrypted_full_apk\assets\GameResources\trssgshz`

本导出只写索引，避免再复制一份大包。需要真正打包进新引擎时，按 `indexes/heavy_assets_index.csv` 从上面的目录取文件。

## 快速核对

- 商品数量：19
- 清理后 URL 命中：0
- 可见旧品牌名命中：0
- 仅商品 ID 保留命中：72
- 清理后 BGT1 命中：0
