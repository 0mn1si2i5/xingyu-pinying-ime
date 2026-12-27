# 兴语拼英输入法（Xingyu Pinying IME）

[下载 v1.1.0（含两款桌面字体）](https://github.com/0mn1si2i5/xingyu-pinying-ime/releases/download/v1.1.0/xingyu-pinying-ime-v1.1.0.zip) · [配套网页字体](https://github.com/0mn1si2i5/xingyu-sans/releases/tag/v1.1.0)

**请同时更新字体和输入法。** 装好后用全拼、简拼或英语输入。候选栏可切换中英文释义。输入新字后若看到方框，请在目标软件里选择 Xingyu Sans Text 或 Xingyu Sans Display，并重新打开文档。

本版收录《外星来信》构建 27436188 的 **1,351 个游戏字**。[查七个新字](https://xingyu-translator.envorn.com/#appendix=1)。

旧 1,344 字的码位不变。比较、腔吸、腔喷、寄生虫、铭记、希望、预测七字按新版游戏重画。旧信里的「铭记」仍是「铭记」，升级字体就能看到新写法。看旧截图要留意，旧「铭记」和旧「希望」的构形，现在分别用来写「回忆」和「预测」。

新字已经出现在游戏里。它们的码位由本项目参照 [windlandneko 社区规则](https://github.com/windlandneko/xingyu/tree/v1.4) 暂定，尚未经社区登记。交换含新字的纯文本时，请让对方也更新字体，并在正文外注明 `xy-27436188-p1`。日后若码位有变，可依据 [encoding.json](encoding.json) 中的稳定词条 ID 转换。请勿仅凭字形批量替换。

| 新字 | 暂定码位 | 全拼 | 简拼 | 英语 |
|---|---|---|---|---|
| 有用的 | U+F715A | `youyong`、`youyongde` | `yy`、`yyd` | `useful` |
| 无用的 | U+F715B | `wuyong`、`wuyongde` | `wy`、`wyd` | `useless` |
| 危险 | U+F715C | `weixian` | `wx` | `danger` |
| 安全 | U+F715D | `anquan` | `aq` | `safety`、`safe` |
| 回忆 | U+F7538 | `huiyi` | `hy` | `recall` |
| 信使 | U+F7619 | `xinshi` | `xs` | `messenger` |
| 咬 | U+F750A | `yao` | — | `bite` |

新字排在原候选之后。键入 `yao` 仍先看到「药」，用 `bite` 可以直接打「咬」。原词表继续使用 `xingyu`，新字表 `xingyu_p1` 会随它一起加载，无须另选方案。

## macOS 鼠须管

1. 安装[鼠须管](https://rime.im/)，在系统设置的「键盘」里添加输入法。
2. 解压下载包，在解压目录的终端运行 `./install-macos.sh --install-font`。脚本把要替换的文件备份到 `~/Library/Application Support/Xingyu/`。保留已有主词表、用户词库和个人设置。如已有自定义方案，请留意终端提示。仅需要复制文件，暂不部署时可再加 `--no-reload`。
3. 选中鼠须管，在方案菜单中选「兴语拼英」。升级原有自定义方案时仍用原名。输入 `huiyi` 应看到「回忆」。没有出现时，从鼠须管菜单选择「重新部署」。

## Windows 小狼毫

1. 右键安装 `fonts` 里的两份 TTF 文件，按提示更新旧字体。备份小狼毫用户文件夹中的兴语方案和个人配置。
2. 新装请将 `xingyu.schema.yaml`、`xingyu.dict.yaml`、`xingyu_p1.schema.yaml`、`xingyu_p1.dict.yaml` 和 `opencc` 文件夹复制到小狼毫用户文件夹。升级 v1.0.0 时保留原 `xingyu.dict.yaml` 和用户词库，安装新版主方案、新字表及其方案。若修改过主方案，可保留主方案文件，将 `upgrade.custom.yaml.example` 中的配置合并到 `xingyu.custom.yaml` 的 `patch` 下。自定义过候选释义时，只把 `opencc/xingyu_gloss.txt` 最后七行中缺少的字追加到原文件。
3. 参照 `default.custom.yaml` 与 `weasel.custom.yaml` 合并设置，在小狼毫菜单选择「重新部署」。选择「兴语拼英」，试打 `xinshi` 查「信使」。

## 常用输入

- 全拼或简拼可试 `wenhou`、`wh`，英语可试 `greet`。三种输入都能找到「问候」。
- 数字键 1–8 选字，减号和等号翻页，空格确认首选。候选栏推荐用 Xingyu Sans Text，标题可选 Xingyu Sans Display。
- [在线词典](https://xingyu-translator.envorn.com/)可直接查字、复制和写信。

## 版权与使用边界

输入法配置与原创说明文档适用 [MIT 许可](LICENSE)。两款字体仅供个人学习与非商业使用，原始字形版权归 Artless Games。详见 [字体声明](FONT_NOTICE.md) 和 [第三方说明](THIRD_PARTY_NOTICES.md)。
