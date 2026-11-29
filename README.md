# discourse-kuu-theme

京圈（https://kyotooo.com ，京都大学学生的中文论坛）的主题组件「KUU 自定义组件」。叠加在第三方主题 FKB Pro 上，FKB Pro 本身的代码不改。

## 里面有什么

| 文件 | 内容 |
|---|---|
| `common/common.scss` | 评分帖书签、顶部分类筛选（含快捷分类按钮的样式）、卡片预览一行、隐藏新话题小蓝点、手机上插件表单全屏 |
| `javascripts/discourse/api-initializers/quick-categories.gjs` | 「全部 ▾」下拉框右边的快捷分类按钮（二手市场、评分中心） |
| `javascripts/discourse/api-initializers/mobile-bottom-bar.gjs` | 手机底栏：首页、二手、中间「+」发帖、评分、我的；代替 FKB Pro 列表页的悬浮按钮 |
| `settings.yml` | `quick_category_ids`：快捷按钮显示哪些分类；`bottom_bar_*`：手机底栏的分类、文字和图标 |

注册后等待页的倒计时、「重新发送」按钮和提示，2026-10-20 起由京大邮箱插件（discourse-kuu-kyoto-email `23ebf86`）负责，这里不再管。

品牌配色（从 Logo 取样）：藏青 `#0A2D56`、樱花粉 `#ED8690`、浅雾蓝 `#C0D1E4`、米白 `#FCF9F2`，自定义颜色优先用这几个。

## 小游戏入口

当前方案保持草稿，游戏部署与论坛集成方式待确认。通过 `games_enabled` 启用电脑侧栏和手机社区菜单的独立小游戏链接，默认关闭。请先部署游戏，再将正式 HTTPS 地址填入 `games_url`。入口文字和图标可配置；安装、启用与回退步骤见 [小游戏入口说明](docs/games-entry.md)。

## 怎么参与开发

1. 从 `main` 开一个分支，改完推上来，开 PR
2. PR 里写清楚：改了什么、为什么、电脑和手机上的截图
3. `main` 受保护：必须走 PR，David 批准后才能合并
4. 合并后由 David 在论坛后台（外观 → 组件 → KUU 自定义组件 →「检查更新」/「更新」）拉取，**合并不会自动上线**
5. 提交前跑 `pnpm install && pnpm lint`；GitHub 上的 CI 会再查一遍。给 Claude Code 的说明见 `CLAUDE.md`

### 本地预览

- 用 Discourse 官方的 [discourse_theme](https://github.com/discourse/discourse_theme) 命令行，把改动实时同步到**自己的本地开发环境**里预览：`discourse_theme watch .`
- 不要同步到线上论坛
- 改动要在电脑和手机宽度下都看一遍

### 规则

- 只改这个组件，不改 FKB Pro
- 选择器尽量窄，只影响要改的地方；每段 CSS 开头写注释：做什么、为什么、日期
- 不引入外部脚本和字体
- 和插件配合的地方（比如等待页和京大邮箱插件），先看对应插件的 README
