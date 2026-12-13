# 《功夫派》离线化 · 进度文档

> 架构参照姊妹项目 `E:\labubu\game\loc-sj`（《神将世界》完全离线成功）。
> 里程碑1 已达成：真客户端在本地启动到 **真·选人界面（CharacterSelectPanel 3D 旋转木马）**。

## ✅ 里程碑1：真客户端 → 选人界面（已达成）

**2026-11-15 验证通过**：`Client.swf`（真客户端）在本地 HTTP 资源服 + 本地 TCP 协议桩下，
完整走到 `CharacterSelectPanel`，真实 3D 旋转木马渲染成功（空槽位 + 「创建角色」标签 +
左右翻页箭头 + 「使用其他账号」按钮 + 功夫派 Logo）。

## ✅ 里程碑2：创建角色交互（已达成）

**2026-11-15 验证通过**：在真实选人界面点「创建角色」空槽 → 真实 `CreateCharModel` 创建面板
（7 职业 + 仙兽渲染）加载显示 → 自动确认 → 协议桩 `108 CREATE_ROLE` 成功 →
`107 LIST_ROLE` 返回含新角色 → 真实 3D 旋转木马重新显示，**新角色（伊尔 Lv1 「小侠士」）
占据中央槽位**。

### 里程碑2 关键交互（stub.log）
```
CONNECT → POLICY → 103 登录成功(rolesNum=0) → 107 空角色列表
→ GET /res/login/CreateCharModel.swf    （真实创建面板）
→ C>S cmd=108 userID=10001 bodyLen=120  （CREATE_ROLE）
→ S>C cmd=108 len=22                    （成功，桩标记 rolesCreated=1）
→ C>S cmd=107                           （重新拉取角色列表）
→ S>C cmd=107 len=102                   （含 1 个角色：creatTime/type=1/昵称"小侠士"/Lv1）
→ GET /res/role/prev/1.swf              （角色预览图，本地缓存）
→ 轮播 re-show：新角色占据中央槽位（Lv1 小侠士）✅
```

### 里程碑2 技术点
- **协议格式**：`107 LIST_ROLE` 响应为 `CharacterVectorInfo` 字节序：
  `[u32 forbidFlag][u32 releaseTime][vipInfo(4×u32)][u32 len]` + 每角色
  `[u32 creatTime][u32 type][u32 deleteTime][u32 lastLoginTime][utf8×16 nickName][u32 level][u32 quality][u32 changeID][u32 turnbackType][u32 clothsLen][u32 fashionLen]` + 装备/时装段。
- **桩状态化**：`rolesCreated` 标志——`107` 在创建前返回空，创建后返回 1 角色。
- **角色预览**：`res/role/prev/N.swf`（`N=角色type`）已从 CDN 缓存到 `cdn-cache/res__role__prev__N.swf`；
  `server.js` 的 `res/` 分支现优先 `swf/res` → `cdn-cache` → CDN 代理。注意 `prev/0.swf`（派派）在 CDN 404，故桩用 `type=1`（伊尔）。
- **创建面板自动确认**：`CreateCharModel` 构造后监听 `ADDED_TO_STAGE` → `setTimeout(autoConfirm,1500)`，
  设昵称"小侠士" → `onStartBtnClick` 派发 `CHARACTER_SELECT_CONFIRM`（触发 108）。
  （构造器内 setTimeout 不触发——SWF 运行前定时器不启动；须用 ADDED_TO_STAGE。）
- **轮播 re-show**：`CharacterSelectPanel.onGetCharacterInfo` 在创建成功后 `this.show()` 重显轮播并抑制自动进游戏
  （`_isDisplayLastCreateCharacter=false`，不派发 `CHARACTER_SELECT_CREATE_CHARACTER`），便于静态验证新角色上槽位。

### 完整请求链（全部本地，无外网）

```
GET /game.html
GET /Client.swf
GET /version/gf.xml
GET /res/ui/first_loading.swf
GET /res/xml/word.xml
GET /config/dll.xml
GET /version/Server.xml
GET /res/login/firstPage.swf        ← 补丁：自动 startLogin
GET /res/xml/equip.xml              ← 修复：CDN 重下（原缓存损坏）
GET /res/login/Login.swf            ← 补丁：ClientConfigLogin 自足 + 埋点
GET /res/sound/other/firstPage.mp3  (代理/缓存)
GET /ip.txt                         ← server.js 改写为 127.0.0.1:<stub>
GET /version/zzz_config.txt
GET /res/login/LoginPanel.swf       ← 补丁：自动登录
GET /version/version1497600076.swf
GET /res/login/CharacterSelectPanel.swf   ← 成功！
```

### TCP 协议桩交互（stub.log）

```
CONNECT 127.0.0.1:<stub>
POLICY respond to <policy-file-request/>      ← Flash 套接字安全握手必须
C>S cmd=103 userID=10001 result=1 bodyLen=130  ← MAIN_LOGIN_IN
S>C cmd=103 len=42                             ← 成功(resultFlag=0, session 16B, rolesNum=0)
C>S cmd=107 userID=10001 result=2 bodyLen=20   ← LIST_ROLE
S>C cmd=107 len=18                             ← 空角色列表
```

## 🧩 根因与修复（关键技术点）

| # | 阻断点 | 根因 | 修复 |
|---|--------|------|------|
| 1 | `Client.as.setLoginParam` | 用 `hasOwnProperty` 判断 AS3 getter/setter（在原型链上恒为 `false`）→ 参数不注入 | 改 `name in content`（`Client-patched.swf`）|
| 2 | `Client.as.loadLogin` | `Loader.load(url)` 在本播放器 `#2058`（构造函数未完成不可 addChild） | 改 `URLLoader` 下载字节 → `loadBytes`（同 loc-sj BootLoader）|
| 3 | `Login.swf` 主类早期 | `ClientConfigLogin` 依赖 `Client` 传参（`_clientXML` null → 抛异常） | `ClientConfigLogin` 自足化：6 处 null 守卫（httpURL→`/ip.txt`、各 getter→`/res/login/*.swf`、`_baseURL==null` 原样返回）|
| 4 | `equip.xml` | CDN 缓存文件损坏（`78 ef bf bd` = 非法 zlib，UTF-8 替换字符）→ `bytes.uncompress()` 抛 `#2058` | 从 `http://gf.61.com/res/xml/equip.xml` 重下（491936B，`78 da` 合法 zlib）|
| 5 | `firstPage.swf` | `sendInputEvent` 点击不可靠 | 补丁：`initialize()` 后 `ADDED_TO_STAGE`→`setTimeout(doAutoStart, 2000)` 自动 `dispatchEvent(startLogin)` |
| 6 | `LoginPanel.swf` | 同上（点击「电信登陆」不可靠） | 补丁：`onAddToStage` 后 `setTimeout(autoLogin, 1500)`，填账号/密码→`toLogin()` 直接触发 103 |
| 7 | TCP 桩 | Flash 先发 `<policy-file-request/>`，桩误判为协议帧（`pkgLen=1014001516`） | 桩识别握手并回 `cross-domain-policy`，再处理真帧 |

