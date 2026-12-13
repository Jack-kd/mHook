#!/usr/bin/env python3
"""
patch 02: 兼容防御 - 默认关闭 mHook 的"应用行为分析"hook
------------------------------------------------------------------
问题背景：
  当设备上装有其它 LSPosed 模块（如 com.junge.algorithmAide 算法助手）且
  作用域勾选了本 App 时，该模块的 FileHook/ShellHook 会与 mHook 的
  "应用行为分析"(hook java.io.File 删除/写入、Process shell 等)叠加，
  对方回调对 null 参数调用 toString() 抛 NPE（日志中 84+ 次），
  并把 mHook 进程拖崩（启动几秒后闪退）。

本补丁做法：
  把 cn.mhook.mhook.xposed.appxw.AppXWFX 构造函数中的总开关
  getEnable("appCfgEnable") 判断反转，使行为分析 hook 默认不启用，
  从而不再向冲突模块的高频文件/删除事件喂数据，规避 NPE 风暴。

影响：
  仅关闭"应用行为分析"这一调试功能（Dialog/Toast/文件/点击监控日志），
  不影响 Hook 配置、脱壳、过签、加固等所有主功能。
  幂等：重复执行安全。

用法：python3 patches/02-compat-no-behavior-hook.py <解包根目录>
"""
import sys, os

MARK = "mhook-patch-compat-nobehavior"

def patch(path):
    if not os.path.isfile(path):
        print(f"[=] 未找到 {path}，跳过（该 dex 可能不含此类）")
        return
    src = open(path, encoding="utf-8").read()
    if MARK in src:
        print("[=] 已 patch 过，跳过")
        return
    # 精确定位 appCfgEnable 的 if-nez 判断（false 即 return）
    old = '''    const-string p1, "appCfgEnable"

    invoke-static {p1}, Lcn/mhook/mhook/xposed/Config;->getEnable(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_0

    return-void'''
    new = '''    const-string p1, "appCfgEnable"

    invoke-static {p1}, Lcn/mhook/mhook/xposed/Config;->getEnable(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    # ''' + MARK + '''
    const/4 p1, 0x0

    if-nez p1, :cond_0

    return-void'''
    if old not in src:
        print("[!] 未匹配到 appCfgEnable 判断，跳过（APK 版本可能不同）")
        return
    src = src.replace(old, new, 1)
    open(path, "w", encoding="utf-8").write(src)
    print("[+] 已 patch: 行为分析 hook 默认关闭（兼容防御）")

if __name__ == "__main__":
    if len(sys.argv) < 2:
        raise SystemExit("用法: python3 patches/02-compat-no-behavior-hook.py <解包根目录>")
    root = sys.argv[1]
    dirs = ["smali"] + sorted(x for x in os.listdir(root) if x.startswith("smali_classes"))
    found = False
    for d in dirs:
        p = os.path.join(root, d, "cn", "mhook", "mhook", "xposed", "appxw", "AppXWFX.smali")
        if os.path.isfile(p):
            found = True
            patch(p)
    if not found:
        print("[!] 未找到 AppXWFX.smali")
