# mHook 补全构建仓库（基线 + 补丁 + Actions）

本仓库在 mHook 上游源码基础上，新增了一套**可编译、可维护、可覆盖安装**的完整 APK 构建体系。
基线来自官方发布版 `mhook-pro-3.1.7.apk` 的完整逆向（保留全部 dex 与私有资产），
因此构建产物功能与官方版一致；所有定制通过独立补丁实现，基线保持干净。

## 目录结构

```
.
├─ app/ ...                  # 上游 Java 源码（原始 fork 内容，保留）
├─ upstream/                 # 3.1.7 完整逆向基线（apktool d -only-main-classes 产物）
│   ├─ apktool.yml
│   ├─ smali/ smali_classes*/# 主 dex 反编译出的 smali（可读、可改）
│   ├─ assets/               # 全部资产原样保留（含加密的 deshell_engine.dex / ebpf / fux / srpatch）
│   ├─ lib/                  # 原生 so
│   └─ res/ AndroidManifest.xml ...
├─ patches/                  # 独立补丁脚本（按顺序应用，基线不动）
│   └─ 01-no-login.py        #   免登录：CloudApi.loggedIn → 恒 true
├─ signing/                  # 固定自签密钥（保证各版本互相覆盖安装）
│   └─ mhook-release.jks     #   alias=mhook / storepass=keypass=mhook2026
└─ .github/workflows/build.yml  # Actions：基线→补丁→回编→zipalign→签名→上传
```

## 为什么用 smali 基线而不是 Java 源码重写

官方 3.1.7 相比开源源码多了 94 个顶层类、数万行 smali，并依赖私有加密引擎
（`MHKV2` 的 `deshell_engine.dex`）、eBPF/fux/srpatch 原生资产和云授权后端。
用 Java 手工重写会丢失这些能力；而 apktool 完整逆向再回编，能 100% 保留官方功能。
cn.mhook 的类名未被 R8 混淆（`SignBypassActivity` 等原名保留），smali 可读、可维护。

## 怎么改功能（以"免登录"为例）

1. 新增 `patches/02-xxx.py`，用文本替换修改 `upstream/smali/...` 对应的方法。
   补丁脚本接收一个参数：解包根目录；对 `smali/` 与 `smali_classes*/` 都做处理。
2. 写好幂等检测（脚本里用注释标记，检测到就跳过）。
3. push 后 Actions 自动：复制基线 → 按文件名顺序应用 patches → 回编签名 → 产出 APK。

已带补丁：
- `01-no-login.py` — 免登录（把 `CloudApi.loggedIn()` 改成恒 true）
- `02-compat-no-behavior-hook.py` — 兼容防御：默认关闭"应用行为分析"hook，规避与设备上其它 LSPosed 模块（如算法助手 com.junge.algorithmAide）的 FileHook/ShellHook 叠加导致的 NPE 风暴闪退。仅关闭该调试日志功能，不影响主功能。

> 关于崩溃：若设备上装了 algorithmAide 等模块并勾选本 App 作用域，其 FileHook 对 null 调 toString() 会抛 NPE 拖慢/拖崩进程；patch 02 让 mHook 不再高频触发文件事件，显著缓解。最彻底的办法仍是在 LSPosed 里取消这些模块对本 App 的作用域。

## 出包

- 手动：Actions 页面点 **Run workflow**。
- 自动：push 到 main（改动 upstream/patches/signing 时触发）。
- 产物：Artifacts 里的 `mhook-patched-signed`，或打 tag 后自动发到 Release。

签名用仓库内固定 keystore，因此**每次构建的版本之间都能直接覆盖安装**。
与官方签名不同，覆盖官方版需先卸载（签名冲突属于 Android 系统限制）。

## 本地构建（可选）

需要 Java 17 + apktool 2.9.3 + Android build-tools：
```sh
cp -a upstream build-src
for p in patches/*.py; do python3 "$p" build-src; done
apktool b build-src -o unsigned.apk
zipalign -p -f 4 unsigned.apk aligned.apk
apksigner sign --ks signing/mhook-release.jks --ks-key-alias mhook \
  --ks-pass pass:mhook2026 --key-pass pass:mhook2026 \
  --out signed.apk aligned.apk
```