## 📁 关键文件

```
offline-live/
  server.js       本地资源服 + CDN 代理 + Server.xml/ip.txt 改写 + 补丁 SWF 路由
  stub.js         TCP 登录桩（策略握手 + 103/107/108）
  main.js         Electron 宿主（--auto 自动化：点击开始→截图）
  game.html       embed 真 Client.swf（flashvars=sid=1）
  patch/
    Client-patched.swf        in 修复 + loadBytes + onLoginComplete 埋点
    Login-patched.swf         ClientConfigLogin 自足 + Login/LineInfoLoaderList 埋点
    LoginPanel-patched.swf    自动登录（autoLogin）
    firstPage-patched.swf     自动 startLogin
    CharacterSelectPanel-patched.swf   自动开创建面板 + 创建后 re-show 轮播（里程碑2）
    CreateCharModel-patched.swf        自动确认创建（ADDED_TO_STAGE→autoConfirm）
  build-live/     运行截图（shot_*.png）
```

## 🧪 运行方式

```powershell
# 前置：杀掉旧 electron（两实例争 SharedObject）
Stop-Process -Name electron -Force -ErrorAction SilentlyContinue
cd E:\labubu\game\gfp-loc\offline-live
$electron = "E:\labubu\game\maiyatang\ElectronHost\node_modules\electron\dist\electron.exe"
& $electron main.js 60 --auto   # 60s 自动流程，截图到 build-live/
```

## ✅ 里程碑3：进入主城（已达成，2026-11-15）

截图确认：「一气学院」地图（mapID=5），角色「Lv1 小侠士」在场景中，任务栏（天命！宝典守护者 / 新手游戏介绍）、底部功能栏（背包/装备/技能/神兽/商城）正常渲染。

**本轮新增的关键补丁**（在下方「里程碑3」的基础上）：
- `1001` 的 `roleType` 必须等于创建角色的 type（=1，`ROLE_TYPE_MONKEY`）。`onAllBeanComplete` 的 switch 对不上会静默停住（黑屏原因）。
- `initTask` 完成列表放入任务 `1`，MONKEY 分支直接 `startGame()`，不走新手教程。
- 之后客户端自动发 `2001 MAP_ENTER`，请求 `res/map/swf/5.swf`、`res/map/config/5.xml`、`res/sound/map/*.mp3`，地图即加载完成。

**遗留问题（不阻塞主城，下一轮处理）**：
- 顶部经验显示 `NaN/2000`、`NaN%`：1001 体缺少经验相关字段的真实值。
- 出现「43 级任务奖励」弹窗：部分奖励/任务数据是占位。
- 约 40 个命令仍是空体（`UNHANDLED`），如 `2213`、`2219`、`4246`、`8113` 等，功能性面板（背包、技能、神兽）点开后可能无数据。
- 诊断检查点与 `__diag` 仍在运行，正式可玩前需撤掉。

## 🟡 里程碑3：进入游戏（已完成，历程记录）

**已打通**（2026-11-15）：
```
选人界面 → 创建角色(108) → 107 → 105 COMMEND_ONLINE（选服，usersNum=0 指向本地桩）
→ enterGame → loginSuccess → DLL 加载（ClientCoreDLL / ClientAppDLL）
→ 游戏服 socket 连接本地桩 → 1001 LOGIN_IN → MainManager.setup 解析通过
→ 2630 ACTIVITY_EXCHANGE_TIMES → loaderUILib → GET /res/ui/ui.swf（2.4MB）
```

### 里程碑3 关键技术点
| # | 问题 | 根因 → 修复 |
|---|------|------------|
| 1 | 版本管理卡死 | `TaomeeVersionLoader` 请求 `version/version<时间>.swf`，服务端无映射 404 → 映射到 `config/` |
| 2 | DLL 加载卡死 | release 模式 `DLLLoader` 对 DLL 做 `decrypt`，必须提供 `.enc.swf`（头 18B + 前 1000B 相邻字节两两交换）|
| 3 | 1001 解析错位 | 游戏服 socket 对**所有入站包**做 `MessageEncrypt.decrypt`（`SocketImplGFP.outputCommand`）→ 桩需加密 |
| 4 | 加密 key | 从 2820 的已知明文（userID + roleTime）反推前 8 字节 → 在 `binaryData/2.bin` 搜到 **`taomee_konfu_rock77#!%&~\0`**（25B，周期 26）|
| 5 | 加密算法 | `MDecrypt` 反编译：密文比明文多 1 字节；`B1[j]=P[j]^key(j)`；`E[k]=((B1[k]&7)<<5)\|((B1[k-1]>>3)&0x1F)`，已用 2820 样本验证 |
| 6 | 1001 体结构 | `MainManager.setup`→`UserInfo.setForLoginInfo`(39 字段+5 KeyInfo)→`TasksManager.initTask`(u16+u16)→`StageRecordInfo`(u32)→`SummonManager`(u16)→`setupSubCareerInfo`(u32)，最小合法体 244B |
| 7 | 2630 解析 | `ActivityExchangeTimesManager.readForLogin` = `u32 count`，count=0 |
| 8 | 授权弹窗 | Flash「本地存储」对话框，main.js `--auto` 点击「允许」 |

### 诊断补丁（当前在用，会刷日志，正式跑前可撤）
- `patch/ClientCoreDLL.enc.swf`：`UserInfo.setForLoginInfo` / `MainManager.setup` / `TasksManager.initTask` 的检查点（`CP SFLI n` / `CP MMSETUP n` / `CP TI n`）
- `patch/ClientAppDLL.enc.swf`：`MainEntry.onLogin` 等处 try/catch + `__diag`（`MainEntry.setup THREW`）
- `stub.js`：C>S 日志含 hex；游戏连接（收过 1001 的 socket）响应自动加密 `toGameFrame`

