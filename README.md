# 乐玩游戏盒 Game Box

一个**单文件、离线、免登录、无广告**的游戏合集。网页版、APK、Windows 桌面版共用同一套代码，核心就是一个自包含的 `index.html`。

- 当前版本：**1.4.4**
- 包名：`com.doubao.gamebox`
- minSdk 21 / targetSdk 33
- 网页源码约 104 KB，APK 约 170 KB
- 23 款游戏全部手写实现，不搬运任何第三方游戏资源

## 版本说明

1.4.x 起内核换成全新自研的游戏引擎：

- 1.4.0 – 1.4.3：网页小游戏聚合版（外链 + 全国榜），已归档到分支 [`legacy-1.4.3`](../../tree/legacy-1.4.3)，历史 release 仍可下载
- **1.4.4**：全新内核，23 款本地游戏，全程离线可玩

## 内置游戏（23 款）

| 分组 | 游戏 |
| --- | --- |
| 棋类 | 五子棋、井字棋、四子棋、黑白棋、**国际象棋**（电脑对战） |
| 模拟经营 | 模拟城市、模拟人生、农场小镇、**经营超市**、**经营学校**、**经营商场** |
| 生存 | 荒岛求生 |
| 街机 | 经典贪吃蛇、打砖块、躲避陨石 |
| 休闲 | 打地鼠、水果消消乐 |
| 益智 | 2048、扫雷、记忆翻牌、推箱子、迷你数独、迷宫逃亡 |

## 功能

- **双控制方案**：贪吃蛇 / 迷宫 / 推箱子支持十字键与虚拟摇杆，「我的 → 控制方式」一键切换。
- **本机存档**：最高分、金币、昵称全部存在 `localStorage`，断网、关页面都不丢。
- **金币系统**：每局 +20，每日上限 200。
- **全国排行榜**：可选 Supabase 后端，按游戏查 Top 30；不配也能正常玩。
- **两个 Tab**：底部只留「游戏 / 我的」，不堆快捷入口。

## 三种形态

### 网页版

下载 `index.html`，双击用浏览器打开即可。电脑端也可以直接用 `desktop/` 里的启动脚本。

### 安卓 APK

```bash
export ANDROID_SDK=$HOME/android-sdk
export KEYSTORE=$HOME/apkbuild/release.jks KS_PASS=*** KEY_PASS=*** KEY_ALIAS=***
export VERSION_CODE=25 VERSION_NAME=1.4.4
bash android/build.sh
```

先用 `keytool` 生成自己的 keystore。产物在 `dist/gamebox-1.4.4.apk`。

### Windows 桌面版

见 `windows/` 目录，打包成独立 exe，双击即开，不依赖浏览器。

## 代码结构

整个盒子就是 `index.html`，分四块：

1. `<style>` — 全部 CSS，紫白配色，无外部字体。
2. 存储与路由 — `coin()` / `best()` / `openGame(id)` / `renderHome()` / `renderMe()`。
3. `reg({ id, name, tag, desc, init })` — 游戏注册表，`ctx` 提供 `info/score/coin/timer/stopTimers`。
4. 各游戏自己的逻辑。

加一款新游戏：

```js
reg({ id: 'mygame', name: '我的游戏', tag: '休闲', desc: '一句话玩法', init: function (body, ctx) {
  // body 是容器 DOM
  // ctx.score(100) 结算
}});
```

## 已知不足

- 国际象棋没做王车易位和吃过路兵；AI 只算一层，棋力很弱。
- 经营类（超市 / 学校 / 商场）数值平衡偏粗糙。
- 摇杆连续转向只在桌面浏览器验证过，老安卓机型可能需要调试。

## 许可证

[MIT](LICENSE)。代码可自由使用、修改、商用，保留版权声明即可。
