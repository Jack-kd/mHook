.class public final Lcn/mhook/analyze/NativeGuardScanner;
.super Ljava/lang/Object;
.source "NativeGuardScanner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/analyze/NativeGuardScanner$Result;,
        Lcn/mhook/analyze/NativeGuardScanner$Sec;,
        Lcn/mhook/analyze/NativeGuardScanner$Sym;
    }
.end annotation


# static fields
.field private static final PATTERNS:[[Ljava/lang/String;

.field private static final WATCH:[[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 18

    const/16 v0, 0x20

    .line 33
    new-array v0, v0, [[Ljava/lang/String;

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "access"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    const-string/jumbo v5, "\u6587\u4ef6\u5b58\u5728\u6027\u63a2\u6d4b"

    aput-object v5, v2, v3

    aput-object v2, v0, v4

    new-array v2, v1, [Ljava/lang/String;

    const-string v6, "faccessat"

    aput-object v6, v2, v4

    aput-object v5, v2, v3

    aput-object v2, v0, v3

    new-array v2, v1, [Ljava/lang/String;

    const-string/jumbo v5, "stat"

    aput-object v5, v2, v4

    const-string/jumbo v5, "\u6587\u4ef6\u5c5e\u6027\u63a2\u6d4b"

    aput-object v5, v2, v3

    aput-object v2, v0, v1

    new-array v2, v1, [Ljava/lang/String;

    const-string v6, "lstat"

    aput-object v6, v2, v4

    aput-object v5, v2, v3

    const/4 v6, 0x3

    aput-object v2, v0, v6

    new-array v2, v1, [Ljava/lang/String;

    const-string v7, "fstat"

    aput-object v7, v2, v4

    aput-object v5, v2, v3

    const/4 v7, 0x4

    aput-object v2, v0, v7

    new-array v2, v1, [Ljava/lang/String;

    const-string v8, "fstatat"

    aput-object v8, v2, v4

    aput-object v5, v2, v3

    const/4 v8, 0x5

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    const-string v9, "__statx"

    aput-object v9, v2, v4

    aput-object v5, v2, v3

    const/4 v5, 0x6

    aput-object v2, v0, v5

    new-array v2, v1, [Ljava/lang/String;

    const-string v9, "fopen"

    aput-object v9, v2, v4

    const-string/jumbo v9, "\u6587\u4ef6\u8bfb\u53d6"

    aput-object v9, v2, v3

    const/4 v10, 0x7

    aput-object v2, v0, v10

    new-array v2, v1, [Ljava/lang/String;

    const-string v11, "fopen64"

    aput-object v11, v2, v4

    aput-object v9, v2, v3

    const/16 v11, 0x8

    aput-object v2, v0, v11

    new-array v2, v1, [Ljava/lang/String;

    const-string v12, "open"

    aput-object v12, v2, v4

    aput-object v9, v2, v3

    const/16 v12, 0x9

    aput-object v2, v0, v12

    new-array v2, v1, [Ljava/lang/String;

    const-string v13, "__open_2"

    aput-object v13, v2, v4

    aput-object v9, v2, v3

    const/16 v13, 0xa

    aput-object v2, v0, v13

    new-array v2, v1, [Ljava/lang/String;

    const-string v14, "open64"

    aput-object v14, v2, v4

    aput-object v9, v2, v3

    const/16 v9, 0xb

    aput-object v2, v0, v9

    new-array v2, v1, [Ljava/lang/String;

    const-string v14, "opendir"

    aput-object v14, v2, v4

    const-string/jumbo v14, "\u76ee\u5f55\u904d\u5386"

    aput-object v14, v2, v3

    const/16 v15, 0xc

    aput-object v2, v0, v15

    new-array v2, v1, [Ljava/lang/String;

    const-string v16, "readdir"

    aput-object v16, v2, v4

    aput-object v14, v2, v3

    const/16 v16, 0xd

    aput-object v2, v0, v16

    new-array v2, v1, [Ljava/lang/String;

    const-string v16, "readdir64"

    aput-object v16, v2, v4

    aput-object v14, v2, v3

    const/16 v16, 0xe

    aput-object v2, v0, v16

    new-array v2, v1, [Ljava/lang/String;

    const-string v16, "scandir"

    aput-object v16, v2, v4

    aput-object v14, v2, v3

    const/16 v14, 0xf

    aput-object v2, v0, v14

    new-array v2, v1, [Ljava/lang/String;

    const-string v14, "readlink"

    aput-object v14, v2, v4

    const-string/jumbo v14, "\u94fe\u63a5\u89e3\u6790"

    aput-object v14, v2, v3

    const/16 v14, 0x10

    aput-object v2, v0, v14

    new-array v2, v1, [Ljava/lang/String;

    const-string v14, "readlinkat"

    aput-object v14, v2, v4

    const-string/jumbo v14, "\u94fe\u63a5\u89e3\u6790"

    aput-object v14, v2, v3

    const/16 v14, 0x11

    aput-object v2, v0, v14

    new-array v2, v1, [Ljava/lang/String;

    const-string v14, "realpath"

    aput-object v14, v2, v4

    const-string/jumbo v14, "\u8def\u5f84\u89e3\u6790"

    aput-object v14, v2, v3

    const/16 v14, 0x12

    aput-object v2, v0, v14

    new-array v2, v1, [Ljava/lang/String;

    const-string/jumbo v14, "system"

    aput-object v14, v2, v4

    const-string/jumbo v14, "\u547d\u4ee4\u6267\u884c"

    aput-object v14, v2, v3

    const/16 v16, 0x13

    aput-object v2, v0, v16

    new-array v2, v1, [Ljava/lang/String;

    const-string v16, "popen"

    aput-object v16, v2, v4

    aput-object v14, v2, v3

    const/16 v16, 0x14

    aput-object v2, v0, v16

    new-array v2, v1, [Ljava/lang/String;

    const-string v16, "execve"

    aput-object v16, v2, v4

    aput-object v14, v2, v3

    const/16 v16, 0x15

    aput-object v2, v0, v16

    new-array v2, v1, [Ljava/lang/String;

    const-string v16, "execvp"

    aput-object v16, v2, v4

    aput-object v14, v2, v3

    const/16 v16, 0x16

    aput-object v2, v0, v16

    new-array v2, v1, [Ljava/lang/String;

    const-string v16, "fork"

    aput-object v16, v2, v4

    aput-object v14, v2, v3

    const/16 v14, 0x17

    aput-object v2, v0, v14

    new-array v2, v1, [Ljava/lang/String;

    const-string v14, "ioctl"

    aput-object v14, v2, v4

    const-string/jumbo v14, "\u8bbe\u5907\u63a7\u5236"

    aput-object v14, v2, v3

    const/16 v14, 0x18

    aput-object v2, v0, v14

    new-array v2, v1, [Ljava/lang/String;

    const-string v14, "mknod"

    aput-object v14, v2, v4

    const-string/jumbo v14, "\u8bbe\u5907\u8282\u70b9\u521b\u5efa"

    aput-object v14, v2, v3

    const/16 v14, 0x19

    aput-object v2, v0, v14

    new-array v2, v1, [Ljava/lang/String;

    const-string v14, "mount"

    aput-object v14, v2, v4

    const-string/jumbo v14, "\u6302\u8f7d"

    aput-object v14, v2, v3

    const/16 v14, 0x1a

    aput-object v2, v0, v14

    new-array v2, v1, [Ljava/lang/String;

    const-string v14, "ptrace"

    aput-object v14, v2, v4

    const-string/jumbo v14, "\u53cd\u8c03\u8bd5"

    aput-object v14, v2, v3

    const/16 v14, 0x1b

    aput-object v2, v0, v14

    new-array v2, v1, [Ljava/lang/String;

    const-string v14, "__system_property_get"

    aput-object v14, v2, v4

    const-string/jumbo v14, "\u7cfb\u7edf\u5c5e\u6027"

    aput-object v14, v2, v3

    const/16 v14, 0x1c

    aput-object v2, v0, v14

    new-array v2, v1, [Ljava/lang/String;

    const-string v14, "kill"

    aput-object v14, v2, v4

    const-string/jumbo v14, "\u8fdb\u7a0b\u63a7\u5236"

    aput-object v14, v2, v3

    const/16 v14, 0x1d

    aput-object v2, v0, v14

    new-array v2, v1, [Ljava/lang/String;

    const-string/jumbo v14, "unlink"

    aput-object v14, v2, v4

    const-string/jumbo v14, "\u6587\u4ef6\u5220\u9664"

    aput-object v14, v2, v3

    const/16 v14, 0x1e

    aput-object v2, v0, v14

    new-array v2, v1, [Ljava/lang/String;

    const-string v14, "mkdir"

    aput-object v14, v2, v4

    const-string/jumbo v14, "\u76ee\u5f55\u521b\u5efa"

    aput-object v14, v2, v3

    const/16 v14, 0x1f

    aput-object v2, v0, v14

    sput-object v0, Lcn/mhook/analyze/NativeGuardScanner;->WATCH:[[Ljava/lang/String;

    const/16 v0, 0x1c

    .line 69
    new-array v0, v0, [[Ljava/lang/String;

    new-array v2, v6, [Ljava/lang/String;

    const-string v14, "/proc/%d/exe"

    aput-object v14, v2, v4

    const-string/jumbo v14, "\u5f3a"

    aput-object v14, v2, v3

    const-string/jumbo v16, "\u626b\u63cf /proc/*/exe\uff0c\u914d\u5408 \"(deleted)\" \u8fc7\u6ee4\uff0c\u7528\u4e8e\u53d1\u73b0\u5185\u5b58 dump / \u52a8\u6001\u6ce8\u5165\u5de5\u5177\uff08\u53cd\u8c03\u8bd5\uff09"

    aput-object v16, v2, v1

    aput-object v2, v0, v4

    new-array v2, v6, [Ljava/lang/String;

    const-string v16, "(deleted)"

    aput-object v16, v2, v4

    aput-object v14, v2, v3

    const-string/jumbo v16, "\u4e0e /proc \u626b\u63cf\u914d\u5957\uff1a\u8bc6\u522b\u5df2\u88ab\u5220\u9664\u4f46\u4ecd\u6620\u5c04\u7684\u53ef\u6267\u884c\u6587\u4ef6\uff08frida-gadget / \u8131\u58f3\u5668\u5e38\u7528\u624b\u6cd5\uff09"

    aput-object v16, v2, v1

    aput-object v2, v0, v3

    new-array v2, v6, [Ljava/lang/String;

    const-string v16, "/proc/%d/fd/%d"

    aput-object v16, v2, v4

    aput-object v14, v2, v3

    const-string/jumbo v16, "\u904d\u5386\u5176\u4ed6\u8fdb\u7a0b fd \u5e76\u914d\u5408 mknod \u91cd\u5efa\u8bbe\u5907\u8282\u70b9\uff0c\u5c5e\u9a71\u52a8\u6ce8\u5165 / fd \u7a83\u53d6\u624b\u6cd5"

    aput-object v16, v2, v1

    aput-object v2, v0, v1

    new-array v2, v6, [Ljava/lang/String;

    const-string v16, "/dev/input/"

    aput-object v16, v2, v4

    const-string/jumbo v16, "\u4e2d"

    aput-object v16, v2, v3

    const-string/jumbo v17, "\u679a\u4e3e /dev/input \u8f93\u5165\u8bbe\u5907\uff08\u89e6\u6478\u6ce8\u5165 / \u8f93\u5165\u5c42 hook \u524d\u7f6e\u63a2\u6d4b\uff09"

    aput-object v17, v2, v1

    aput-object v2, v0, v6

    new-array v2, v6, [Ljava/lang/String;

    const-string v17, "/dev"

    aput-object v17, v2, v4

    aput-object v16, v2, v3

    const-string/jumbo v17, "\u626b\u63cf /dev \u5b57\u7b26\u8bbe\u5907\u8282\u70b9\uff0c\u7528\u4e8e\u5b9a\u4f4d\u81ea\u5b9a\u4e49\u9a71\u52a8\uff08\u5185\u6838\u6a21\u5757 / \u89e6\u6478\u9a71\u52a8\uff09"

    aput-object v17, v2, v1

    aput-object v2, v0, v7

    new-array v2, v6, [Ljava/lang/String;

    const-string v7, "gpiochip"

    aput-object v7, v2, v4

    const-string/jumbo v7, "\u5f31"

    aput-object v7, v2, v3

    const-string/jumbo v17, "\u6392\u9664\u9879\uff1a\u626b\u63cf /dev \u65f6\u8df3\u8fc7\u5185\u6838 gpiochip \u8bbe\u5907"

    aput-object v17, v2, v1

    aput-object v2, v0, v8

    new-array v2, v6, [Ljava/lang/String;

    const-string v8, "/proc"

    aput-object v8, v2, v4

    aput-object v16, v2, v3

    const-string/jumbo v8, "\u904d\u5386 /proc \u8fdb\u7a0b\u5217\u8868\uff08\u53cd\u8c03\u8bd5 / \u76ee\u6807\u8fdb\u7a0b\u5b9a\u4f4d\uff09"

    aput-object v8, v2, v1

    aput-object v2, v0, v5

    new-array v2, v6, [Ljava/lang/String;

    const-string v5, "/data/adb/"

    aput-object v5, v2, v4

    aput-object v16, v2, v3

    const-string/jumbo v5, "\u8bbf\u95ee /data/adb\uff08\u901a\u5e38\u9700\u8981 root\uff0c\u5c5e root \u73af\u5883\u7279\u5f81\uff09"

    aput-object v5, v2, v1

    aput-object v2, v0, v10

    new-array v2, v6, [Ljava/lang/String;

    const-string v5, "/data/local/tmp"

    aput-object v5, v2, v4

    aput-object v16, v2, v3

    const-string/jumbo v5, "\u8bbf\u95ee /data/local/tmp\uff08\u4e34\u65f6\u6267\u884c\u76ee\u5f55\uff09"

    aput-object v5, v2, v1

    aput-object v2, v0, v11

    new-array v2, v6, [Ljava/lang/String;

    const-string/jumbo v5, "su -c"

    aput-object v5, v2, v4

    aput-object v14, v2, v3

    const-string/jumbo v5, "\u4ee5 root \u6267\u884c\u547d\u4ee4\uff08\u63d0\u6743\u7279\u5f81\uff09"

    aput-object v5, v2, v1

    aput-object v2, v0, v12

    new-array v2, v6, [Ljava/lang/String;

    const-string/jumbo v5, "su"

    aput-object v5, v2, v4

    aput-object v7, v2, v3

    const-string/jumbo v5, "\u53ef\u80fd\u4e3a root \u68c0\u6d4b\u6216\u63d0\u6743\uff1b\u9700\u7ed3\u5408\u4e0a\u4e0b\u6587\u786e\u8ba4"

    aput-object v5, v2, v1

    aput-object v2, v0, v13

    new-array v2, v6, [Ljava/lang/String;

    const-string v5, "magisk"

    aput-object v5, v2, v4

    aput-object v14, v2, v3

    const-string v5, "Magisk \u73af\u5883\u68c0\u6d4b"

    aput-object v5, v2, v1

    aput-object v2, v0, v9

    new-array v2, v6, [Ljava/lang/String;

    const-string/jumbo v5, "supersu"

    aput-object v5, v2, v4

    aput-object v14, v2, v3

    const-string v5, "SuperSU root \u68c0\u6d4b"

    aput-object v5, v2, v1

    aput-object v2, v0, v15

    new-array v2, v6, [Ljava/lang/String;

    const-string v5, "kingroot"

    aput-object v5, v2, v4

    aput-object v14, v2, v3

    const-string v5, "KingRoot root \u68c0\u6d4b"

    aput-object v5, v2, v1

    const/16 v5, 0xd

    aput-object v2, v0, v5

    new-array v2, v6, [Ljava/lang/String;

    const-string/jumbo v5, "xposed"

    aput-object v5, v2, v4

    aput-object v14, v2, v3

    const-string v5, "Xposed \u6846\u67b6\u68c0\u6d4b"

    aput-object v5, v2, v1

    const/16 v5, 0xe

    aput-object v2, v0, v5

    new-array v2, v6, [Ljava/lang/String;

    const-string v5, "frida"

    aput-object v5, v2, v4

    aput-object v14, v2, v3

    const-string v5, "Frida \u68c0\u6d4b"

    aput-object v5, v2, v1

    const/16 v5, 0xf

    aput-object v2, v0, v5

    new-array v2, v6, [Ljava/lang/String;

    const-string/jumbo v5, "substrate"

    aput-object v5, v2, v4

    aput-object v14, v2, v3

    const-string v5, "Cydia Substrate \u68c0\u6d4b"

    aput-object v5, v2, v1

    const/16 v5, 0x10

    aput-object v2, v0, v5

    new-array v2, v6, [Ljava/lang/String;

    const-string v5, "busybox"

    aput-object v5, v2, v4

    aput-object v16, v2, v3

    const-string v5, "BusyBox \u73af\u5883\u7279\u5f81"

    aput-object v5, v2, v1

    const/16 v5, 0x11

    aput-object v2, v0, v5

    new-array v2, v6, [Ljava/lang/String;

    const-string v5, "/system/xbin/su"

    aput-object v5, v2, v4

    aput-object v14, v2, v3

    const-string v5, "root \u4e8c\u8fdb\u5236\u63a2\u6d4b"

    aput-object v5, v2, v1

    const/16 v8, 0x12

    aput-object v2, v0, v8

    new-array v2, v6, [Ljava/lang/String;

    const-string v8, "/system/bin/su"

    aput-object v8, v2, v4

    aput-object v14, v2, v3

    aput-object v5, v2, v1

    const/16 v8, 0x13

    aput-object v2, v0, v8

    new-array v2, v6, [Ljava/lang/String;

    const-string v8, "/sbin/su"

    aput-object v8, v2, v4

    aput-object v14, v2, v3

    aput-object v5, v2, v1

    const/16 v5, 0x14

    aput-object v2, v0, v5

    new-array v2, v6, [Ljava/lang/String;

    const-string v5, "/su/bin"

    aput-object v5, v2, v4

    aput-object v14, v2, v3

    const-string v5, "Magisk su \u8def\u5f84\u63a2\u6d4b"

    aput-object v5, v2, v1

    const/16 v5, 0x15

    aput-object v2, v0, v5

    new-array v2, v6, [Ljava/lang/String;

    const-string v5, "ULT"

    aput-object v5, v2, v4

    aput-object v16, v2, v3

    const-string/jumbo v5, "\u5916\u90e8\u8d44\u6e90\u76ee\u5f55\uff08\u56fe\u6807/\u914d\u7f6e\uff09\u63a2\u6d4b\uff0c\u975e\u963b\u65ad\u6027\u52a0\u8f7d\u5206\u652f"

    aput-object v5, v2, v1

    const/16 v5, 0x16

    aput-object v2, v0, v5

    new-array v2, v6, [Ljava/lang/String;

    const-string v5, "screencap"

    aput-object v5, v2, v4

    aput-object v16, v2, v3

    const-string/jumbo v5, "\u622a\u5c4f\u8c03\u7528\uff08\u8bfb\u5c4f\u7c7b\u529f\u80fd\uff09"

    aput-object v5, v2, v1

    const/16 v5, 0x17

    aput-object v2, v0, v5

    new-array v2, v6, [Ljava/lang/String;

    const-string v5, "screenrecord"

    aput-object v5, v2, v4

    aput-object v16, v2, v3

    const-string/jumbo v5, "\u5f55\u5c4f\u8c03\u7528"

    aput-object v5, v2, v1

    const/16 v5, 0x18

    aput-object v2, v0, v5

    new-array v2, v6, [Ljava/lang/String;

    const-string v5, "install_driver"

    aput-object v5, v2, v4

    aput-object v16, v2, v3

    const-string/jumbo v5, "\u9a71\u52a8\u88c5\u8f7d\u5165\u53e3"

    aput-object v5, v2, v1

    const/16 v5, 0x19

    aput-object v2, v0, v5

    new-array v2, v6, [Ljava/lang/String;

    const-string v5, "ro.build.version"

    aput-object v5, v2, v4

    aput-object v7, v2, v3

    const-string/jumbo v5, "\u8bfb\u53d6\u7cfb\u7edf\u7248\u672c\u505a\u517c\u5bb9\u5206\u652f"

    aput-object v5, v2, v1

    const/16 v5, 0x1a

    aput-object v2, v0, v5

    new-array v2, v6, [Ljava/lang/String;

    const-string/jumbo v5, "suspend"

    aput-object v5, v2, v4

    aput-object v7, v2, v3

    const-string/jumbo v3, "\u53ef\u80fd\u4e3a\u8fdb\u7a0b\u6302\u8d77/\u53cd\u8c03\u8bd5"

    aput-object v3, v2, v1

    const/16 v1, 0x1b

    aput-object v2, v0, v1

    sput-object v0, Lcn/mhook/analyze/NativeGuardScanner;->PATTERNS:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildPltMap(Ljava/io/RandomAccessFile;Lcn/mhook/analyze/NativeGuardScanner$Sec;Lcn/mhook/analyze/NativeGuardScanner$Sec;Lcn/mhook/analyze/NativeGuardScanner$Sec;Lcn/mhook/analyze/NativeGuardScanner$Sec;Z)Ljava/util/Map;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/RandomAccessFile;",
            "Lcn/mhook/analyze/NativeGuardScanner$Sec;",
            "Lcn/mhook/analyze/NativeGuardScanner$Sec;",
            "Lcn/mhook/analyze/NativeGuardScanner$Sec;",
            "Lcn/mhook/analyze/NativeGuardScanner$Sec;",
            "Z)",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move/from16 v4, p5

    .line 348
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    .line 349
    iget-wide v6, v1, Lcn/mhook/analyze/NativeGuardScanner$Sec;->entsize:J

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-gtz v6, :cond_0

    goto/16 :goto_3

    .line 350
    :cond_0
    iget-wide v6, v1, Lcn/mhook/analyze/NativeGuardScanner$Sec;->size:J

    iget-wide v10, v1, Lcn/mhook/analyze/NativeGuardScanner$Sec;->entsize:J

    div-long/2addr v6, v10

    long-to-int v6, v6

    .line 351
    iget-wide v10, v1, Lcn/mhook/analyze/NativeGuardScanner$Sec;->off:J

    iget-wide v12, v1, Lcn/mhook/analyze/NativeGuardScanner$Sec;->size:J

    const-wide/32 v14, 0x800000

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    long-to-int v7, v12

    invoke-static {v0, v10, v11, v7}, Lcn/mhook/analyze/NativeGuardScanner;->readAt(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v7

    .line 352
    iget-wide v10, v2, Lcn/mhook/analyze/NativeGuardScanner$Sec;->off:J

    iget-wide v12, v2, Lcn/mhook/analyze/NativeGuardScanner$Sec;->size:J

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    long-to-int v12, v12

    invoke-static {v0, v10, v11, v12}, Lcn/mhook/analyze/NativeGuardScanner;->readAt(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v10

    .line 353
    iget-wide v11, v3, Lcn/mhook/analyze/NativeGuardScanner$Sec;->off:J

    iget-wide v13, v3, Lcn/mhook/analyze/NativeGuardScanner$Sec;->size:J

    move-wide v15, v8

    const-wide/32 v8, 0x400000

    invoke-static {v13, v14, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    long-to-int v3, v8

    invoke-static {v0, v11, v12, v3}, Lcn/mhook/analyze/NativeGuardScanner;->readAt(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v0

    .line 354
    iget-wide v8, v2, Lcn/mhook/analyze/NativeGuardScanner$Sec;->entsize:J

    cmp-long v3, v8, v15

    if-lez v3, :cond_1

    iget-wide v2, v2, Lcn/mhook/analyze/NativeGuardScanner$Sec;->entsize:J

    long-to-int v2, v2

    goto :goto_0

    :cond_1
    const/16 v2, 0x18

    .line 355
    :goto_0
    iget-wide v8, v1, Lcn/mhook/analyze/NativeGuardScanner$Sec;->entsize:J

    long-to-int v1, v8

    const/4 v3, 0x0

    :cond_2
    :goto_1
    if-ge v3, v6, :cond_4

    mul-int v8, v3, v1

    const/16 v9, 0x8

    add-int/2addr v8, v9

    .line 358
    invoke-static {v7, v8, v9, v4}, Lcn/mhook/analyze/NativeGuardScanner;->rd([BIIZ)J

    move-result-wide v8

    const/16 v11, 0x20

    ushr-long/2addr v8, v11

    long-to-int v8, v8

    move-object/from16 v9, p1

    .line 360
    iget-wide v11, v9, Lcn/mhook/analyze/NativeGuardScanner$Sec;->addr:J

    add-int/lit8 v3, v3, 0x1

    int-to-long v13, v3

    const-wide/16 v15, 0x10

    mul-long/2addr v13, v15

    add-long/2addr v11, v13

    mul-int/2addr v8, v2

    add-int v13, v8, v2

    .line 363
    array-length v14, v10

    if-gt v13, v14, :cond_3

    const/4 v13, 0x4

    .line 364
    invoke-static {v10, v8, v13, v4}, Lcn/mhook/analyze/NativeGuardScanner;->rd([BIIZ)J

    move-result-wide v13

    long-to-int v8, v13

    .line 365
    invoke-static {v0, v8}, Lcn/mhook/analyze/NativeGuardScanner;->cstr([BI)Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    :cond_3
    const/4 v8, 0x0

    :goto_2
    if-eqz v8, :cond_2

    .line 367
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_2

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v5, v11, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_4
    :goto_3
    return-object v5
.end method

.method private static containsAny(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 4

    .line 493
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 494
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private static cstr([BI)Ljava/lang/String;
    .locals 3

    if-ltz p1, :cond_2

    .line 533
    array-length v0, p0

    if-lt p1, v0, :cond_0

    goto :goto_1

    :cond_0
    move v0, p1

    .line 535
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    aget-byte v1, p0, v0

    if-eqz v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 536
    :cond_1
    new-instance v1, Ljava/lang/String;

    sub-int/2addr v0, p1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, p1, v0, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v1

    :cond_2
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static indexOf([B[B)I
    .locals 6

    .line 540
    array-length v0, p1

    const/4 v1, -0x1

    if-eqz v0, :cond_3

    array-length v0, p0

    array-length v2, p1

    if-ge v0, v2, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    move v2, v0

    .line 542
    :goto_0
    array-length v3, p0

    array-length v4, p1

    sub-int/2addr v3, v4

    if-gt v2, v3, :cond_3

    move v3, v0

    .line 543
    :goto_1
    array-length v4, p1

    if-ge v3, v4, :cond_2

    add-int v4, v2, v3

    .line 544
    aget-byte v4, p0, v4

    aget-byte v5, p1, v3

    if-eq v4, v5, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    return v2

    :cond_3
    :goto_2
    return v1
.end method

.method static synthetic lambda$scan$0(Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 207
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$scan$1(Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 251
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private static oneLine(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 499
    const-string v0, "\r"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\n"

    const-string v1, "\\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 500
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x5a

    if-le v0, v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string/jumbo v0, "\u2026"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static pickBest(Ljava/util/List;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    .line 450
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 453
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, -0x1

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 455
    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x6

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    .line 456
    :goto_1
    const-string v4, "%"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    add-int/lit8 v3, v3, 0x1

    .line 457
    :cond_3
    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    add-int/lit8 v3, v3, -0x3

    .line 458
    :cond_4
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x3

    if-le v4, v5, :cond_5

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x50

    if-ge v4, v5, :cond_5

    add-int/lit8 v3, v3, 0x3

    .line 459
    :cond_5
    const-string v4, "^[A-Za-z0-9_./%\\-]+$"

    invoke-virtual {v2, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    add-int/lit8 v3, v3, 0x1

    :cond_6
    if-le v3, v1, :cond_1

    move-object v0, v2

    move v1, v3

    goto :goto_0

    :cond_7
    :goto_2
    return-object v0
.end method

.method private static rd([BIIZ)J
    .locals 7

    const-wide/16 v0, 0xff

    const/16 v2, 0x8

    const-wide/16 v3, 0x0

    if-eqz p3, :cond_1

    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ltz p2, :cond_0

    shl-long/2addr v3, v2

    add-int p3, p1, p2

    .line 508
    aget-byte p3, p0, p3

    int-to-long v5, p3

    and-long/2addr v5, v0

    or-long/2addr v3, v5

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_0
    return-wide v3

    :cond_1
    const/4 p3, 0x0

    :goto_1
    if-ge p3, p2, :cond_2

    shl-long/2addr v3, v2

    add-int v5, p1, p3

    .line 510
    aget-byte v5, p0, v5

    int-to-long v5, v5

    and-long/2addr v5, v0

    or-long/2addr v3, v5

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_2
    return-wide v3
.end method

.method private static readAt(Ljava/io/RandomAccessFile;JI)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 516
    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    new-array v1, p3, [B

    .line 517
    invoke-virtual {p0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    move p1, v0

    :goto_0
    if-ge p1, p3, :cond_1

    sub-int p2, p3, p1

    .line 520
    invoke-virtual {p0, v1, p1, p2}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result p2

    if-gtz p2, :cond_0

    goto :goto_1

    :cond_0
    add-int/2addr p1, p2

    goto :goto_0

    :cond_1
    :goto_1
    if-ge p1, p3, :cond_2

    .line 525
    new-array p0, p1, [B

    .line 526
    invoke-static {v1, v0, p0, v0, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p0

    :cond_2
    return-object v1
.end method

.method private static readSections(Ljava/io/RandomAccessFile;JIIZ)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/RandomAccessFile;",
            "JIIZ)",
            "Ljava/util/List<",
            "Lcn/mhook/analyze/NativeGuardScanner$Sec;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    mul-int v0, p4, p3

    .line 315
    invoke-static {p0, p1, p2, v0}, Lcn/mhook/analyze/NativeGuardScanner;->readAt(Ljava/io/RandomAccessFile;JI)[B

    move-result-object p1

    .line 316
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x0

    const/4 v3, 0x4

    if-ge v1, p4, :cond_0

    mul-int v4, v1, p3

    .line 319
    new-instance v5, Lcn/mhook/analyze/NativeGuardScanner$Sec;

    invoke-direct {v5, v2}, Lcn/mhook/analyze/NativeGuardScanner$Sec;-><init>(Lcn/mhook/analyze/NativeGuardScanner-IA;)V

    add-int/lit8 v2, v4, 0x4

    .line 320
    invoke-static {p1, v2, v3, p5}, Lcn/mhook/analyze/NativeGuardScanner;->rd([BIIZ)J

    move-result-wide v6

    long-to-int v2, v6

    iput v2, v5, Lcn/mhook/analyze/NativeGuardScanner$Sec;->type:I

    add-int/lit8 v2, v4, 0x10

    const/16 v6, 0x8

    .line 321
    invoke-static {p1, v2, v6, p5}, Lcn/mhook/analyze/NativeGuardScanner;->rd([BIIZ)J

    move-result-wide v7

    iput-wide v7, v5, Lcn/mhook/analyze/NativeGuardScanner$Sec;->addr:J

    add-int/lit8 v2, v4, 0x18

    .line 322
    invoke-static {p1, v2, v6, p5}, Lcn/mhook/analyze/NativeGuardScanner;->rd([BIIZ)J

    move-result-wide v7

    iput-wide v7, v5, Lcn/mhook/analyze/NativeGuardScanner$Sec;->off:J

    add-int/lit8 v2, v4, 0x20

    .line 323
    invoke-static {p1, v2, v6, p5}, Lcn/mhook/analyze/NativeGuardScanner;->rd([BIIZ)J

    move-result-wide v7

    iput-wide v7, v5, Lcn/mhook/analyze/NativeGuardScanner$Sec;->size:J

    add-int/lit8 v2, v4, 0x28

    .line 324
    invoke-static {p1, v2, v3, p5}, Lcn/mhook/analyze/NativeGuardScanner;->rd([BIIZ)J

    move-result-wide v7

    iput-wide v7, v5, Lcn/mhook/analyze/NativeGuardScanner$Sec;->link:J

    add-int/lit8 v2, v4, 0x2c

    .line 325
    invoke-static {p1, v2, v3, p5}, Lcn/mhook/analyze/NativeGuardScanner;->rd([BIIZ)J

    move-result-wide v2

    long-to-int v2, v2

    iput v2, v5, Lcn/mhook/analyze/NativeGuardScanner$Sec;->info:I

    add-int/lit8 v4, v4, 0x38

    .line 326
    invoke-static {p1, v4, v6, p5}, Lcn/mhook/analyze/NativeGuardScanner;->rd([BIIZ)J

    move-result-wide v2

    iput-wide v2, v5, Lcn/mhook/analyze/NativeGuardScanner$Sec;->entsize:J

    .line 327
    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 333
    :cond_0
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcn/mhook/analyze/NativeGuardScanner$Sec;

    iget v5, v4, Lcn/mhook/analyze/NativeGuardScanner$Sec;->type:I

    const/4 v6, 0x3

    if-ne v5, v6, :cond_1

    iget-wide v5, v4, Lcn/mhook/analyze/NativeGuardScanner$Sec;->size:J

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-lez v5, :cond_1

    move-object v2, v4

    goto :goto_1

    :cond_2
    if-eqz v2, :cond_3

    .line 335
    iget-wide v4, v2, Lcn/mhook/analyze/NativeGuardScanner$Sec;->off:J

    iget-wide v1, v2, Lcn/mhook/analyze/NativeGuardScanner$Sec;->size:J

    const-wide/32 v6, 0x100000

    invoke-static {v1, v2, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    invoke-static {p0, v4, v5, v1}, Lcn/mhook/analyze/NativeGuardScanner;->readAt(Ljava/io/RandomAccessFile;JI)[B

    move-result-object p0

    :goto_2
    if-ge v0, p4, :cond_3

    mul-int v1, v0, p3

    .line 338
    invoke-static {p1, v1, v3, p5}, Lcn/mhook/analyze/NativeGuardScanner;->rd([BIIZ)J

    move-result-wide v1

    .line 339
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcn/mhook/analyze/NativeGuardScanner$Sec;

    long-to-int v1, v1

    invoke-static {p0, v1}, Lcn/mhook/analyze/NativeGuardScanner;->cstr([BI)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v4, Lcn/mhook/analyze/NativeGuardScanner$Sec;->name:Ljava/lang/String;

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_3
    return-object p2
.end method

.method private static readStringAt(Ljava/io/RandomAccessFile;JLcn/mhook/analyze/NativeGuardScanner$Sec;)Ljava/lang/String;
    .locals 5

    const/4 v0, 0x0

    .line 431
    :try_start_0
    iget-wide v1, p3, Lcn/mhook/analyze/NativeGuardScanner$Sec;->addr:J

    cmp-long v1, p1, v1

    if-ltz v1, :cond_6

    iget-wide v1, p3, Lcn/mhook/analyze/NativeGuardScanner$Sec;->addr:J

    iget-wide v3, p3, Lcn/mhook/analyze/NativeGuardScanner$Sec;->size:J

    add-long/2addr v1, v3

    cmp-long v1, p1, v1

    if-ltz v1, :cond_0

    goto :goto_3

    .line 432
    :cond_0
    iget-wide v1, p3, Lcn/mhook/analyze/NativeGuardScanner$Sec;->off:J

    iget-wide v3, p3, Lcn/mhook/analyze/NativeGuardScanner$Sec;->addr:J

    sub-long/2addr p1, v3

    add-long/2addr v1, p1

    const/16 p1, 0xc8

    .line 433
    invoke-static {p0, v1, v2, p1}, Lcn/mhook/analyze/NativeGuardScanner;->readAt(Ljava/io/RandomAccessFile;JI)[B

    move-result-object p0

    const/4 p1, 0x0

    move p2, p1

    .line 435
    :goto_0
    array-length p3, p0

    if-ge p2, p3, :cond_1

    aget-byte p3, p0, p2

    if-eqz p3, :cond_1

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p3, 0x3

    if-ge p2, p3, :cond_2

    return-object v0

    .line 437
    :cond_2
    new-instance p3, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p3, p0, p1, p2, v1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 438
    :goto_1
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p0

    if-ge p1, p0, :cond_5

    .line 439
    invoke-virtual {p3, p1}, Ljava/lang/String;->charAt(I)C

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p2, 0x20

    if-lt p0, p2, :cond_4

    const/16 p2, 0x7f

    if-ne p0, p2, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    return-object v0

    :cond_5
    return-object p3

    :catchall_0
    :cond_6
    :goto_3
    return-object v0
.end method

.method public static scan(Ljava/io/File;)Lcn/mhook/analyze/NativeGuardScanner$Result;
    .locals 27

    .line 126
    new-instance v1, Lcn/mhook/analyze/NativeGuardScanner$Result;

    invoke-direct {v1}, Lcn/mhook/analyze/NativeGuardScanner$Result;-><init>()V

    .line 127
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 128
    :try_start_0
    new-instance v4, Ljava/io/RandomAccessFile;

    const-string v0, "r"

    move-object/from16 v10, p0

    invoke-direct {v4, v10, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    const/16 v0, 0x40

    .line 129
    :try_start_1
    new-array v0, v0, [B

    .line 130
    invoke-virtual {v4, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    const/4 v11, 0x0

    .line 131
    aget-byte v5, v0, v11

    const/16 v6, 0x7f

    if-ne v5, v6, :cond_20

    const/4 v12, 0x1

    aget-byte v5, v0, v12

    const/16 v6, 0x45

    if-ne v5, v6, :cond_20

    const/4 v13, 0x2

    aget-byte v5, v0, v13

    const/16 v6, 0x4c

    if-ne v5, v6, :cond_20

    const/4 v5, 0x3

    aget-byte v5, v0, v5

    const/16 v6, 0x46

    if-eq v5, v6, :cond_0

    goto/16 :goto_10

    :cond_0
    const/4 v14, 0x4

    .line 136
    aget-byte v5, v0, v14

    and-int/lit16 v5, v5, 0xff

    if-ne v5, v13, :cond_1

    move v5, v12

    goto :goto_0

    :cond_1
    move v5, v11

    :goto_0
    const/4 v6, 0x5

    .line 137
    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    if-ne v6, v12, :cond_2

    move v9, v12

    goto :goto_1

    :cond_2
    move v9, v11

    :goto_1
    if-nez v5, :cond_3

    .line 139
    const-string v0, "  \uff08\u5f53\u524d\u4ec5\u652f\u6301 64 \u4f4d ELF \u7684\u68c0\u6d4b\u70b9\u626b\u63cf\uff09\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcn/mhook/analyze/NativeGuardScanner$Result;->report:Ljava/lang/String;

    goto/16 :goto_11

    :cond_3
    const/16 v5, 0x12

    .line 143
    invoke-static {v0, v5, v13, v9}, Lcn/mhook/analyze/NativeGuardScanner;->rd([BIIZ)J

    move-result-wide v5

    const-wide/16 v7, 0xb7

    cmp-long v7, v5, v7

    const-wide/16 v15, 0x3e

    if-eqz v7, :cond_4

    cmp-long v7, v5, v15

    if-eqz v7, :cond_4

    .line 145
    const-string v0, "  \uff08\u67b6\u6784 0x"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v5, v6}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " \u6682\u4e0d\u652f\u6301\u6307\u4ee4\u7ea7\u626b\u63cf\uff0c\u4ec5\u505a\u5b57\u7b26\u4e32\u7279\u5f81\u5339\u914d\uff09\n"

    .line 146
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 147
    invoke-static {v10}, Lcn/mhook/analyze/NativeGuardScanner;->stringOnly(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcn/mhook/analyze/NativeGuardScanner$Result;->report:Ljava/lang/String;

    goto/16 :goto_11

    :cond_4
    cmp-long v5, v5, v15

    if-nez v5, :cond_5

    .line 151
    const-string v0, "  \uff08x86_64 \u6307\u4ee4\u89e3\u7801\u672a\u5b9e\u73b0\uff0c\u4ec5\u505a\u5b57\u7b26\u4e32\u7279\u5f81\u5339\u914d\uff09\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 152
    invoke-static {v10}, Lcn/mhook/analyze/NativeGuardScanner;->stringOnly(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcn/mhook/analyze/NativeGuardScanner$Result;->report:Ljava/lang/String;

    goto/16 :goto_11

    :cond_5
    const/16 v5, 0x28

    const/16 v6, 0x8

    .line 156
    invoke-static {v0, v5, v6, v9}, Lcn/mhook/analyze/NativeGuardScanner;->rd([BIIZ)J

    move-result-wide v5

    const/16 v7, 0x3a

    .line 157
    invoke-static {v0, v7, v13, v9}, Lcn/mhook/analyze/NativeGuardScanner;->rd([BIIZ)J

    move-result-wide v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    long-to-int v7, v7

    const/16 v8, 0x3c

    move-object/from16 v16, v4

    .line 158
    :try_start_2
    invoke-static {v0, v8, v13, v9}, Lcn/mhook/analyze/NativeGuardScanner;->rd([BIIZ)J

    move-result-wide v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    long-to-int v8, v3

    const-wide/16 v17, 0x0

    cmp-long v0, v5, v17

    if-lez v0, :cond_1f

    if-gtz v8, :cond_6

    goto/16 :goto_f

    :cond_6
    move-object/from16 v4, v16

    .line 165
    :try_start_3
    invoke-static/range {v4 .. v9}, Lcn/mhook/analyze/NativeGuardScanner;->readSections(Ljava/io/RandomAccessFile;JIIZ)Ljava/util/List;

    move-result-object v0

    .line 166
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 167
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcn/mhook/analyze/NativeGuardScanner$Sec;

    iget-object v6, v5, Lcn/mhook/analyze/NativeGuardScanner$Sec;->name:Ljava/lang/String;

    if-eqz v6, :cond_7

    iget-object v6, v5, Lcn/mhook/analyze/NativeGuardScanner$Sec;->name:Ljava/lang/String;

    invoke-interface {v3, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 169
    :cond_8
    const-string v0, ".text"

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/mhook/analyze/NativeGuardScanner$Sec;

    .line 170
    const-string v5, ".rodata"

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v10, v5

    check-cast v10, Lcn/mhook/analyze/NativeGuardScanner$Sec;

    .line 171
    const-string v5, ".plt"

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcn/mhook/analyze/NativeGuardScanner$Sec;

    .line 172
    const-string v6, ".rela.plt"

    invoke-interface {v3, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcn/mhook/analyze/NativeGuardScanner$Sec;

    .line 173
    const-string v7, ".dynsym"

    invoke-interface {v3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcn/mhook/analyze/NativeGuardScanner$Sec;

    .line 174
    const-string v8, ".dynstr"

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Lcn/mhook/analyze/NativeGuardScanner$Sec;

    if-eqz v0, :cond_1e

    if-nez v10, :cond_9

    goto/16 :goto_e

    .line 182
    :cond_9
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    if-eqz v5, :cond_a

    if-eqz v6, :cond_a

    if-eqz v7, :cond_a

    if-eqz v8, :cond_a

    .line 184
    invoke-static/range {v4 .. v9}, Lcn/mhook/analyze/NativeGuardScanner;->buildPltMap(Ljava/io/RandomAccessFile;Lcn/mhook/analyze/NativeGuardScanner$Sec;Lcn/mhook/analyze/NativeGuardScanner$Sec;Lcn/mhook/analyze/NativeGuardScanner$Sec;Lcn/mhook/analyze/NativeGuardScanner$Sec;Z)Ljava/util/Map;

    move-result-object v3

    .line 188
    :cond_a
    iget-wide v5, v0, Lcn/mhook/analyze/NativeGuardScanner$Sec;->off:J

    iget-wide v7, v0, Lcn/mhook/analyze/NativeGuardScanner$Sec;->size:J

    move/from16 v16, v11

    move/from16 v19, v12

    const-wide/32 v11, 0x4000000

    invoke-static {v7, v8, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    long-to-int v7, v7

    invoke-static {v4, v5, v6, v7}, Lcn/mhook/analyze/NativeGuardScanner;->readAt(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v5

    .line 189
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    .line 190
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 191
    new-instance v8, Ljava/util/LinkedHashSet;

    invoke-direct {v8}, Ljava/util/LinkedHashSet;-><init>()V

    move/from16 v20, v13

    .line 192
    new-instance v13, Ljava/util/LinkedHashMap;

    invoke-direct {v13}, Ljava/util/LinkedHashMap;-><init>()V

    .line 193
    sget-object v15, Lcn/mhook/analyze/NativeGuardScanner;->WATCH:[[Ljava/lang/String;

    move-wide/from16 v21, v11

    array-length v11, v15
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    move/from16 v12, v16

    :goto_3
    if-ge v12, v11, :cond_b

    :try_start_4
    aget-object v23, v15, v12

    aget-object v14, v23, v16

    invoke-interface {v8, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    aget-object v14, v23, v16
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object/from16 p0, v4

    :try_start_5
    aget-object v4, v23, v19

    invoke-interface {v13, v14, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v12, v12, 0x1

    const/4 v14, 0x4

    move-object/from16 v4, p0

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object/from16 p0, v4

    goto/16 :goto_12

    :cond_b
    move-object/from16 p0, v4

    .line 195
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_10

    move/from16 v4, v16

    :goto_4
    add-int/lit8 v11, v4, 0x4

    .line 196
    array-length v12, v5

    if-gt v11, v12, :cond_10

    move/from16 v14, v19

    const/4 v12, 0x4

    .line 197
    invoke-static {v5, v4, v12, v14}, Lcn/mhook/analyze/NativeGuardScanner;->rd([BIIZ)J

    move-result-wide v23

    const-wide v14, 0xfc000000L

    and-long v14, v23, v14

    const-wide v25, 0x94000000L

    cmp-long v14, v14, v25

    if-eqz v14, :cond_c

    move-object/from16 v25, v5

    move-object/from16 v23, v13

    goto :goto_5

    :cond_c
    const-wide/32 v14, 0x3ffffff

    and-long v14, v23, v14

    const-wide/32 v25, 0x2000000

    and-long v23, v23, v25

    cmp-long v23, v23, v17

    if-eqz v23, :cond_d

    sub-long v14, v14, v21

    :cond_d
    move-object/from16 v23, v13

    .line 201
    iget-wide v12, v0, Lcn/mhook/analyze/NativeGuardScanner$Sec;->addr:J

    move-object/from16 v25, v5

    int-to-long v4, v4

    add-long/2addr v12, v4

    shl-long v4, v14, v20

    add-long/2addr v4, v12

    .line 203
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_e

    goto :goto_5

    .line 205
    :cond_e
    invoke-interface {v8, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_f

    goto :goto_5

    .line 207
    :cond_f
    new-instance v5, Lcn/mhook/analyze/NativeGuardScanner$$ExternalSyntheticLambda1;

    invoke-direct {v5}, Lcn/mhook/analyze/NativeGuardScanner$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v6, v4, v5}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 208
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v7, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_5
    move v4, v11

    move-object/from16 v13, v23

    move-object/from16 v5, v25

    const/16 v19, 0x1

    goto :goto_4

    :cond_10
    move-object/from16 v23, v13

    .line 211
    invoke-interface {v6}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_11

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    iget v5, v1, Lcn/mhook/analyze/NativeGuardScanner$Result;->probeCallCount:I

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/2addr v5, v4

    iput v5, v1, Lcn/mhook/analyze/NativeGuardScanner$Result;->probeCallCount:I

    goto :goto_6

    .line 212
    :cond_11
    invoke-interface {v6}, Ljava/util/Map;->size()I

    move-result v3

    iput v3, v1, Lcn/mhook/analyze/NativeGuardScanner$Result;->probeSymbolKinds:I

    .line 215
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 216
    invoke-interface {v7}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_7
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v12, v4

    check-cast v12, Ljava/lang/Long;

    .line 217
    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    move-object/from16 v4, p0

    move-object v5, v0

    move-object v0, v6

    move-object v6, v10

    :try_start_6
    invoke-static/range {v4 .. v9}, Lcn/mhook/analyze/NativeGuardScanner;->stringsNear(Ljava/io/RandomAccessFile;Lcn/mhook/analyze/NativeGuardScanner$Sec;Lcn/mhook/analyze/NativeGuardScanner$Sec;JZ)Ljava/util/List;

    move-result-object v7

    invoke-interface {v3, v12, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 p0, v4

    move-object v10, v6

    move-object v6, v0

    move-object v0, v5

    goto :goto_7

    :cond_12
    move-object/from16 v4, p0

    move-object v0, v6

    move-object v6, v10

    .line 221
    iget-wide v7, v6, Lcn/mhook/analyze/NativeGuardScanner$Sec;->off:J

    iget-wide v9, v6, Lcn/mhook/analyze/NativeGuardScanner$Sec;->size:J

    move-wide/from16 v11, v21

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    long-to-int v5, v9

    invoke-static {v4, v7, v8, v5}, Lcn/mhook/analyze/NativeGuardScanner;->readAt(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v5

    .line 222
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 223
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    move/from16 v8, v16

    .line 224
    :goto_8
    sget-object v9, Lcn/mhook/analyze/NativeGuardScanner;->PATTERNS:[[Ljava/lang/String;

    array-length v10, v9

    if-ge v8, v10, :cond_14

    .line 225
    aget-object v9, v9, v8

    aget-object v9, v9, v16

    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v9, v10}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v9

    .line 226
    invoke-static {v5, v9}, Lcn/mhook/analyze/NativeGuardScanner;->indexOf([B[B)I

    move-result v9

    if-ltz v9, :cond_13

    .line 227
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget-wide v11, v6, Lcn/mhook/analyze/NativeGuardScanner$Sec;->addr:J

    int-to-long v13, v9

    add-long/2addr v11, v13

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v7, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v9, v1, Lcn/mhook/analyze/NativeGuardScanner$Result;->patternHits:I

    const/16 v19, 0x1

    add-int/lit8 v9, v9, 0x1

    iput v9, v1, Lcn/mhook/analyze/NativeGuardScanner$Result;->patternHits:I

    :cond_13
    add-int/lit8 v8, v8, 0x1

    goto :goto_8

    .line 231
    :cond_14
    const-string v8, "  \u8bf4\u660e\uff1a\u4ee5\u4e0b\u4e3a\u6307\u4ee4\u7ea7\u8fd8\u539f\u7684\u5ba2\u89c2\u4e8b\u5b9e\uff08\u8c03\u7528\u70b9/\u5f15\u7528\u5b57\u7b26\u4e32\uff09\uff0c\u89e3\u8bfb\u6309\u8bc1\u636e\u5206\u7ea7\u3002\n"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 233
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_15

    .line 234
    const-string v0, "  \u672a\u53d1\u73b0\u5173\u6ce8\u7c7b\u5bfc\u5165\u51fd\u6570\u7684\u8c03\u7528\u70b9\uff08\u53ef\u80fd\u4e3a\u9759\u6001\u94fe\u63a5\u6216\u8c03\u7528\u4e86\u672a\u5bfc\u5165\u7684\u5c01\u88c5\uff09\u3002\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_c

    .line 236
    :cond_15
    const-string v8, "  \u25cf \u6587\u4ef6/\u8fdb\u7a0b/\u6267\u884c\u7c7b\u5bfc\u5165\u51fd\u6570\u8c03\u7528\u70b9\uff08"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v1, Lcn/mhook/analyze/NativeGuardScanner$Result;->probeCallCount:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u5904\uff0c\u8986\u76d6 "

    .line 237
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v1, Lcn/mhook/analyze/NativeGuardScanner$Result;->probeSymbolKinds:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u4e2a\u7b26\u53f7\uff09\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 239
    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    .line 240
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .line 241
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 242
    const-string/jumbo v11, "\u5176\u5b83"

    move-object/from16 v12, v23

    invoke-interface {v12, v10, v11}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 243
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_a
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_17

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Long;

    .line 244
    invoke-interface {v3, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/List;

    .line 245
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 p0, v0

    .line 246
    const-string v0, "      - 0x"

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, "  "

    .line 247
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 249
    invoke-static {v14}, Lcn/mhook/analyze/NativeGuardScanner;->pickBest(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 250
    const-string v13, "  \u2190 \""

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-static {v0}, Lcn/mhook/analyze/NativeGuardScanner;->oneLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v13, 0x22

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 251
    :cond_16
    new-instance v0, Lcn/mhook/analyze/NativeGuardScanner$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcn/mhook/analyze/NativeGuardScanner$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v8, v11, v0}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p0

    goto :goto_a

    :cond_17
    move-object/from16 v23, v12

    goto/16 :goto_9

    .line 254
    :cond_18
    invoke-interface {v8}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 255
    const-string v8, "    ["

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "] "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u5904\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 256
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_19

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v15, 0xa

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_b

    .line 261
    :cond_1a
    :goto_c
    iget v0, v1, Lcn/mhook/analyze/NativeGuardScanner$Result;->patternHits:I

    if-lez v0, :cond_1b

    .line 262
    const-string v0, "  \u25cf \u5df2\u77e5\u63a2\u6d4b/\u73af\u5883\u7279\u5f81\uff08"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, v1, Lcn/mhook/analyze/NativeGuardScanner$Result;->patternHits:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u9879\uff09\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 263
    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 264
    sget-object v7, Lcn/mhook/analyze/NativeGuardScanner;->PATTERNS:[[Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    aget-object v7, v7, v8

    .line 265
    const-string v8, "      ["

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v19, 0x1

    aget-object v9, v7, v19

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "] \""

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    aget-object v9, v7, v16

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\" @0x"

    .line 266
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, "\n            \u2192 "

    .line 267
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v7, v7, v20

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v15, 0xa

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_d

    .line 270
    :cond_1b
    const-string v0, "  \u25cf \u672a\u547d\u4e2d\u5df2\u77e5\u63a2\u6d4b/\u73af\u5883\u7279\u5f81\u8868\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 274
    :cond_1c
    iget-wide v6, v6, Lcn/mhook/analyze/NativeGuardScanner$Sec;->addr:J

    invoke-static {v5, v6, v7}, Lcn/mhook/analyze/NativeGuardScanner;->shortIdentCandidates([BJ)Ljava/util/List;

    move-result-object v0

    .line 275
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1d

    .line 276
    const-string v3, "  \u25cf \u53ef\u7591\u8bbe\u5907/\u9a71\u52a8\u6807\u8bc6\u7b26\uff08\u542f\u53d1\u5f0f\uff0c\u9700\u4eba\u5de5\u786e\u8ba4\uff09\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 277
    const-string v3, "      "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ", "

    invoke-static {v5, v0}, Lcn/mhook/analyze/NativeGuardScanner$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v15, 0xa

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1d
    const/16 v15, 0xa

    .line 279
    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 281
    :try_start_7
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    goto :goto_14

    :catchall_1
    move-exception v0

    move-object/from16 v4, p0

    goto :goto_12

    .line 176
    :cond_1e
    :goto_e
    :try_start_8
    const-string v0, "  \uff08\u7f3a\u5c11 .text/.rodata \u8282\uff0c\u65e0\u6cd5\u505a\u6307\u4ee4\u7ea7\u626b\u63cf\uff09\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcn/mhook/analyze/NativeGuardScanner$Result;->report:Ljava/lang/String;

    goto :goto_11

    :cond_1f
    :goto_f
    move-object/from16 v4, v16

    .line 160
    const-string v0, "  \uff08\u8282\u8868\u7f3a\u5931/\u88ab\u88c1\u526a\uff0c\u4ec5\u505a\u5b57\u7b26\u4e32\u7279\u5f81\u5339\u914d\uff09\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    invoke-static {v10}, Lcn/mhook/analyze/NativeGuardScanner;->stringOnly(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcn/mhook/analyze/NativeGuardScanner$Result;->report:Ljava/lang/String;

    goto :goto_11

    :catchall_2
    move-exception v0

    move-object/from16 v4, v16

    goto :goto_12

    .line 132
    :cond_20
    :goto_10
    const-string v0, "  \uff08\u975e ELF\uff0c\u8df3\u8fc7\u68c0\u6d4b\u70b9\u626b\u63cf\uff09\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcn/mhook/analyze/NativeGuardScanner$Result;->report:Ljava/lang/String;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 281
    :goto_11
    :try_start_9
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    return-object v1

    :catchall_3
    move-exception v0

    :goto_12
    move-object v3, v0

    .line 128
    :try_start_a
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_13

    :catchall_4
    move-exception v0

    :try_start_b
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_13
    throw v3
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    :catchall_5
    move-exception v0

    .line 282
    const-string v3, "  \u26a0 \u68c0\u6d4b\u70b9\u626b\u63cf\u5f02\u5e38\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v15, 0xa

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 284
    :goto_14
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcn/mhook/analyze/NativeGuardScanner$Result;->report:Ljava/lang/String;

    return-object v1
.end method

.method private static shortIdentCandidates([BJ)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJ)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 467
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/16 p2, 0x11

    .line 468
    new-array p2, p2, [Ljava/lang/String;

    const-string v0, "null"

    const/4 v1, 0x0

    aput-object v0, p2, v1

    const-string/jumbo v0, "true"

    const/4 v2, 0x1

    aput-object v0, p2, v2

    const/4 v0, 0x2

    const-string v3, "false"

    aput-object v3, p2, v0

    const/4 v0, 0x3

    const-string/jumbo v3, "void"

    aput-object v3, p2, v0

    const/4 v0, 0x4

    const-string v3, "char"

    aput-object v3, p2, v0

    const-string v0, "int"

    const/4 v3, 0x5

    aput-object v0, p2, v3

    const/4 v0, 0x6

    const-string v4, "long"

    aput-object v4, p2, v0

    const/4 v0, 0x7

    const-string v4, "float"

    aput-object v4, p2, v0

    const/16 v0, 0x8

    const-string v4, "const"

    aput-object v4, p2, v0

    const/16 v0, 0x9

    const-string/jumbo v4, "std"

    aput-object v4, p2, v0

    const/16 v0, 0xa

    const-string v4, "end"

    aput-object v4, p2, v0

    const/16 v0, 0xb

    const-string/jumbo v4, "size"

    aput-object v4, p2, v0

    const-string v0, "data"

    const/16 v4, 0xc

    aput-object v0, p2, v4

    const/16 v0, 0xd

    const-string/jumbo v5, "text"

    aput-object v5, p2, v0

    const/16 v0, 0xe

    const-string v5, "node"

    aput-object v5, p2, v0

    const/16 v0, 0xf

    const-string v5, "main"

    aput-object v5, p2, v0

    const/16 v0, 0x10

    const-string v5, "init"

    aput-object v5, p2, v0

    .line 470
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    move v5, v1

    .line 472
    :goto_0
    array-length v6, p0

    if-ge v5, v6, :cond_6

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v6

    const/16 v7, 0x18

    if-ge v6, v7, :cond_6

    .line 473
    aget-byte v6, p0, v5

    const/16 v7, 0x21

    if-lt v6, v7, :cond_5

    const/16 v8, 0x7e

    if-le v6, v8, :cond_0

    goto :goto_4

    :cond_0
    move v6, v5

    .line 475
    :goto_1
    array-length v9, p0

    if-ge v6, v9, :cond_1

    aget-byte v9, p0, v6

    if-lt v9, v7, :cond_1

    if-gt v9, v8, :cond_1

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    sub-int v7, v6, v5

    if-lt v7, v3, :cond_4

    if-gt v7, v4, :cond_4

    .line 478
    new-instance v8, Ljava/lang/String;

    sget-object v9, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v8, p0, v5, v7, v9}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 479
    const-string v5, "[A-Za-z][A-Za-z0-9]{4,11}"

    invoke-virtual {v8, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    .line 480
    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    const-string v7, "[a-z]+[A-Z].*"

    invoke-virtual {v8, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_2

    :cond_2
    move v7, v1

    goto :goto_3

    :cond_3
    :goto_2
    move v7, v2

    :goto_3
    if-eqz v5, :cond_4

    if-eqz v7, :cond_4

    .line 481
    const-string v5, "."

    invoke-virtual {v8, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4

    invoke-static {v8, p2}, Lcn/mhook/analyze/NativeGuardScanner;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_4

    invoke-interface {v0, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 483
    invoke-interface {v0, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 484
    invoke-interface {p1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v5, v6, 0x1

    goto :goto_0

    :cond_5
    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_6
    return-object p1
.end method

.method private static stringOnly(Ljava/io/File;)Ljava/lang/String;
    .locals 12

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0xa

    .line 292
    :try_start_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "r"

    invoke-direct {v2, p0, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 293
    :try_start_1
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0x800000

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int p0, v3

    const-wide/16 v3, 0x0

    invoke-static {v2, v3, v4, p0}, Lcn/mhook/analyze/NativeGuardScanner;->readAt(Ljava/io/RandomAccessFile;JI)[B

    move-result-object p0

    .line 294
    const-string v3, "  \u5b57\u7b26\u4e32\u7279\u5f81\u5339\u914d\uff08\u524d 8MB\uff09\uff1a\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 296
    sget-object v3, Lcn/mhook/analyze/NativeGuardScanner;->PATTERNS:[[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    move v7, v6

    :goto_0
    if-ge v6, v4, :cond_1

    aget-object v8, v3, v6

    .line 297
    aget-object v9, v8, v5

    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v9, v10}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v9

    invoke-static {p0, v9}, Lcn/mhook/analyze/NativeGuardScanner;->indexOf([B[B)I

    move-result v9

    if-ltz v9, :cond_0

    .line 299
    const-string v10, "      ["

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/4 v11, 0x1

    aget-object v11, v8, v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "] \""

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    aget-object v11, v8, v5

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "\" @0x"

    .line 300
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-static {v9}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "  \u2192 "

    .line 301
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const/4 v10, 0x2

    aget-object v8, v8, v10

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    if-nez v7, :cond_2

    .line 305
    const-string p0, "      \uff08\u65e0\u547d\u4e2d\uff09\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 306
    :cond_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 307
    :try_start_2
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_0
    move-exception p0

    .line 292
    :try_start_3
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    :try_start_4
    invoke-virtual {p0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    .line 308
    const-string v2, "  \u26a0 \u626b\u63cf\u5f02\u5e38\uff1a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 310
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static stringsNear(Ljava/io/RandomAccessFile;Lcn/mhook/analyze/NativeGuardScanner$Sec;Lcn/mhook/analyze/NativeGuardScanner$Sec;JZ)Ljava/util/List;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/RandomAccessFile;",
            "Lcn/mhook/analyze/NativeGuardScanner$Sec;",
            "Lcn/mhook/analyze/NativeGuardScanner$Sec;",
            "JZ)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 380
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 382
    :try_start_0
    iget-wide v4, v1, Lcn/mhook/analyze/NativeGuardScanner$Sec;->addr:J

    const-wide/16 v6, 0x60

    sub-long v6, p3, v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    .line 383
    iget-wide v6, v1, Lcn/mhook/analyze/NativeGuardScanner$Sec;->addr:J

    sub-long v6, v4, v6

    long-to-int v6, v6

    .line 384
    iget-wide v7, v1, Lcn/mhook/analyze/NativeGuardScanner$Sec;->off:J

    int-to-long v9, v6

    add-long/2addr v7, v9

    sub-long v9, p3, v4

    long-to-int v1, v9

    invoke-static {v0, v7, v8, v1}, Lcn/mhook/analyze/NativeGuardScanner;->readAt(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v1

    .line 385
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v8, 0x0

    :goto_0
    add-int/lit8 v9, v8, 0x4

    .line 386
    array-length v10, v1

    if-gt v9, v10, :cond_9

    const/4 v10, 0x1

    const/4 v11, 0x4

    .line 387
    invoke-static {v1, v8, v11, v10}, Lcn/mhook/analyze/NativeGuardScanner;->rd([BIIZ)J

    move-result-wide v11

    int-to-long v13, v8

    add-long/2addr v13, v4

    const-wide v15, 0x9f000000L

    and-long/2addr v15, v11

    const-wide v17, 0x90000000L

    cmp-long v8, v15, v17

    const/16 v15, 0xc

    const-wide/16 v16, 0x1f

    const/16 v18, 0x5

    if-nez v8, :cond_1

    and-long v7, v11, v16

    long-to-int v7, v7

    const/16 v8, 0x1d

    ushr-long v16, v11, v8

    const-wide/16 v19, 0x3

    and-long v16, v16, v19

    ushr-long v10, v11, v18

    const-wide/32 v18, 0x7ffff

    and-long v10, v10, v18

    const/4 v8, 0x2

    shl-long/2addr v10, v8

    or-long v10, v10, v16

    const-wide/32 v16, 0x100000

    and-long v16, v10, v16

    const-wide/16 v18, 0x0

    cmp-long v8, v16, v18

    if-eqz v8, :cond_0

    const-wide/32 v16, 0x200000

    sub-long v10, v10, v16

    :cond_0
    const-wide/16 v16, -0x1000

    and-long v12, v13, v16

    shl-long/2addr v10, v15

    add-long/2addr v12, v10

    .line 397
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v6, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    ushr-long v7, v11, v18

    and-long v7, v7, v16

    long-to-int v7, v7

    .line 401
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    if-nez v7, :cond_3

    :cond_2
    :goto_1
    const/4 v8, 0x0

    goto/16 :goto_3

    :cond_3
    const-wide v13, 0xff800000L

    and-long/2addr v13, v11

    const-wide v16, 0x91000000L

    cmp-long v8, v13, v16

    const-wide v16, 0x91400000L

    const-wide/16 v18, 0xfff

    const/16 v20, 0xa

    if-eqz v8, :cond_6

    cmp-long v8, v13, v16

    if-nez v8, :cond_4

    goto :goto_2

    :cond_4
    const-wide v13, 0xffc00000L

    and-long/2addr v13, v11

    const-wide v15, 0xf9400000L

    cmp-long v8, v13, v15

    if-nez v8, :cond_2

    ushr-long v11, v11, v20

    and-long v11, v11, v18

    .line 415
    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    const-wide/16 v13, 0x8

    mul-long/2addr v11, v13

    add-long/2addr v7, v11

    .line 416
    iget-wide v11, v2, Lcn/mhook/analyze/NativeGuardScanner$Sec;->addr:J

    cmp-long v11, v7, v11

    if-ltz v11, :cond_2

    iget-wide v11, v2, Lcn/mhook/analyze/NativeGuardScanner$Sec;->addr:J

    iget-wide v13, v2, Lcn/mhook/analyze/NativeGuardScanner$Sec;->size:J

    add-long/2addr v11, v13

    cmp-long v11, v7, v11

    if-gez v11, :cond_2

    .line 417
    iget-wide v11, v2, Lcn/mhook/analyze/NativeGuardScanner$Sec;->off:J

    iget-wide v13, v2, Lcn/mhook/analyze/NativeGuardScanner$Sec;->addr:J

    sub-long/2addr v7, v13

    add-long/2addr v11, v7

    const/16 v7, 0x8

    invoke-static {v0, v11, v12, v7}, Lcn/mhook/analyze/NativeGuardScanner;->readAt(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v8

    const/4 v11, 0x0

    .line 418
    invoke-static {v8, v11, v7, v10}, Lcn/mhook/analyze/NativeGuardScanner;->rd([BIIZ)J

    move-result-wide v7

    .line 419
    invoke-static {v0, v7, v8, v2}, Lcn/mhook/analyze/NativeGuardScanner;->readStringAt(Ljava/io/RandomAccessFile;JLcn/mhook/analyze/NativeGuardScanner$Sec;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_5

    .line 420
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    move v8, v11

    goto :goto_3

    :cond_6
    :goto_2
    const/4 v8, 0x0

    ushr-long v10, v11, v20

    and-long v10, v10, v18

    cmp-long v12, v13, v16

    if-nez v12, :cond_7

    shl-long/2addr v10, v15

    .line 408
    :cond_7
    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    add-long/2addr v12, v10

    invoke-static {v0, v12, v13, v2}, Lcn/mhook/analyze/NativeGuardScanner;->readStringAt(Ljava/io/RandomAccessFile;JLcn/mhook/analyze/NativeGuardScanner$Sec;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_8

    .line 409
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_8
    :goto_3
    move v8, v9

    goto/16 :goto_0

    :catchall_0
    :cond_9
    return-object v3
.end method