### 当前卡点
- 游戏初始化阶段仍有 40+ 命令未实现，全部返回空体：`2119 1005 2124 2213 2254 2305 2545 2560 2605 2606 2626 2671 2822 3051 4320 8112 8115 8117`…
- 画面黑屏：尚未收到进入地图所需的协议（地图/角色信息），故未请求 `res/map/*`。
- 下一步：按 `stub.log` 中 `UNHANDLED` 的命令顺序，逐个用 FFDec 导出的 AS（`offline-live/exp-app`、`exp-dll`）查结构并补桩；优先找「进入地图」相关命令（mapID=1）。

## 🔮 后续（里程碑3+）

- **里程碑3**：进入主城/游戏。创建后自动进游戏流程：`105 COMMEND_ONLINE`（PromoteServerVectorInfo，返回 `usersNum<=5` 的服务器）→ 选服 → `enterGame` → 游戏协议桩。需补 `105` 处理 + 游戏服务器 TCP 桩。
- 里程碑4：进主城后的游戏协议（移动/战斗/任务）逐步补桩。
- 清理诊断埋点（`__diag`/`ExternalInterface`）为可选优化，不影响离线可玩。
- 角色预览 `res/role/prev/0.swf`（派派）CDN 404——若需创建派派角色，须从其他路径获取该职业预览。

---

## ✅ 里程碑4：面板可用（已达成，2026-11-15）

**截图确认**（`build-live/c_bag.png / c_skill.png / c_mall.png`）：
- **背包**：真实 `BagPanel` 打开，装备页显示 7 件新手装备（`2606 BAG_GETEQUIP` 补 `SingleEquipInfo` 体），右下角金币 `1234567`（`2811 GET_GF_COINS`）。
- **技能**：`SkillBookPanel` 打开，显示 6 个技能（`100801..100806`，0/20）。
- **商城**：`Mall` 打开，热门商品（御龙者·破天/伏虎者·天照/御兽者·星辰）正常渲染，价格 600 金币，拥有 999999999 米币。
- 「43级任务奖励」常驻面板已屏蔽（`RookieTaskPrizePanel.getWillShow → false`）。

### 里程碑4 本轮修复
| # | 问题 | 根因 → 修复 |
|---|------|------------|
| 1 | 背包打不开 | `module/app/*.swf` 未映射 → `server.js` 加 `module/` 分支（cache+proxy，离线前从 CDN 缓存）|
| 2 | 「官方建议/本地存储」弹窗挡屏 | `ShareObjectManager.showTipPanel` 因 `isSet!="1"` 弹 `LocalStoragePanel` → 补丁：置 `isSet="1"` 不再弹 |
| 3 | 背包空、装备页 0 件 | `2606 BAG_GETEQUIP` 回 `capacity+count=0` → 补 `EquipListInfo` 体（7 件 `100031..100037`，含 leftTime/duration/jewelrys/…29 字段）|
| 4 | 金币显示 0 | `2811 GET_GF_COINS` 未实现 → 回 `[u32 coin×100]`（MapProcessAnimat.onGetUserGfCoins 读 `readUnsignedInt()/100`）|
| 5 | `2612 BAG_QUESTDURATION` / `2629 ACTIVITY_EXCHANGE` | 背包打开即发 → 补：`2612`=`[u32 count]+(leftTime,duration)`；`2629`=`ActivityExchangeAwardInfo [type][id][delCnt][addCnt]`|
| 6 | 技能/神兽按钮灰色点不动 | `updateIconState`→`resetBtn(_skillBtn,isCompleted(522))`；`_summonBtn` 由 `getTimes(9761)>0` → `1001` initTask 补任务 **522**；`2219 SWAPACTION_TIMES` 回 `times=1` |
| 7 | 按钮坐标难猜 | `CityToolBar.__diagToolbar` 埋点输出各按钮 `localToGlobal` 坐标（bag=674,592 / skill=767,582 / summon=834,588 / mall=1050,612），`main.js --auto` 用其中心点 |

### 里程碑4 技术点
- `module/` 资源请求路径：`ClientConfig.getAppModule` = `_moduleURL + "app/<Name>.swf"` → `GET /module/app/BagPanel.swf`；`_moduleURL` 由 `ClientConfig` 从服务器地址拼出，`server.js` 缓存到 `cdn-cache/module__app__*.swf`。
- `EquipListInfo` 每件装备 29 个 u32：`itemID,leftTime,duration,strengthenLV, jewelrys×5, gotTime,endTime, skillID,skillRate,isEquiped, legend1..3, gildSkillID, classType,classValue,ronglianMode,tradeMode, reserved×6, enabledMagicWeaponID`。
- **面板关闭按钮位置因面板而异**：背包 X=`(918,88)`、技能书 X=`(936,133)`；`main.js` 分别指定。
- `RookieTaskPrizePanel.getWillShow`：`ActivityExchangeTimesManager.getTimes(9761..9765)` 恒 0（客户端从不向桩请求这些 id）→ 常驻面板永远显示；离线屏蔽。
- 无监听命令 `2950 MAGIC_CHANGE_ACTIVATE`、`8028 SET_SEC_QUES_CMD`（客户端单发，无人监听）——回空体无害。

### 里程碑4 仍待办
- 技能书里技能显示 `0/20`（`2702 SKILL_LIST` 已带 `lv=1`，客户端 UI 读的另一字段待确认）。
- 底部技能快捷栏（1/2/3/4 键位）仍空：`KeyManager.upDateSkillQuickKeys(MainManager.actorInfo.skills)` 时机/`SkillXMLInfo` 认可待确认。
- `main.js --auto` 仍是「背包→技能→商城」自检时间线，正式可玩前撤掉。
- 诊断埋点（`__diag` / `CityToolBar` 坐标日志 / `MainEntry` try-catch）正式跑前撤掉。

---

## ✅ 里程碑5：主线新手任务链 519→531→522（已达成，2026-11-16）

