<div align="center">

# 🚫 该应用已停止更新

<h2>此项目已停止维护，可能无法使用</h2>

</div>

> **注意：** 本仓库不再更新，作者已停止维护。应用内的全国排行榜、网页小游戏等联网功能可能已失效，APK 也可能出现无法打开网页的情况。历史版本仍可在 Releases 中下载，但不保证可用。

---

# 乐玩游戏盒 Game Box

一个**单文件、离线、无权限**的安卓小游戏合集。网页版与 APK 同一套代码：核心就是一个自包含的 `index.html`，安卓端用一个 WebView 壳把它装进 APK。

- 版本：1.4.3
- 包名：`com.doubao.gamebox`
- minSdk 21 / targetSdk 33
- 体积约 170 KB（不含 SDK）
- 内置**中文 / English** 一键切换（右上角 `EN` / `中文`，选择记在 localStorage）
- 1.2.8 起为了可选的全国榜，manifest 声明了 `INTERNET`；**不配置 CFG 时应用不发起任何网络请求**，1.2.7 及更早版本为完全零权限

## 两种形态

| 形态 | 怎么用 | 说明 |
|---|---|---|
| **手机版** | 装 `*.apk` | WebView 壳把同一个 `index.html` 装进 APK，无需浏览器 |
| **电脑版** | 解压 `desktop-*.zip`，双击启动脚本 | 用 Edge / Chrome 以独立窗口打开，窗口居中成卡片；也可直接拖进浏览器 |

代码是同一份：`index.html`。电脑版目录 `desktop/` 只是多了一份启动脚本和说明。

## 功能

**启动流程**（严格按此顺序）

1. 引擎风开场页（灰底 Logo，约 2 秒）
2. 8+ 适龄提示（每次启动都显示，约 3.6 秒自动关闭，也可手动点掉）
3. 隐私政策弹窗（首次启动弹出，点“同意”后写入 `localStorage`，之后不再弹）
4. 起名字（首次进入必须填，2–8 字，全网不能重名；名字即账号，之后可在「我的账户」里改）
5. 两个底部入口：**游戏**（八款本地游戏 + 70 款网页小游戏）/ **我的**（账号、金币、投诉、成绩、排行榜、设置）
6. 八选一入口：**棋盘类游戏** / **水果消消乐** / **经典贪吃蛇** / **水管工** / **疯狂水世界** / **沙威玛传奇** / **地铁跑酷** / **经典马里奥 · 下水道**
6. 进入具体游戏，每个游戏首次进入有一次新手引导

**在线时长实力榜（本机榜 + 可选的全国榜）**

全国榜走 Supabase 免费版，代码里留了两行配置（`CFG.url` / `CFG.anon`），不填就只显示本机榜。开通步骤见 `全国榜开通教程.md`。

- 记录每局游戏的在离线时长，按单局时长排序展示本机 Top 8，并给出累计在线、单局最长、今日时长
- 段位按单局最长判定：青铜 → 白银（10 分钟）→ 黄金（30 分钟）→ 铂金（60 分钟）→ 王者（120 分钟）
- 数据只存在设备本地（localStorage），不上传、不联网、不需要服务器；单局待满 20 秒才上榜
- 昵称在首次进入时必填，最多 8 字，不允许与云端已登记的名字重复

**四个 AI 棋类**（均为纯前端实现，无服务端）

| 游戏 | AI 策略 |
|---|---|
| 五子棋 | 启发式棋型评分（活四/冲四/活三加权），攻守分取最大值 |
| 井字棋 | Minimax 全搜索，理论不败 |
| 四子棋 | Negamax + Alpha-Beta 剪枝，默认 5 层 |
| 黑白棋 | 翻转规则 + 角位/边位权重评估 |

**经典贪吃蛇**（1.3.2 拆分为独立游戏，1.3.7 改名）

- 18×18 棋盘，吃苹果 +10，每吃 4 个加速一次；撞墙或咬到自己即结束
- 电脑方向键 / WASD、空格暂停；手机滑动或点虚拟方向键；最高分存本地

**水管工**（1.3.2 新增，横版闯关）

