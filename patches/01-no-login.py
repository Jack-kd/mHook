#!/usr/bin/env python3
"""
patch 01: 免登录
------------------------------------------------------------------
原理：把 cn.mhook.cloud.CloudApi.loggedIn(Context)Z 改成恒返回 true。
      该方法原本读 sid（会话 id），为空则视为未登录。改恒 true 后，
      App 内所有 "是否已登录" 的判断（MainActivity / FeatureGate /
      ForumApi / CloudAccountPage / CloudUnpackPage 等 14 处）全部放行。

用法：python3 patches/01-no-login.py <解包根目录>
      （解包根目录是 apktool d 的输出，含 smali/ 子目录）

幂等：检测已 patch 则跳过，重复执行安全。
"""
import sys, os, re

MARK = "mhook-patch-no-login"   # 幂等标记（写在 .locals 后的注释）

METHOD_RE = re.compile(
    r"(\.method public static loggedIn\(Landroid/content/Context;\)Z\n)"
    r"(.*?)"
    r"(\.end method)",
    re.S,
)

def patch(smali_file: str) -> str:
    if not os.path.isfile(smali_file):
        raise SystemExit(f"[!] 找不到 {smali_file}")
    src = open(smali_file, encoding="utf-8").read()

    m = METHOD_RE.search(src)
    if not m:
        raise SystemExit("[!] 未找到 CloudApi.loggedIn 方法，patch 未应用（APK 版本可能不匹配）")

    body = m.group(2)
    if MARK in body:
        print("[=] 已 patch 过，跳过")
        return src

    # 保留原方法签名与 .end method，替换方法体为恒 true
    new_body = (
        "    .locals 0\n"
        f"    # {MARK}\n"
        "\n"
        "    const/4 p0, 0x1\n"
        "    return p0\n"
    )
    new_src = src[:m.start()] + m.group(1) + new_body + m.group(3) + src[m.end():]
    open(smali_file, "w", encoding="utf-8").write(new_src)
    print("[+] 已 patch: CloudApi.loggedIn -> 恒 true")
    return new_src

if __name__ == "__main__":
    if len(sys.argv) < 2:
        raise SystemExit("用法: python3 patches/01-no-login.py <解包根目录>")
    root = sys.argv[1]

    # 优先 smali/ 再 smali_classes*/，找到含 CloudApi.smali 的那个
    candidates = []
    for d in ["smali"] + sorted(
        x for x in os.listdir(root) if x.startswith("smali_classes")
    ):
        p = os.path.join(root, d, "cn", "mhook", "cloud", "CloudApi.smali")
        if os.path.isfile(p):
            candidates.append(p)
    if not candidates:
        raise SystemExit(f"[!] 在 {root} 下找不到 cn/mhook/cloud/CloudApi.smali")

    for p in candidates:
        print(f"[*] patch {p}")
        patch(p)