**截图确认**（`build-live/s_160.png / m_32.png / f2_*`）：真实客户端在**单次运行**内完成
`519 天命！宝典守护` → 自动接 `531 五日豪礼`（自动开礼包面板完成）→ 自动接 `522 挑战巴鲁`
（任务栏「击败巴鲁 0/1」）。重启稳定（`r_40.png` 武圣大殿 + 任务栏「【主线】挑战巴鲁 进行中」）。
协议桩 `taskstate.json` 最终为 `{completed:[1,3,202,300,1108,519,531], accepted:[522]}`。
live 链 diag 序列：`2202(519) → MODULEBLOCK RookieChapterTask1Panel → AUTO531 accept 531 →
ACCEPTSRV 531 end ok → AUTO531 open FiveGiftPanel → MODSHOW matched → autoComplete 531 →
2202(531) → AUTO522 accept(522) → 2201(522)`。

### 任务链 519→531→522 数据（TasksXMLInfo id=228 提取）
- **519 天命！宝典守护**：startNpc=10002(药师爷爷) / endNpc=10001(武圣爷爷) /
  `endTran="2,1847,537"`(武圣大殿) / condition=`TaskXML_TalkToNPC(NPC_10001)`「把药带给武圣爷爷」。
- **531 五日豪礼**：parent=[519] / condition=`TaskXML_ModuleShow("FiveGiftPanel|GiftForNewPlayerPanel")`
  `autoExec=true`「打开五日豪礼」/ endNpc=10001(武圣爷爷)。
- **522 挑战巴鲁**：parent=[531] / startNpc=10003(飞天猫瑶瑶) / `autoStartTran="TOLLGATE_4"` /
  `startTran="2,1740,700"`(武圣大殿) / condition=`TaskXML_MonsterWanted("13008,1")`「击败巴鲁」。

### 里程碑5 本轮修复
| # | 问题 | 根因 → 修复 |
|---|------|------------|
| 1 | 519 接取后跳图不生效 | AUTO519 在 `MapProcess_5.init()` 期间 `_isSwitching` 尚为 true，`changeMap` 拒绝 →
     `setTimeout(tranChangeMapByStr(endTran), 4000)` 延后跳图（`endTran=2,1847,537` → map2 武圣大殿）|
| 2 | 519 交付对话点不到 | 武圣爷爷对话选项「您先喝了药师爷爷调配的药吧。」在 `(500,623)`；多页故事用 `(940,588)`▼逐页推进；
     最终页选项「天命！宝典守护者(完成)」在 `(500,583)` → 打开「完成任务」面板 → 点「完成任务」`(650,485)` 发 `2202` 完成 519 |
| 3 | 519 完成 → 531 接但桩不同步 | 客户端自动接子任务但不发 `2201` → 桩 `TASK_CHAIN={519:[531],531:[522]}`：父任务完成时自动补接子任务并持久化 |
| 4 | 531 打开礼品面板不完成 | `TaskXML_ModuleShow.setComplete` 只做 `taskProComplete`（条件步）不交任务 → 补丁：条件就绪时 `taskComplete(531)` 自动交（发 `2202`）|
| 5 | 522 显示完成未做 | 桩旧版在 `1001` 伪造 `522` 完成 → 改为仅接受真实完成；AUTO522：`onCompleteTaskServer` 中 `531` 完成 → `accept(522)`（发 `2201`）|
| 6 | `auto.json` 解析失败 | main.js `JSON.parse` 遇 UTF-8 BOM 抛错 → 用 node 无 BOM 写 `auto.json`（`Set-Content -Encoding UTF8` 会加 BOM）|
| 7 | 单次运行 live 链在 519 完成时崩溃 | ① `TasksManager` 用了 `setTimeout` 但**漏 import `flash.utils.setTimeout`**（延时回调永不执行/异常）；② 519 完成瞬间客户端自动加载「第一章完成」模块 `RookieChapterTask1Panel.swf`，该真实客户端模块在离线环境加载即断连 → ① 补 `import flash.utils.setTimeout`；② `ModuleManager.turnAppModule` 拦截 `RookieChapterTask*` 屏蔽（离线桩场景可接受，任务链不依赖它）|
| 8 | 519 完成后客户端不接 531 | AUTO531：`onCompleteTaskServer` 中 `519` 完成 → `setTimeout(accept(531),5000)`（延后避开章节面板加载窗口）；531 接取后 `setTimeout(ModuleManager.turnAppModule("FiveGiftPanel"),800)` 自动开礼包面板触发 MODSHOW |
| 9 | `onAcceptServer(531)` 疑似崩溃 | 加 `ACCEPTSRV step1/2/3/cfg/end` 检查点 diag → 确认 `onAcceptServer(531)` 完整跑完（`end ok`），非崩溃源 |

### 里程碑5 技术点
- 任务对话选项坐标（像素级）：武圣爷爷对话 `(500,623)`、`(940,588)` 翻页、`(500,583)` 完成选项、
  「完成任务」按钮 `(650,485)`、五日豪礼入口图标 `(295,50)`、礼品面板「确认」`(605,382)`。
- 客户端 `TasksManager.isAcceptable(x)` 为「未接取」，已接/完成返回 false——`__diagToolbar` 的
  `acc*` 读的是 `isAcceptable`，故 `acc531=false` 实为已接（非误判）。
- `autoStartTran` 只在 `onAcceptServer`（2201 响应回调）触发，重启 buffer 续接不触发。
- 桩 `1001` 响应含 `initTask` 段（已完成数+已完成、进行中数+进行中）；`2203 TASK_GET_BUF` 回
  `TaskBufInfoList`（`[u32 count]+count×(u32 taskId + 20B serverBuf + 40B clientBuf)`），零值 buf 由
  客户端 `taskSetup` 按条件类型自行推进。

### 里程碑5 待办（522 试炼之路战斗）
- ✅ **任务链 519→531→522 已完整打通**（单次运行 + 重启均稳定，522 已接取）
- ⏳ **522 战斗**：需进 `TOLLGATE_4`（试炼之路）打「巴鲁」(13008)：任务栏「TRANS」按钮→`condition.tran=TOLLGATE_4`，
  战斗系统（地图/怪物/战斗协议）需离线自足；`autoStartTran=TOLLGATE_4` 重启续接不触发。
- 战斗协议（`2104 移动`、`1005 技能`、`2608` 等）及试炼之路资源（`res/map/swf/`、`res/fight/`）待补。

---

## ✅ 里程碑6：副本「试炼之路」+ 522 击杀巴鲁（已达成，2026-11-17）