- ← → 移动、空格 / ↑ 跳；跳过水管、踩扁小怪 +150、捡金币 +50，跑到终点旗通关 +300
- 三颗心，被小怪撞侧面掉一颗，掉光就结束；最高分存本地

- 18×18 棋盘，吃蘑菇 +10、吃金色星星 +30，每吃 4 个食物加速一档
- 撞四边水管或咬到自己即结束，最高分记在本地
- 电脑：方向键 / WASD 转向，空格暂停；手机：滑动屏幕或点虚拟方向键

**疯狂水世界**（1.3.7 重做：海上建造）

- 海面上漂来木头和鱼，点一下就收进仓库；攒够 **5 木头 + 3 鱼**点「盖屋子」建一间海上小屋（+120 分），最多 8 间
- HUD 上那条粉色是**饥饿值**，随时间下降，吃鱼 +12 回一点；饿了就结束，分数 = 存活时长 + 收集 + 盖屋
- 电脑鼠标点、手机手指点，都能玩

**沙威玛传奇**（1.3.7 新增）

- 顾客按顺序点 4 种料（🫓饼 / 🥩肉 / 🥬菜 / 🧄酱 / 🧅葱 / 🌶️辣），你按同样顺序点下方 6 个食材键
- 点对叠一层，4 层叠完进账；点错整单重来；每单限时 18 秒，赶走 3 个顾客就打烊
- 连击越多，每单金币越高（10 / 13 / 16 …），金币就是本局成绩

**地铁跑酷**（1.3.7 新增）

- 三条跑道左右换道，**上滑跳栏板、下滑钻横梁**，同轨撞上即结束
- 速度随时间递增，顺路捡金币 +12；成绩 = 距离分 + 金币分
- 手机滑动或点底部三个键；电脑 ← / → 换道，↑ 跳，↓ 钻

**经典马里奥 · 下水道**（1.3.7 新增）

- 复用水管工引擎的下水道主题关卡：深蓝夜色、土褐地面、暗绿水管
- 管道更密、砖块更悬、小怪更多，终点旗提前到 2820；玩法同水管工（三颗心、踩小怪 +150、金币 +50）

**我的账户**（1.3.3 新增）

- 首页右上角 👤：头像首字、昵称、加入日期、五款游戏最高分（贪吃蛇 / 水管工 / 疯狂水世界 / 沙威玛传奇 / 地铁跑酷）、累计在线、上榜条数
- 可改名字（同样查重）、导出游戏日志、清空本机数据（二次确认）

**1.3.6 移除两款**：旧版「疯狂水世界」（接珍珠躲水球）与`木筏求生`已删除；1.3.7 的「疯狂水世界」是全新重做的海上建造玩法。

**金币 / 商店**（1.3.5 新增）

- 每天上线自动领 100 金币，同一台设备一天只能领一次；金币**不能充值、不能购买**
- 金币商店：贪吃蛇 5 种肤色、4 款头像框、4 种背景、3 套水管工皮肤，买过永久保留
- 首页新增「宝贝回家」公益入口；启动时自动检查 GitHub 新版本并提示下载

**投诉 / 反馈**（1.3.4 新增）

- 「我的账户 → 投诉 / 反馈」：写 4–300 字，直接发到云端，管理员网页后台能看到
- 网络不通时先存本机队列，下次启动自动补发
- 后台：口令 + 手机号登录，按文本相似度把同类投诉自动归成一组，避免刷屏

**出 bug 导出游戏日志**（1.3.1 新增）

- 首页右上角 🐞，自动记录启动环境（版本、语言、机型、屏幕、本地设置）、页面切换、排行榜上报、全国榜失败、贪吃蛇结束，外加控制台报错、未捕获异常、前后台切换
- 一键**复制**或**下载 .txt**，遇到闪退 / 卡住 / 分数异常直接把这段发出来

**水果消消乐**

- 8×8 棋盘、6 种水果，交换相邻方块，三连（含**斜向**）消除，级联下落、死局自动重排
- 四种模式：经典 / 休闲 / 挑战 / 人机对战
- 人机对战：AI 每 3.2 秒在共享棋盘上自动走一步最优解，先到 800 分者胜
- 连击倍率：每连续消除一次 +0.1，上限 ×2.0，跨回合保留
- 提示、重新开始、音效开关
- 开局生成时禁止出现预成型的斜向三连

