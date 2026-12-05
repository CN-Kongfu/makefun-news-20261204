# 2026 年 12 月 4 日：一张图看世界

[![make.fun 赏金](https://make.fun/badge/news-image-20261204.svg)](https://make.fun/bounty/news-image-20261204)
[![排名](https://make.fun/badge/news-image-20261204/CN-Kongfu/makefun-news-20261204/rank.svg)](https://make.fun/bounty/news-image-20261204)
[![奖励](https://make.fun/badge/news-image-20261204/CN-Kongfu/makefun-news-20261204/reward.svg)](https://make.fun/bounty/news-image-20261204)

以原创插图和短标题呈现 2026 年 12 月 4 日六条跨地区新闻，参赛任务是 [Sum up 4 December's world news in one image](https://make.fun/bounty/news-image-20261204)。

![2026 年 12 月 4 日世界新闻信息图](entry.png)

## 内容与来源

六个选题覆盖海湾地区、台湾与美国、乌克兰、刚果（金）、古巴和日本。具体报道链接、首次发表时间及措辞边界见 [SOURCES.md](SOURCES.md)。全部图形均由代码绘制，不使用新闻照片、第三方插画或其他参赛作品。

## 离线运行

使用 Node.js 22，程序仅调用标准库，不安装依赖，不访问网络。默认写入 `/output/entry.png`；本地可指定输出目录：

```powershell
$env:MAKEFUN_OUTPUT_DIR = 'out'
node main.ts
```

仓库保存最终 PNG，入口程序校验文件头、尺寸与大小后原样输出，连续两次运行应得到相同的 SHA-256。

## 重新绘图

在装有 Windows PowerShell 和系统字体的 Windows 上执行：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools/render.ps1
```

绘图脚本使用系统自带的 `System.Drawing`；它只用于制作图片，比赛容器无需运行它。最终参赛以提交版本中的 `entry.png` 字节为准。

## 许可

代码与原创成品采用 MIT 许可证。新闻报道只作为事实来源，其原文和图片不包含在仓库内。参赛和获奖图片的展示遵循赏金条款。