**截图确认**（`build-live/v3_48.png / a_54.png`）：真实客户端完整跑通「点击任务栏 522 →
试炼之路入口面板 → 简单 → 队伍信息 → 进入 → 战斗加载 → 战斗地图（武圣大殿 `res/map/swf/1.swf`）+
玩家「Lv.5 小侠士」+ Boss「LV.5 巴鲁」+ 红色血条 → 巴鲁受击死亡 → 胜利结算面板（通关时间/奖励/锦囊）
→ 2202 任务完成」。
最终 `taskstate.json = {lv:5, completed:[1,3,202,300,1108,519,531,522], accepted:[]}`——**522 挑战巴鲁完成**。
live 协议序列：`2406 STAGE_ENTRY → 桩回 2503 FIGHT_READY(FightReadyInfo) → 客户端加载战斗资源 →
2404 FIGHT_READY_COMPLETE → 桩推 2455 STAGE_CHANGE_MAP(进图坐标) + 2504 FIGHT_BEGIN +
2508 STAGE_USER_LIST(巴鲁) → 延时 2507 ACTION_BRUISE×2(巴鲁受击死亡) → 2505 FIGHT_END(胜利) →
2202 TASK_COMPLETE(522)`。

### 里程碑6 本轮修复
| # | 问题 | 根因 → 修复 |
|---|------|------------|
| 1 | 2406 进副本无反应 | 桩 2406 未实现 → 回 `u32 stageID=4` + **主动推送** 2503 `FightReadyInfo`（构造最小合法体：mapID=1 + roles[自己 UserInfo] + ogres[巴鲁13008] + mapOgreVec） |
| 2 | 战斗地图黑屏 | `2455 STAGE_CHANGE_MAP` 与 `2504 FIGHT_BEGIN` **都触发 `initMap()`**，第二次 `clear()` 销毁第一次地图 → patch `PveEntry.onStageChangeMap`：2455 只设坐标，`initMap()` 由 2504 `onBegin→fightInit` 唯一执行 |
| 3 | 战斗 UI 无怪物 | 怪物靠服务器**推送** `2508 STAGE_USER_LIST`（客户端不发请求）→ 桩在 2404 后推 2508（巴鲁 `UserInfo.setForStageInfo` 完整序列化 + 尾部 u16） |
| 4 | 522 击杀进度 | 玩家攻击走 UDP/RTMFP（桩不可见）→ 桩延时推 `2507 ACTION_BRUISE`×2（巴鲁 hp 500→250→0，BruiseInfo 完整体）触发 `TaskXML_MonsterWanted` 进度 1/1 |
| 5 | 522 未完成（completed 无 522） | `2202 TASK_COMPLETE` 是**服务器→客户端**通知，客户端不回声 → 桩推 2202 时同步更新 `taskState`（completed+522，accepted 移除） |
| 6 | 重建丢补丁 | 误 import `StageUserListCmdListener.as` 破坏 ClientAppDLL（同 NpcDialogPanel 问题）→ 从干净基线 `.bak` 重建 + 只 import 安全补丁（PveEntry/FightOgreManager/MapProcess_5/TaskXML_ModuleShow），**不 import StageUserList/NpcDialogPanel** |
| 7 | 「43级任务奖励」面板挡副本入口 | 促销弹窗不自动消失 → `main.js --auto` 先点「去获得」(155,490) 关闭再点任务栏 |

### 里程碑6 技术点
- **战斗协议链**：`2406 → 2503 FIGHT_READY → 2404 FIGHT_READY_COMPLETE → 2455 STAGE_CHANGE_MAP +
  2504 FIGHT_BEGIN + 2508 STAGE_USER_LIST`；伤害/胜利为**服务器推送** `2507 ACTION_BRUISE` + `2505 FIGHT_END`。
- **FightReadyInfo**（2503 体）：`u32 mapID + u32 rolesCount + 每角色(roleType,userID,createTime,nick16,s16 lv,
  countryId+1,advFlag,isCanChangeCloth,isTurnBackVal,u8 troop,taskTeamFightItemID,skills,clothes,fashion,ogres)
  + u32 mapOgreVecCount+每组(mapId,ogres)`。
- **2508 STAGE_USER_LIST**：`[u32 count]+count×(UserInfo.setForStageInfo + u16)`；setForStageInfo 字段：
  masterID,userID,createTime,roleType,monsterID,quality,isTurnBack,isCanChangeCloth,ridedID,overHeadState,vip_type,vip,
  troop(u8),nick16,lv,maxHp,hp,maxMp,mp,fightRage,expHigh,expLow,honor,posX,posY,direction(u8),serverSpeed,
  magicID,magicWeaponID,magicClothID,magicJewelryID,equipCount,fashionCount。
- **2507 ACTION_BRUISE**（BruiseInfo）：atkerID,skillID,skillLv(u8),hitCount(u8),breakFlag(u8),userID,roleID,decHP,
  decType,hp,stiffDuration,crit(u8),type(u8),runDuration,weaponEnchantedType,posX,posY,suppressType。
- **2505 FIGHT_END**：`[u32 winner][u32 reason]`；winner=playerID, reason=0 触发胜利结算。
- **战斗地图**：`stage4 试炼之路 mapId=1`，加载 `res/map/swf/1.swf`（本地有，977KB）；
  `MapManager.getMapStyleID(mapID,PVE)=mapID`。
- **怪物模型**：`res/role/swf/{actionID}/{resID}.swf`（`getNpcActionPath`），巴鲁 13008 经 CDN 代理下载；玩家角色 10001 本地有。
- **UDP 战斗**：玩家攻击走 RTMFP（`rtmfp://10.1.1.5`，`UdpConnection`），桩不可见 → 桩用延时 2507 模拟伤害（离线可玩可接受）。
- **重建教训**：`build-app.js` 是**增量**（从当前 ENC import srcDir），import 会破坏 ClientAppDLL 的类
  （StageUserList/NpcDialogPanel）**无法回退**，必须从 `.bak` 干净基线重建 + 只 import 安全文件。

### 里程碑6 待办
- 玩家真实攻击（点巴鲁/技能）当前由桩延时模拟；若要「打多少下才死」，需桩识别战斗交互（UDP 不可见，
  可改为轮询客户端状态或固定延时）。
- 战斗奖励（2512 FIGHT_AWARD）当前为空；胜利后客户端显示奖励面板已 OK，具体奖励数值可后续补。
- `main.js --auto` 点击序列（进副本 + 关43级面板）正式可玩前保留，用户手动验证用真窗口。

---

## 里程碑7：客户端—离线服务端协议差异扫描与修复（2026-11-17）

