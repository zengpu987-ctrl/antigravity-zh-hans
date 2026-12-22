# Antigravity 中文汉化补漏包

给 Google Antigravity 的简体中文**补充翻译名单**，配合
[Antigravity-Hans](https://github.com/yuexps/Antigravity-Hans) 的「自定义翻译名单」使用。

Antigravity-Hans 的内置词典已覆盖大部分界面，但 Antigravity 2.42.0 仍有一些英文残留。
本仓库把这些条目补齐，做到界面文案基本全中文。

## 覆盖内容

- 首页 3 条推荐任务引导语
- 设置页：`PREFERENCES`、`Environments` 以及 4 条设置项说明
- 自动化页空状态与连接提示
- 运行位置菜单、无障碍 aria-label 文案
- 17 条插件市场说明文案 + 若干分类名

完整名单见 [`custom-translations.txt`](custom-translations.txt)。

## 安装

1. 先安装 Antigravity-Hans（见其 README），确认 `~/.local/bin/antigravity-hans` 存在。
2. 把 `custom-translations.txt` 放到 **antigravity-hans 可执行文件同目录**：

   ```bash
   cp custom-translations.txt ~/.local/bin/custom-translations.txt
   ```

3. 重新加载汉化监视（动态模式）：

   ```bash
   antigravity-hans --stop
   launchctl kickstart -k gui/$(id -u)/com.antigravity.hans.daemon
   ```

   没装后台守护时，改为重新运行 `antigravity-hans --app`。

也可以直接运行 `bash install.sh`：它会备份已有名单、复制新名单并重启守护。

## 名单格式

每行一条，整段匹配（不区分大小写）：

```text
# 英文 = 译文
Query research databases for recent papers on a topic = 检索研究数据库，查找某主题的最新论文
```

- 只写英文（不带 `=`）表示「保留原文不翻译」。
- 自定义名单优先级高于内置词典。
- 修改名单后同样要 `--stop` 后重连才生效。

## 已知限制

- 插件/技能卡片中的插件名与分类名受 Antigravity-Hans 的「受保护名称」规则保护，
  会保持英文（多为品牌名，建议保留）。
- 文案适配 Antigravity 2.42.0，新版本可能新增待译条目。
- 译文为社区补充，与 Google 无关。

## License

MIT
