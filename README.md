# 兴语拼英输入法（Xingyu Pinying IME）

面向《外星来信》（Message From Aliens）玩家的免费 Rime 输入法方案，支持**汉语拼音（全拼 / 简拼）**与**英语词头**双向输入 1,344 个游戏正式兴语字，并附候选释义注释。

## 配套字体：Xingyu Sans

本方案包随附 `Xingyu Sans` 两个视尺寸切面（仅含 1,344 个游戏正式字，兼容社区 PUA 码位 `U+F7000–U+F7FFF`）：

- **`XingyuSansText-Regular.ttf`**（正文 / 输入法候选栏默认，28px 及以下清晰易读）
- **`XingyuSansDisplay-Regular.ttf`**（大字展示，36px 及以上标题更清瘦利落）

## macOS（鼠须管 Squirrel）安装

1. 安装鼠须管：`brew install --cask squirrel`，并在「系统设置 → 键盘 → 输入法」添加鼠须管。
2. 在本目录运行：
   ```sh
   ./install-macos.sh --install-font
   ```
   如已安装 Xingyu Sans，可省去 `--install-font`。若提示已有 `default.custom.yaml` 或 `squirrel.custom.yaml`，按终端输出将配置合并后在鼠须管菜单点击「重新部署」。
3. 切换到鼠须管，按 `Ctrl + ``（反引号）打开方案菜单并选择「**兴语拼英**」。

## Windows（小狼毫 Weasel）安装

1. 安装 `fonts/XingyuSansText-Regular.ttf`（建议一并安装 `fonts/XingyuSansDisplay-Regular.ttf`）。
2. 将 `xingyu.schema.yaml`、`xingyu.dict.yaml` 和整个 `opencc/` 目录复制到小狼毫用户文件夹。
3. 参照 `default.custom.yaml` 与 `weasel.custom.yaml` 合并配置，点击「重新部署」后选择「**兴语拼英**」。

## 输入示例

- 汉语全拼 / 简拼：`xingren` / `xr` → 兴人（合称），`wenhou` / `wh` → 问候，`chuxian` → 出现／产生，`ling` / `yi` → 0（零）/ 1（一）
- 英语词头：`greet` → 问候，`appear` → 出现／产生，`zero` / `one` → 0 / 1，`water` → 水
- 操作：数字键 `1–8` 选词，`-` / `=` 翻页，空格上屏首项，方案菜单可切换是否显示释义注释。目标应用需选择 `Xingyu Sans Text` 或 `Xingyu Sans Display` 才能显示兴语字形。

## 相关项目

- 免费兴语社区解读词典：https://xingyu-translator.envorn.com/
- 配套屏幕字体（Xingyu Sans）：https://github.com/0mn1si2i5/xingyu-sans

## 版权与使用边界

- 本输入法方案配置、词表生成脚本与原创文档采用 MIT 许可（详见 `LICENSE`）。
- 随附字体 `Xingyu Sans` **不采用 OFL 或 MIT**，原始字形设计版权归 **Artless Games**（《外星来信》），私用区码位兼容 **windlandneko** 社区约定，仅供玩家个人学习与非商业使用（详见 `FONT_NOTICE.md` 与 `THIRD_PARTY_NOTICES.md`）。