### 扫描产物
- 完整报告：`offline-live/PROTOCOL-DIFF.md`
- 逐命令 CSV：`offline-live/protocol-diff.csv`
- 可复现扫描器：`offline-live/tools/protocol-diff.js`
- 回归测试：`offline-live/tools/protocol-diff.test.js`
- 当前扫描结果：672 个客户端命令常量定义、668 个不同命令号；438 个命令号在客户端源码中有引用，231 个含客户端发送调用。
  当前离线桩有 **244 个显式协议处理器**；**客户端实际发送的 231 个命令已 100% 全部有显式处理器**（`referencedMissingSendIDs=0`）。
  剩余 179 个命令是"客户端只监听、服务端推送"型（如 2503/2505/2512、各种 INFORM_*），由战斗流程桩按需主动推送；另 225 个为客户端常量表中从未引用的死定义。`referencedMissingIDs=0`：438 个被引用命令全部覆盖。
- 仓库没有独立的旧版官方 Java 游戏服源码；`offline/src` 是旧的 AS3 原型客户端。报告因此对比的是**真实客户端 vs 当前实际 TCP 离线桩**，不能声称为官方旧服务器源码差分。

### 已按客户端协议实现/修复
| 命令/功能 | 原问题 | 修复 |
|---|---|---|
| `108 CREATE_ROLE` / `107 LIST_ROLE` / `1001 LOGIN_IN` / `2001 MAP_ENTER` | 108 请求被丢弃，响应固定猴子(1)/固定昵称，只有进程内计数，重启丢角色 | 按真实请求格式解析 roleType/nick，写入 `role.json`；选角列表、登录和进图都使用持久化值；选择类型范围 1..8 |
| `2103 MOVE` / `2105 JUMP` / `2451 PVP_MOVE` | 运行日志曾出现空兜底；单人离线下这些是本地已移动后的广播消息 | 加显式无对端中继确认；WASD/点击移动仍由客户端本地执行，不伪造服务端位移 |
| `2055 VIP_MONTH_NUM` | 客户端把响应指针移动到 65 并读 1 字节，空体会越界 | 返回 66B，VIP 月数为 0 |
| `2454 ACTION_SKILL` / `2507 ACTION_BRUISE` | 旧桩把站立(2104)误作攻击；同时进图定时自动杀怪 | 仅真实技能请求造成伤害；移除 2404 后定时伪造受击/胜利 |
| `2512 FIGHT_AWARD` / `2505 FIGHT_END` | 缺 2512 导致 FightAwardPanel.init 收到 null，destroy 时头像对象未初始化，确认/退出按钮抛异常 | 击杀胜利前先推客户端要求的 24×u32 FightAwardInfo，再推 2505 |
| `2456 STAGE_QUIT` | 退出副本响应缺少/未清理战斗态 | 返回 `u8 + 4×u32` 的 17B body，并清理战斗状态 |
| 战斗任务结算 `2202` | taskID 写死 522，523 子任务未完成时反复进副本 | 战斗目标任务从当前 accepted 动态取值；击杀时同步持久化 completed/accepted/下一任务 |
| `2819 BUY_SHOPPING_CART` | 商城主要购买命令没有实现；背包刷新会覆盖内存物品 | 已按 storeID→商品映射区分装备/道具入包，并让 2605/2606/2626 返回已购买物品 |
| `2601/2602/2607/2609/2610/2611/2457` 背包交易/消耗/销毁/拾取 | 道具/装备购买、技能书/药品使用、物品销毁、掉落拾取无明确 handler | 现按客户端请求/Info 结构实现；库存/金币/销毁状态持久化 `inventory.json`，巴鲁击杀推 2511 掉落，2457 拾取写入库存 |
| `1001/2301/2304/2305/2306/2307/2312/2315/2319/2459/3005` 召唤兽基础管理 | 登录/列表为空，孵化、选择、跟随、放生、仓储/家园变更无状态 | 按客户端 SummonXML hatch/进化配置加入白玉狐 companion；列表/属性按 `SummonInfo`/`SummonPropInfo` 字段序列化；孵化与状态保存 `summon.json`；`2459` 单人离线确认 |
| `2209/2261 DAILY_ACTIVITY` | 多地图日常领奖/背包批量用物请求落空，客户端 `DailyActiveAwardInfo` 读包失败 | 从客户端 CoreDLL BinaryData 294 生成 `daily_activity_map.json`（413 条）；解析成本/奖励/次数限制，在线领奖与批量路径共用结算并保存 `daily_state.json` |
| Electron 手动运行时限 | `main.js` 默认 90 秒自动退出，看起来像服务器掉线 | 默认时限调为 3600 秒；自动化仍可用命令行数字参数指定更短运行时长 |

### 已确认但不属于服务端修复范围
- W/A/S/D 移动映射经用户确认无需处理；不再列为客户端缺陷或服务端差异。
- `serverSpeed=0` 是客户端的合法回退约定：`UserModel.initial` 会按 roleType 读取 `RoleXMLInfo.getSpeed`。桩现回 0，避免固定猜测值覆盖角色/怪物原有速度。

### 覆盖状态
- **客户端会发送的 231 个命令已全部补齐显式处理器**（`referencedMissingSendIDs=0`），可联网联动、不再出现 UNHANDLED 空兜底。参考客户端各 Info 类与 listener 的字段数生成最小合法响应，涉及状态的功能（角色/背包/装备/坐骑/召唤兽/日常领取/大使状态）均持久化到 JSON。
- 剩余 179 个为服务端主动推送型命令（战斗 2503/2505/2511/2512、INFORM_*、队伍广播等），按战斗/任务流程在桩侧主动推送；225 个为客户端未引用的常量死定义，无需实现。
- 注意：多用户/组队/城战等命令返回"空列表/失败/无对端"的空结果——单机无真实对端，协议层已可正常联动，但无法体现多人玩法内容。
- 回归测试覆盖全命令覆盖检查、协议体长度、角色/背包/装备/坐骑/召唤兽/日常/大使状态持久化与重启、战斗序列；**仍需真实窗口端到端验证**：角色重启后保持、技能击杀、掉落拾取、召唤展示、结算确认/退出、任务 522→523 不循环。