## 历史版本下载

每个版本都有独立的 Release，安装包统一用同一把正式签名密钥重签，可直接覆盖安装。

| 版本 | 说明 | 手机版 APK | 电脑版 |
|---|---|---|---|
| 1.4.3 | 免登录小游戏站点 8 个 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.4.3/lewan-gamebox-1.4.3.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.4.3/desktop-1.4.3.zip) |
| 1.4.2 | 小游戏独立页 + 公益条上移 + 修复 http 打不开 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.4.2/lewan-gamebox-1.4.2.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.4.2/desktop-1.4.2.zip) |
| 1.4.1 | 卡片标离线/联网 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.4.1/lewan-gamebox-1.4.1.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.4.1/desktop-1.4.1.zip) |
| 1.4.0 | 版本号 1.4.0 + 管理台可清除指定玩家数据 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.4.0/lewan-gamebox-1.4.0.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.4.0/desktop-1.4.0.zip) |
| 1.3.10 | 70 款网络小游戏并入「游戏」页 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.10/lewan-gamebox-1.3.10.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.10/desktop-1.3.10.zip) |
| 1.3.9 | 通关 +50 金币（每天上限 250）+ 小游戏页 28 款 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.9/lewan-gamebox-1.3.9.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.9/desktop-1.3.9.zip) |
| 1.3.8 | 底部「游戏 / 我的」两入口 + 三款玩法剧情章节 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.8/lewan-gamebox-1.3.8.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.8/desktop-1.3.8.zip) |
| 1.3.7 | 移植水世界 / 沙威玛 / 地铁跑酷 + 马里奥下水道 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.7/lewan-gamebox-1.3.7.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.7/desktop-1.3.7.zip) |
| 1.3.6 | 移除疯狂水世界、木筏求生 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.6/lewan-gamebox-1.3.6.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.6/desktop-1.3.6.zip) |
| 1.3.5 | 金币 + 商店 + 公益入口 + 自动更新 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.5/lewan-gamebox-1.3.5.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.5/desktop-1.3.5.zip) |
| 1.3.4 | 投诉入口 + 网页管理台 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.4/lewan-gamebox-1.3.4.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.4/desktop-1.3.4.zip) |
| 1.3.3 | 起名账号 + 我的账户 + 水世界 / 木筏 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.3/lewan-gamebox-1.3.3.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.3/desktop-1.3.3.zip) |
| 1.3.2 | 贪吃蛇 / 水管工拆分 + 横版闯关 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.2/lewan-gamebox-1.3.2.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.2/desktop-1.3.2.zip) |
| 1.3.1 | 水管工贪吃蛇 + 出 bug 导出游戏日志 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.1/lewan-gamebox-1.3.1.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.1/desktop-1.3.1.zip) |
| 1.3.0 | 电脑版 + 中英切换 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.0/lewan-gamebox-1.3.0.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.3.0/desktop-1.3.0.zip) |
| 1.2.9 | 全国榜接通 Supabase，`INTERNET` 权限 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.2.9/lewan-gamebox-1.2.9.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.2.9/desktop-1.2.9.zip) |
| 1.2.8 | 本机榜 / 全国榜双页，预置后端配置 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.2.8/lewan-gamebox-1.2.8.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.2.8/desktop-1.2.8.zip) |
| 1.2.7 | 在线时长实力榜（纯本地、零权限） | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.2.7/lewan-gamebox-1.2.7.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.2.7/desktop-1.2.7.zip) |
| 1.2.6 | 8+ 适龄提示页，改用正式签名 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.2.6/lewan-gamebox-1.2.6.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.2.6/desktop-1.2.6.zip) |
| 1.2.5 | 入口重排 + 各棋新手引导 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.2.5/lewan-gamebox-1.2.5.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.2.5/desktop-1.2.5.zip) |
| 1.2.4 | 重构为「乐玩游戏盒」，加入四个 AI 棋类 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.2.4/lewan-gamebox-1.2.4.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.2.4/desktop-1.2.4.zip) |
| 1.2.3 | 斜向三连、连击倍率、四档模式、人机抢分 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.2.3/fruitmatch-1.2.3.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.2.3/desktop-1.2.3.zip) |
| 1.0 | 首个版本，单游戏水果消消乐 | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.0/fruitmatch-1.0.apk) | [下载](https://github.com/ZhouBaiGao/game-box/releases/download/v1.0/desktop-1.0.zip) |

全部版本的源码快照（23 个版本，每版含`源码/`+ 版本信息）：[all-versions-source.zip](https://github.com/ZhouBaiGao/game-box/releases/download/v1.4.3/all-versions-source-1.4.3.zip)

## 目录结构

```
game-box/
├── index.html                  # 全部游戏逻辑（HTML + CSS + JS，单文件自包含）
├── legacy/
│   └── 水果消消乐.html          # 早期单游戏版本，仅作历史留档
├── android/
│   ├── AndroidManifest.xml
│   ├── java/com/doubao/gamebox/MainActivity.java   # 纯 WebView 壳
│   ├── res/mipmap-*/ic_launcher.png                # 各密度图标
│   └── build.sh                                    # 无 Gradle 的打包脚本
├── screenshots/                # 各页面截图
├── PRIVACY.md                  # 隐私政策文本
└── LICENSE
```

## 本地运行（网页版）

`index.html` 不依赖任何网络资源，双击用浏览器打开即可，也可以起个静态服务：

```bash
python3 -m http.server 8000
# 打开 http://localhost:8000
```

## 打包 APK

仓库里给的是**不依赖 Gradle、Android Studio** 的手工打包脚本，只需要：

- JDK 17
- Android SDK：`platforms;android-33`、`build-tools;33.0.2`

```bash
export ANDROID_SDK=/path/to/android-sdk     # 含 platforms/android-33 与 build-tools/33.0.2
export KEYSTORE=/path/to/your.jks           # 自己的签名文件
export KS_PASS=你的store密码
export KEY_PASS=你的key密码
export KEY_ALIAS=你的alias
bash android/build.sh
```

`build.sh` 的流程：`aapt2 compile` → `aapt2 link`（`-A assets` 把 `index.html` 打进 assets）→ `javac`（`-bootclasspath android.jar`）→ `d8` → zip 合 dex → `zipalign` → `apksigner`。

生成的 APK 里没有 `INTERNET` 权限，`MainActivity` 只做一件事：`loadUrl("file:///android_asset/game.html")`，并打开 JS / DOMStorage / 免手势播放音频。

> 签名文件请勿提交到仓库。仓库里也没有附带任何 keystore。

## 版本历史

| 版本 | 变更 |
|---|---|
| 1.0 | 水果消消乐网页版 |
| 1.1 | 打包为 APK，加引擎风开场 |
| 1.2.3 | 斜向消除、连击倍率、四模式、人机对战 |
| 1.2.4 | 重构为“乐玩游戏盒”：分类、封面、四个 AI 棋类、隐私政策弹窗 |
| 1.2.5 | 入口重排（引擎→隐私→二选一）、四个棋类各加一次性引导 |
| 1.2.6 | 新增 8+ 适龄提示页（引擎之后、隐私之前） |
| 1.2.7 | 首页新增在线时长实力榜（本地排行，无服务器） |
| 1.2.8 | 排行榜分「本机榜 / 全国榜」，全国榜预留可选的 Supabase 免费后端 |
| 1.2.9 | 全国榜接通 Supabase（东京节点，publishable key），可读写真实成绩 |

## 已知问题

- APK 只在 WebView 与桌面浏览器中验证过渲染与逻辑，**未在真机安装测试**（原开发环境无 KVM，跑不了模拟器）
- 四子棋 AI 在每步 5 层搜索时，低端机上可能有 0.3–1 秒停顿；把 `depth` 降到 4 可明显变快
- 部分逻辑依赖 `localStorage`，清理应用数据后隐私弹窗与新手引导会重新出现（预期行为）

## 许可

代码以 MIT 许可发布，见 `LICENSE`。**注意**：开场页使用的 “Made with Unity” 图样是 Unity Technologies 的商标，不在 MIT 授权范围内。若要公开分发，建议换成自己的开场 Logo，否则存在商标风险。