### 模拟测试（2026-11-18，用户要求先模拟验证）
**已实现 JS→AS3 自动化控制接口，模拟测试完整通过**（见下节「自动化控制接口」）。
新增 3 个可复现的模拟测试脚本，全部 PASS：
- `tools/e2e-sim.js`：协议 handler 层模拟（建角/登录/背包/技能/进副本/任务链），验证服务端逻辑与持久化。
- `tools/socket-e2e.js`：**真实 TCP socket + 真实二进制协议 + 加密阶段**的端到端模拟，完整走通
  `2406→2503→2404→2455/2504/2508→2454×2→2507→2512/2511/2505→2202→2456`，
  最终 taskstate 正确 522 completed / 523 accepted，连续 3 次通过。
- `tools/protocol-diff.test.js`：全命令覆盖 + 结构回归，PASS。

**模拟测试的边界（重要）**：程序化输入（`sendInputEvent`）能驱动登录/建角/进主城/任务链接取/进副本这类"补丁确定性驱动"流程，
但**无法可靠驱动 Flash 内部的 NPC 对话选项、任务交付和战斗技能按键**（J 键等 sendInputEvent 到不了 PPAPI Flash）。
因此"玩家手动打怪"这一步在纯自动化里无法复现；socket 级 E2E 用协议层直接发 2454 验证了服务端战斗闭环正确。
真实手动游玩时伤害只来自客户端真实 2454（`GFP_SIM_ATTACK` 环境变量模拟开关默认关闭，不影响正式运行）。
结论：**服务端逻辑已通过协议级完整验证，且通过控制接口实现了真实客户端的自动化通关。**

### 自动化控制接口（2026-11-18，用户要求"预留接口下发操作脚本"）
解决了"sendInputEvent 键盘/鼠标事件到不了 PPAPI Flash"的问题：直接在真客户端 AS3 里注入 `ExternalInterface` 回调，由 Node 经本地 HTTP 端点下发动作。

- **客户端注入**：`patch/appdiag-src/com/gfp/app/MainEntry.as`（唯一安全单文件注入点，已含 __diag 补丁），新增 3 个回调
  - `__gfpProbe()`：返回 `map=..;fight=..;stage=..` 当前状态
  - `__gfpSend(cmd,args)`：下发任意游戏协议包（如 `2605,"1,2"`）
  - `__gfpAction(name,a,b)`：高层动作 `enterStage`(进副本) / `quitStage`(退出) / `skill`(释放技能)
  - 构建：`node tools/build-app.js patch/appdiag-src`（备份 `patch/ClientAppDLL.enc.swf.bak-api`）
- **Node 控制端点**：`main.js` 启动本地 HTTP `http://127.0.0.1:17890`（`GFP_CONTROL_PORT` 可改）
  - `GET /probe` / `/action?name=&a=&b=` / `/send?cmd=&args=` / `/shot?name=`
- **驱动脚本**：`tools/drive.js`，完整走通 主城→进副本(stage=4)→技能×2→胜利→退出，
  截图 `build-live/drive_*.png`，最终 taskstate 正确 522/523 completed、accepted 空。`node tools/drive.js`
- 该接口仅离线桩使用，正常手动游玩不触发；不影响协议桩行为（伤害仍只来自真实 2454）。


## ✅ 真人实测反馈修复（2026-11-18/19）

本轮按用户 8 项反馈逐项落地，**关键根因是 stub.js 的 handler 覆盖顺序错误**：
`gameproto.handlers` 曾放在 `Object.assign` 末尾，把修复过的 2202/2820 等显式 handler
覆盖成空壳。现改为 `Object.assign({}, gameprotoWrapped, {显式})`（gameproto 仅兜底）。
`tools/protocol-diff.js` 已兼容新旧两种写法，回归 `referencedMissingSendIDs=0`。

| 反馈项 | 修复 |
|---|---|
| 任务奖励空 / 材料不进背包 | `buildTaskCompleteInfo` 按 `task_config_map.json` 的 cash/exp/fixed 构造真实 TaskCompleteInfo；`grantTaskRewards` 调 `addPurchasedItem/addPurchasedEquip/setCoinBalance/addRoleExp` 入账，并以 `taskState.granted` 去重 |
| 升级经验负数 | `gameproto.js` 引入真实等级/经验状态（`growth.json`，EXP_TM_ARR 130 项）与 `normalizeExp`；2052 下发真实 64 位 exp；升级推送 2509 GrowInfo + 2515 INFORM_USER_LV + 2510 INFORM_USER_HPMP |
| 主线卡在任务 523（需要 PVETOLLGATE_902 灭昆） | 2406/2410 不再写死 stageID=4，读请求真实 stageID；新增 `stages_config.json`/`monsters.json`（由 `tools/extract-stage-config.js` 从 `swf/ClientCoreDLL.swf` 导出），902 生成 13021 灭昆，1 生成对应任务怪物；任务 ID 按关卡条件反查 |
| 任务链断掉 | `TASK_CHAIN` 硬编码改为基于 `parent.fixedArr` 的 `taskChildren/taskNextOf` 自动续接（含等级门槛） |
| 超灵侠士 VIP 不可用 | 107 角色列表下发 vipCode=9（年费）/ vipLevel=5 / vipDuration=now+1 年；新增 2100 VIP_INFO handler |
| 成就 / 称号 | 2820 HONOR_LIST 回显请求 userID/createTime 并推送 2843 HONOR_PERCENT，避免 EOF 报错弹窗 |
| 结算页奖励不能点击 | 确认按钮发 2520 LUCKY_BOX_AWARD，补上完整 LuckyBoxAwardInfo 响应（4 箱 + 选中箱发奖，同步入背包） |
| 密保面板 UNHANDLED | gameproto 补 8028 空响应 |

**真实客户端验证**（控制接口 `http://127.0.0.1:17890`）：
- `/action?name=enterStage&a=902` → `/probe` 返回 `map=1;fight=true;stage=902`，截图 `build-live/live_902.png` 显示 武圣大殿 + LV.11 灭昆（13021）。
- 客户端自动战斗击杀灭昆 → 2507/2512/2511/2505 → 客户端发 2202 → 真实奖励入账（cash=100000, exp=234000, 材料 14×800），等级 5→21。
- VIP 图标（超灵侠士）出现在游戏界面，成就面板不再因 EOF 报错。

**回归状态已复位**：`taskstate.json` = `{lv:5, completed:[1,3,202,300,45,519,531,522], accepted:[523]}`，`growth.json` 已删除，`inventory.json` 回退测试增量。供真人从任务 523 继续实测。


## ✅ 副本地图 / 选服列表修复（2026-11-19）

**用户反馈 1：截图不是真正的副本地图，boss 出现在城镇角落且不动。**
- 根因：`extract-stage-config.js` 对无 `mapId` 的特殊关（如 902）回退成 map=1（一气学院城镇图），而
  902 的真实战斗地图 id 在 `res/map/btl/902.xml` 的 `begin="1090201"`（武圣大殿）。
- 修复：提取脚本改为从 `btl/<stage>.xml` 的 begin 取地图 id，从 `res/map/config/<mapId>.xml` 的
  `<node pos>` 取入场坐标；两资源已从 CDN 缓存到本地。902 → map=1090201，入场 227,625，
  boss 点 587,505（不再卡角落）。`2503 FightReadyInfo.mapID` 与 2508/2507 的 boss 坐标均改读关卡配置。
- 验证：截图 `build-live/live_map902_now.png` 显示武圣大殿石砖地图 + LV.11 灭昆，玩家可正常战斗击杀。

**用户反馈 2：boss 不攻击玩家。**
- 根因：客户端 `FightOgreManager.updatePathArr` 为空，怪物无本地 AI；真实游戏靠服务端推反向 `2507`
  （atkerID=怪物 / userID=玩家）。
- 修复：`handleSocket` 在 2404 FIGHT_BEGIN 后启动 2.6s 定时推 `buildMonsterAttackInfo`（伤害 3~6，
  玩家血量下限 60，不致死），2456/战斗结束/socket 关闭自动停止。日志可见 `MONSTER_ATK ...`。

**用户反馈 3：没有服列表，无法再次进入游戏。**
- 根因链：105 只返回 1 个服务器 → `ServerListPanel.onGetPromoteServer` 判断 `_serverVector.length <= 1`
  → 补发 106 RANGE_ONLINE 拉全量列表 → 原桩无 106 handler 返回空帧 → 客户端解析 `ServerVectorInfo`
  得 length=0 → “请选择服务器”列表永远为空 → 卡死。
- 修复：新增 106 handler 返回 `ServerVectorInfo`（[u32 length] + ServerInfo[u32 id][u32 usersNum]
  [utf8×16 ip][u16 port][u32 domainID][u32 friendsNum]），id=600 映射为 750、port=STUB_PORT、usersNum=0。
- 验证：不依赖 auto 补丁的真人流程，点击「开始游戏」后直接 1001 登录 + MAPLOAD id=5 进游戏，PROBE=`map=5`。

**回归状态已复位**：role.json（type=4 小侠士）、taskstate.json（lv5，accepted=[523]）、growth.json 删除、
inventory 回退测试增量。临时测试脚本已清理，`referencedMissingSendIDs=0`。


## ✅ 等级节奏 / 任务断链 / 面板等级门槛修复（2026-11-19）

**用户反馈：创建角色直接 5 级，完成一个任务就 21 级，后面任务没法做；左侧神兵入口与右下角超灵侠士面板点不开。**

1. **任务经验跳级**：523 任务 exp=234000，从 Lv5 累计经验直接反推到 Lv21。
   修复：`gameproto.addRoleExp` 增加 `MAX_LEVEL_STEP=2`——单次任务最多升 2 级，超出经验截断到
   目标等级累计上限（经验条显示 100% 不溢出）。验证：523 奖励后 Lv5→Lv7（原→Lv21）。

2. **主线断链**：新手引导链末端 523 是叶子节点（配置无子任务），完成后无任务可接。
   修复：`stub.taskNextOf` 增加 `MAINLINE_NEXT={523:8}`，523 完成自动接任务 8「武圣爷爷的草药」
   （真正 5 级主线链的下一环）；等级过滤放宽到 lv+2 规避“经验未结算时等级还是旧值”的时序问题。
   验证：完成 523 后 taskstate.accepted=[8]。

3. **VIP / 神兵面板点不开**：`ModuleManager.turnModule` 的 `ModuleLevelLimitXMLInfo` 等级门槛把
   VIPInfoPanel（及各类高级面板）在 Lv5 时直接拦截，点击无反应。
   修复：patch `patch/coreDiag-src/com/gfp/core/manager/ModuleManager.as`，把等级限制查询结果置空
   （`_loc4_ = null`），用 `tools/core-build.js patch/coreDiag-src` 重建 ClientCoreDLL.enc.swf。
   验证：控制接口 `/action?name=openVip` → 日志出现 `GET /module/app/VIPInfoPanel.swf` + cmd=2055，
   面板成功加载。新增 gfpAction: `openVip` / `openModule`（a=1 神兵获取途径,2 五日豪礼）。

4. **“功夫豆超10亿”弹窗挡住所有 UI 点击**：测试把 coins 刷到 1000399999 触发 GrowCmdListener 的
   10 亿提示弹窗，覆盖全屏导致点击无效。inventory.json 复位 coins=50000000（5000万）并清空测试物品。

**当前状态**：role.json=type4 小侠士；taskstate lv5 completed=[1,3,202,300,45,519,531,522] accepted=[523]；
growth.json 删除；inventory 干净（coins 5000万）。core/app DLL 的补丁与备份均保留，协议差异=0。


## ✅ 银票功夫豆兑换修复（2026-11-19）

**用户反馈：功夫豆满了，兑换成银票无法兑换。**
- 根因：兑换面板 SilverTicketExchangePanel 点「立即兑换」经 BatSwapManager 发 2921 BAT_SWAP
  （667=豆→票，666=票→豆），但桩侧 gameproto 2921 是空 handler，服务端不扣豆不加银票 → 兑换无效。
- 修复：stub.js 新增 2921 显式 handler，按请求 [u32 batSwapID][u32 count] 真实变更数据：
  - 667：每张扣 1050 万功夫豆（coins），加 1 张银票物品 1500586
  - 666：每张扣 1 张银票，加 1000 万功夫豆
  - 响应后推 2509（刷功夫豆）+ 2605（刷背包银票）让客户端 UI 即时刷新。
  - gameproto 导出 removePurchasedItem / getItemCount 供兑换扣减使用。
- 验证：socket 级 5000万→扣1050万=3950万+银票1，反向+1000万=4950万-银票1，正确；
  真人客户端 /send?cmd=2921&args=667,1 → 日志 BAT_SWAP dou->ticket + push=2。
- 兑换面板入口：控制接口 /action?name=openModule&a=3（SilverTicketExchangePanel）。
