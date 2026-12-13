.class public Lcn/mhook/protect/ProtectConfig;
.super Ljava/lang/Object;
.source "ProtectConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/protect/ProtectConfig$Opt;,
        Lcn/mhook/protect/ProtectConfig$Choice;,
        Lcn/mhook/protect/ProtectConfig$Text;
    }
.end annotation


# static fields
.field public static final CHOICES:[Lcn/mhook/protect/ProtectConfig$Choice;

.field public static final OPTS:[Lcn/mhook/protect/ProtectConfig$Opt;

.field public static final TEXTS:[Lcn/mhook/protect/ProtectConfig$Text;

.field public static final TIER_ADV:I = 0x1

.field public static final TIER_BASIC:I = 0x0

.field public static final TIER_STRONG:I = 0x2


# instance fields
.field public final choices:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final opts:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final sign:Lcn/mhook/protect/SignConfig;

.field public final texts:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public tier:I


# direct methods
.method static constructor <clinit>()V
    .locals 18

    const/16 v0, 0x23

    .line 45
    new-array v0, v0, [Lcn/mhook/protect/ProtectConfig$Opt;

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string/jumbo v2, "str"

    const-string/jumbo v3, "\u5b57\u7b26\u4e32\u6df7\u6dc6"

    const-string/jumbo v4, "\u4ee3\u7801\u6df7\u6dc6"

    const/4 v5, 0x0

    invoke-direct {v1, v4, v2, v3, v5}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    aput-object v1, v0, v5

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v2, "cfg"

    const-string/jumbo v3, "\u63a7\u5236\u6d41\u6df7\u6dc6"

    invoke-direct {v1, v4, v2, v3, v5}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v3, "rename"

    const-string/jumbo v6, "\u7c7b\u540d / \u65b9\u6cd5\u540d\u6df7\u6dc6"

    invoke-direct {v1, v4, v3, v6, v2}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v3, 0x2

    aput-object v1, v0, v3

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v6, "res"

    const-string/jumbo v7, "\u8d44\u6e90\u6df7\u6dc6"

    invoke-direct {v1, v4, v6, v7, v5}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v6, 0x3

    aput-object v1, v0, v6

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v7, "arith"

    const-string/jumbo v8, "\u7b97\u672f / \u8868\u8fbe\u5f0f\u6df7\u6dc6"

    invoke-direct {v1, v4, v7, v8, v3}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v7, 0x4

    aput-object v1, v0, v7

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string/jumbo v8, "stripdbg"

    const-string/jumbo v9, "\u79fb\u9664\u65e5\u5fd7 / \u8c03\u8bd5\u4ee3\u7801"

    invoke-direct {v1, v4, v8, v9, v2}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v4, 0x5

    aput-object v1, v0, v4

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v8, "dpt"

    const-string v9, "DPT \u65b9\u6cd5\u62bd\u53d6"

    const-string/jumbo v10, "\u62bd\u53d6 / \u52a0\u5bc6"

    invoke-direct {v1, v10, v8, v9, v2}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v8, 0x6

    aput-object v1, v0, v8

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v9, "aes"

    const-string v11, "AES DEX \u52a0\u5bc6"

    invoke-direct {v1, v10, v9, v11, v2}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v9, 0x7

    aput-object v1, v0, v9

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string/jumbo v10, "vmp"

    const-string v11, "VMP \u865a\u62df\u5316"

    const-string/jumbo v12, "\u865a\u62df\u5316\uff08VMP\uff09"

    invoke-direct {v1, v12, v10, v11, v3}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v10, 0x8

    aput-object v1, v0, v10

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string/jumbo v11, "so_enc"

    const-string v12, "SO \u4ee3\u7801 / \u6570\u636e\u6bb5\u52a0\u5bc6"

    const-string v13, "SO \u52a0\u56fa"

    invoke-direct {v1, v13, v11, v12, v2}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v11, 0x9

    aput-object v1, v0, v11

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string/jumbo v12, "so_obf"

    const-string v14, "SO \u7b26\u53f7 / \u4ee3\u7801\u6df7\u6dc6"

    invoke-direct {v1, v13, v12, v14, v2}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0xa

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string/jumbo v12, "so_sig"

    const-string v14, "SO \u9632\u7be1\u6539 / \u9632\u76d7\u7528"

    invoke-direct {v1, v13, v12, v14, v2}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0xb

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "antidbg"

    const-string/jumbo v13, "\u53cd\u8c03\u8bd5\uff08GDB/IDA/lldb\uff09"

    const-string/jumbo v14, "\u8fd0\u884c\u65f6\u9632\u62a4"

    invoke-direct {v1, v14, v12, v13, v2}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0xc

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "rasp"

    const-string v13, "RASP \u73af\u5883\u68c0\u6d4b"

    invoke-direct {v1, v14, v12, v13, v2}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0xd

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "root"

    const-string v13, "Root / Magisk \u68c0\u6d4b"

    invoke-direct {v1, v14, v12, v13, v2}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0xe

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "emu"

    const-string/jumbo v13, "\u6a21\u62df\u5668\u68c0\u6d4b"

    invoke-direct {v1, v14, v12, v13, v2}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0xf

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "frida"

    const-string v13, "Frida / Hook \u6846\u67b6\u68c0\u6d4b"

    invoke-direct {v1, v14, v12, v13, v2}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x10

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "antihook"

    const-string/jumbo v13, "\u53cd\u6ce8\u5165 / \u53cd Hook"

    invoke-direct {v1, v14, v12, v13, v3}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x11

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "multiopen"

    const-string/jumbo v13, "\u591a\u5f00 / \u53cc\u5f00\u68c0\u6d4b"

    invoke-direct {v1, v14, v12, v13, v3}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x12

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "accel"

    const-string/jumbo v13, "\u52a0\u901f\u5668 / \u53d8\u901f\u68c0\u6d4b"

    invoke-direct {v1, v14, v12, v13, v3}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x13

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "a11y"

    const-string/jumbo v13, "\u53cd\u65e0\u969c\u788d / UI \u6ce8\u5165"

    invoke-direct {v1, v14, v12, v13, v3}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x14

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "mem"

    const-string/jumbo v13, "\u5185\u5b58\u81ea\u6821\u9a8c\uff08.text CRC\uff09"

    invoke-direct {v1, v14, v12, v13, v3}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x15

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "fullmem"

    const-string/jumbo v13, "\u9632\u5185\u5b58 dump / \u7be1\u6539"

    invoke-direct {v1, v14, v12, v13, v3}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x16

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string/jumbo v12, "sig"

    const-string/jumbo v13, "\u8fd0\u884c\u65f6\u7b7e\u540d\u6821\u9a8c"

    invoke-direct {v1, v14, v12, v13, v2}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x17

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "integrity"

    const-string/jumbo v13, "\u5b8c\u6574\u6027\u6821\u9a8c\uff08DEX / \u8d44\u6e90 CRC\uff09"

    invoke-direct {v1, v14, v12, v13, v3}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x18

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "secure"

    const-string/jumbo v13, "\u9632\u622a\u5c4f / \u9632\u5f55\u5c4f"

    invoke-direct {v1, v14, v12, v13, v3}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x19

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "data_enc"

    const-string/jumbo v13, "\u6570\u636e / \u914d\u7f6e\u6587\u4ef6\u52a0\u5bc6"

    const-string/jumbo v14, "\u6570\u636e / \u901a\u4fe1"

    invoke-direct {v1, v14, v12, v13, v3}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x1a

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "noleak"

    const-string/jumbo v13, "\u65e5\u5fd7\u9632\u6cc4\u6f0f"

    invoke-direct {v1, v14, v12, v13, v2}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x1b

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string/jumbo v12, "sslpin"

    const-string v13, "SSL Pinning"

    invoke-direct {v1, v14, v12, v13, v2}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x1c

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string/jumbo v12, "wbc"

    const-string/jumbo v13, "\u901a\u4fe1\u52a0\u56fa\uff08\u767d\u76d2\u5bc6\u94a5\uff09"

    invoke-direct {v1, v14, v12, v13, v3}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x1d

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "clip"

    const-string/jumbo v13, "\u526a\u8d34\u677f\u9650\u5236"

    invoke-direct {v1, v14, v12, v13, v3}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x1e

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "abi64"

    const-string/jumbo v13, "\u4ec5\u4fdd\u7559 arm64-v8a"

    const-string/jumbo v14, "\u6253\u5305 / \u8f93\u51fa"

    invoke-direct {v1, v14, v12, v13, v5}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x1f

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "dedup"

    const-string/jumbo v13, "\u8d44\u6e90\u53bb\u91cd / \u538b\u7f29"

    invoke-direct {v1, v14, v12, v13, v5}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x20

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string v12, "crashlog"

    const-string/jumbo v13, "\u5d29\u6e83\u65e5\u5fd7\u670d\u52a1"

    invoke-direct {v1, v14, v12, v13, v2}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x21

    aput-object v1, v0, v12

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Opt;

    const-string/jumbo v12, "slimupdate"

    const-string/jumbo v13, "\u7701\u6d41\u91cf\u5347\u7ea7"

    invoke-direct {v1, v14, v12, v13, v2}, Lcn/mhook/protect/ProtectConfig$Opt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/16 v12, 0x22

    aput-object v1, v0, v12

    sput-object v0, Lcn/mhook/protect/ProtectConfig;->OPTS:[Lcn/mhook/protect/ProtectConfig$Opt;

    .line 103
    new-array v0, v10, [Lcn/mhook/protect/ProtectConfig$Choice;

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Choice;

    new-array v12, v6, [Ljava/lang/String;

    const-string/jumbo v13, "\u8f7b"

    aput-object v13, v12, v5

    const-string/jumbo v13, "\u4e2d"

    aput-object v13, v12, v2

    const-string/jumbo v14, "\u91cd"

    aput-object v14, v12, v3

    const-string v14, "obfLevel"

    const-string/jumbo v15, "\u6df7\u6dc6\u5f3a\u5ea6"

    invoke-direct {v1, v14, v15, v12, v13}, Lcn/mhook/protect/ProtectConfig$Choice;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Choice;

    new-array v12, v6, [Ljava/lang/String;

    const-string v13, "AES-128"

    aput-object v13, v12, v5

    const-string v13, "AES-256"

    aput-object v13, v12, v2

    const-string v14, "RC4"

    aput-object v14, v12, v3

    const-string v14, "algo"

    const-string/jumbo v15, "\u52a0\u5bc6\u7b97\u6cd5"

    invoke-direct {v1, v14, v15, v12, v13}, Lcn/mhook/protect/ProtectConfig$Choice;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Choice;

    new-array v12, v3, [Ljava/lang/String;

    const-string/jumbo v13, "\u6838\u5fc3\u5305"

    aput-object v13, v12, v5

    const-string/jumbo v14, "\u5168\u90e8"

    aput-object v14, v12, v2

    const-string v15, "scope"

    move/from16 v16, v2

    const-string/jumbo v2, "\u62bd\u53d6\u8303\u56f4"

    invoke-direct {v1, v15, v2, v12, v13}, Lcn/mhook/protect/ProtectConfig$Choice;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Choice;

    new-array v2, v3, [Ljava/lang/String;

    const-string/jumbo v12, "\u968f\u673a"

    aput-object v12, v2, v5

    const-string/jumbo v13, "\u81ea\u5b9a\u4e49"

    aput-object v13, v2, v16

    const-string v13, "keySrc"

    const-string/jumbo v15, "\u5bc6\u94a5\u6765\u6e90"

    invoke-direct {v1, v13, v15, v2, v12}, Lcn/mhook/protect/ProtectConfig$Choice;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Choice;

    new-array v2, v6, [Ljava/lang/String;

    const-string/jumbo v12, "\u6807\u51c6"

    aput-object v12, v2, v5

    const-string/jumbo v13, "\u52a0\u5f3a"

    aput-object v13, v2, v16

    const-string/jumbo v13, "\u6700\u5f3a"

    aput-object v13, v2, v3

    const-string/jumbo v13, "vmpLevel"

    const-string v15, "VMP \u590d\u6742\u5ea6"

    invoke-direct {v1, v13, v15, v2, v12}, Lcn/mhook/protect/ProtectConfig$Choice;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Choice;

    new-array v2, v6, [Ljava/lang/String;

    const-string/jumbo v13, "\u9000\u51fa"

    aput-object v13, v2, v5

    const-string/jumbo v13, "\u9759\u9ed8"

    aput-object v13, v2, v16

    const-string/jumbo v13, "\u4e0a\u62a5"

    aput-object v13, v2, v3

    const-string/jumbo v13, "\u9000\u51fa"

    const-string v15, "onHit"

    move/from16 v17, v4

    const-string/jumbo v4, "\u547d\u4e2d\u52a8\u4f5c"

    invoke-direct {v1, v15, v4, v2, v13}, Lcn/mhook/protect/ProtectConfig$Choice;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v17

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Choice;

    new-array v2, v6, [Ljava/lang/String;

    const-string/jumbo v4, "\u5feb\u901f"

    aput-object v4, v2, v5

    aput-object v12, v2, v16

    const-string/jumbo v4, "\u6700\u9ad8"

    aput-object v4, v2, v3

    const-string/jumbo v4, "zip"

    const-string/jumbo v13, "\u538b\u7f29\u7b49\u7ea7"

    invoke-direct {v1, v4, v13, v2, v12}, Lcn/mhook/protect/ProtectConfig$Choice;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v8

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Choice;

    new-array v2, v3, [Ljava/lang/String;

    aput-object v14, v2, v5

    const-string/jumbo v4, "\u81ea\u5b9a\u4e49"

    aput-object v4, v2, v16

    const-string v4, "obfScope"

    const-string/jumbo v12, "\u6df7\u6dc6\u8303\u56f4"

    invoke-direct {v1, v4, v12, v2, v14}, Lcn/mhook/protect/ProtectConfig$Choice;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v9

    sput-object v0, Lcn/mhook/protect/ProtectConfig;->CHOICES:[Lcn/mhook/protect/ProtectConfig$Choice;

    .line 124
    new-array v0, v11, [Lcn/mhook/protect/ProtectConfig$Text;

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Text;

    const-string/jumbo v2, "\u6df7\u6dc6\u79cd\u5b50"

    const-string/jumbo v4, "\u7559\u7a7a=\u968f\u673a"

    const-string v11, "seed"

    invoke-direct {v1, v11, v2, v4}, Lcn/mhook/protect/ProtectConfig$Text;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Text;

    const-string/jumbo v2, "\u4fdd\u7559\u89c4\u5219"

    const-string v4, "keep \u7c7b/\u65b9\u6cd5\uff08\u53cd\u5c04\u7528\uff09"

    const-string v5, "keep"

    invoke-direct {v1, v5, v2, v4}, Lcn/mhook/protect/ProtectConfig$Text;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v16

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Text;

    const-string/jumbo v2, "\u6392\u9664\u7c7b"

    const-string v4, "com.a.**,com.b.Keep"

    const-string v5, "exclude"

    invoke-direct {v1, v5, v2, v4}, Lcn/mhook/protect/ProtectConfig$Text;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Text;

    const-string/jumbo v2, "\u6df7\u6dc6\u7c7b"

    const-string v3, "com.a.**,com.b.*\uff08\u4ec5\u300c\u81ea\u5b9a\u4e49\u300d\u8303\u56f4\u751f\u6548\uff09"

    const-string v4, "obfInclude"

    invoke-direct {v1, v4, v2, v3}, Lcn/mhook/protect/ProtectConfig$Text;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Text;

    const-string/jumbo v2, "\u865a\u62df\u5316\u76ee\u6807"

    const-string v3, "com.a.Login;onCreate,com.a.Core.*"

    const-string/jumbo v4, "vmpTarget"

    invoke-direct {v1, v4, v2, v3}, Lcn/mhook/protect/ProtectConfig$Text;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Text;

    const-string/jumbo v2, "\u6c34\u5370\u6807\u8bc6"

    const-string/jumbo v3, "\u7559\u7a7a=\u4e0d\u52a0\uff08\u8ffd\u8e2a\u6cc4\u9732\u526f\u672c\uff09"

    const-string/jumbo v4, "wm"

    invoke-direct {v1, v4, v2, v3}, Lcn/mhook/protect/ProtectConfig$Text;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v17

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Text;

    const-string/jumbo v2, "\u6e20\u9053\u53f7"

    const-string v3, "185285"

    const-string v4, "channel"

    invoke-direct {v1, v4, v2, v3}, Lcn/mhook/protect/ProtectConfig$Text;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v8

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Text;

    const-string/jumbo v2, "\u591a\u6e20\u9053"

    const-string/jumbo v3, "\u6e20\u9053:\u7f16\u53f7,\u6e20\u90532:\u7f16\u53f72"

    const-string v4, "mulch"

    invoke-direct {v1, v4, v2, v3}, Lcn/mhook/protect/ProtectConfig$Text;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v9

    new-instance v1, Lcn/mhook/protect/ProtectConfig$Text;

    const-string/jumbo v2, "\u8f93\u51fa\u76ee\u5f55"

    const-string v3, "Download/mhook_dump/"

    const-string v4, "outDir"

    invoke-direct {v1, v4, v2, v3}, Lcn/mhook/protect/ProtectConfig$Text;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, v10

    sput-object v0, Lcn/mhook/protect/ProtectConfig;->TEXTS:[Lcn/mhook/protect/ProtectConfig$Text;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 16
    iput v0, p0, Lcn/mhook/protect/ProtectConfig;->tier:I

    .line 19
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcn/mhook/protect/ProtectConfig;->opts:Ljava/util/LinkedHashMap;

    .line 21
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcn/mhook/protect/ProtectConfig;->choices:Ljava/util/LinkedHashMap;

    .line 23
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcn/mhook/protect/ProtectConfig;->texts:Ljava/util/LinkedHashMap;

    .line 25
    new-instance v0, Lcn/mhook/protect/SignConfig;

    invoke-direct {v0}, Lcn/mhook/protect/SignConfig;-><init>()V

    iput-object v0, p0, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    return-void
.end method

.method private static advOn()[Ljava/lang/String;
    .locals 3

    const/16 v0, 0x11

    .line 138
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "rename"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string/jumbo v2, "stripdbg"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "dpt"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "aes"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string/jumbo v2, "so_enc"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string/jumbo v2, "so_obf"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string/jumbo v2, "so_sig"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "antidbg"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "rasp"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "root"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "emu"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "frida"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string/jumbo v2, "sig"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "noleak"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string/jumbo v2, "sslpin"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "crashlog"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string/jumbo v2, "slimupdate"

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static createDefault()Lcn/mhook/protect/ProtectConfig;
    .locals 1

    const/4 v0, 0x0

    .line 175
    invoke-static {v0}, Lcn/mhook/protect/ProtectConfig;->createDefault(I)Lcn/mhook/protect/ProtectConfig;

    move-result-object v0

    return-object v0
.end method

.method public static createDefault(I)Lcn/mhook/protect/ProtectConfig;
    .locals 8

    .line 179
    new-instance v0, Lcn/mhook/protect/ProtectConfig;

    invoke-direct {v0}, Lcn/mhook/protect/ProtectConfig;-><init>()V

    .line 180
    sget-object v1, Lcn/mhook/protect/ProtectConfig;->OPTS:[Lcn/mhook/protect/ProtectConfig$Opt;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    aget-object v5, v1, v4

    iget-object v6, v0, Lcn/mhook/protect/ProtectConfig;->opts:Ljava/util/LinkedHashMap;

    iget-object v5, v5, Lcn/mhook/protect/ProtectConfig$Opt;->key:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-virtual {v6, v5, v7}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 181
    :cond_0
    sget-object v1, Lcn/mhook/protect/ProtectConfig;->CHOICES:[Lcn/mhook/protect/ProtectConfig$Choice;

    array-length v2, v1

    move v4, v3

    :goto_1
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    iget-object v6, v0, Lcn/mhook/protect/ProtectConfig;->choices:Ljava/util/LinkedHashMap;

    iget-object v7, v5, Lcn/mhook/protect/ProtectConfig$Choice;->key:Ljava/lang/String;

    iget-object v5, v5, Lcn/mhook/protect/ProtectConfig$Choice;->def:Ljava/lang/String;

    invoke-virtual {v6, v7, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 182
    :cond_1
    sget-object v1, Lcn/mhook/protect/ProtectConfig;->TEXTS:[Lcn/mhook/protect/ProtectConfig$Text;

    array-length v2, v1

    :goto_2
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    iget-object v5, v0, Lcn/mhook/protect/ProtectConfig;->texts:Ljava/util/LinkedHashMap;

    iget-object v4, v4, Lcn/mhook/protect/ProtectConfig$Text;->key:Ljava/lang/String;

    const-string v6, ""

    invoke-virtual {v5, v4, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 183
    :cond_2
    invoke-virtual {v0, p0}, Lcn/mhook/protect/ProtectConfig;->applyPreset(I)V

    return-object v0
.end method

.method private set(Ljava/lang/String;Z)V
    .locals 1

    .line 171
    iget-object v0, p0, Lcn/mhook/protect/ProtectConfig;->opts:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcn/mhook/protect/ProtectConfig;->opts:Ljava/util/LinkedHashMap;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private static strongOn()[Ljava/lang/String;
    .locals 3

    const/16 v0, 0x21

    .line 143
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string/jumbo v2, "str"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "cfg"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "rename"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "res"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "arith"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string/jumbo v2, "stripdbg"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "dpt"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "aes"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string/jumbo v2, "vmp"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string/jumbo v2, "so_enc"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string/jumbo v2, "so_obf"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string/jumbo v2, "so_sig"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "antidbg"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "rasp"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "root"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "emu"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "frida"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "antihook"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "multiopen"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "accel"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "a11y"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "mem"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "fullmem"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string/jumbo v2, "sig"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "integrity"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "secure"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "data_enc"

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const-string v2, "noleak"

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    const-string/jumbo v2, "sslpin"

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    const-string/jumbo v2, "wbc"

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    const-string v2, "clip"

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    const-string v2, "crashlog"

    aput-object v2, v0, v1

    const/16 v1, 0x20

    const-string/jumbo v2, "slimupdate"

    aput-object v2, v0, v1

    return-object v0
.end method


# virtual methods
.method public applyPreset(I)V
    .locals 6

    .line 150
    iput p1, p0, Lcn/mhook/protect/ProtectConfig;->tier:I

    .line 151
    iget-object v0, p0, Lcn/mhook/protect/ProtectConfig;->opts:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 152
    :cond_0
    const-string v0, "res"

    const-string v1, "cfg"

    const-string/jumbo v3, "str"

    const-string v4, "dedup"

    const/4 v5, 0x1

    if-nez p1, :cond_1

    .line 153
    invoke-direct {p0, v3, v5}, Lcn/mhook/protect/ProtectConfig;->set(Ljava/lang/String;Z)V

    .line 154
    invoke-direct {p0, v1, v5}, Lcn/mhook/protect/ProtectConfig;->set(Ljava/lang/String;Z)V

    .line 155
    invoke-direct {p0, v0, v5}, Lcn/mhook/protect/ProtectConfig;->set(Ljava/lang/String;Z)V

    .line 156
    invoke-direct {p0, v4, v5}, Lcn/mhook/protect/ProtectConfig;->set(Ljava/lang/String;Z)V

    goto :goto_3

    :cond_1
    if-ne p1, v5, :cond_3

    .line 158
    invoke-direct {p0, v3, v5}, Lcn/mhook/protect/ProtectConfig;->set(Ljava/lang/String;Z)V

    .line 159
    invoke-direct {p0, v1, v5}, Lcn/mhook/protect/ProtectConfig;->set(Ljava/lang/String;Z)V

    .line 160
    invoke-direct {p0, v0, v5}, Lcn/mhook/protect/ProtectConfig;->set(Ljava/lang/String;Z)V

    .line 161
    invoke-static {}, Lcn/mhook/protect/ProtectConfig;->advOn()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    :goto_1
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    invoke-direct {p0, v3, v5}, Lcn/mhook/protect/ProtectConfig;->set(Ljava/lang/String;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 162
    :cond_2
    invoke-direct {p0, v4, v5}, Lcn/mhook/protect/ProtectConfig;->set(Ljava/lang/String;Z)V

    goto :goto_3

    .line 164
    :cond_3
    invoke-static {}, Lcn/mhook/protect/ProtectConfig;->strongOn()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    :goto_2
    if-ge v2, v1, :cond_4

    aget-object v3, v0, v2

    invoke-direct {p0, v3, v5}, Lcn/mhook/protect/ProtectConfig;->set(Ljava/lang/String;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 165
    :cond_4
    invoke-direct {p0, v4, v5}, Lcn/mhook/protect/ProtectConfig;->set(Ljava/lang/String;Z)V

    .line 167
    :goto_3
    iget-object v0, p0, Lcn/mhook/protect/ProtectConfig;->choices:Ljava/util/LinkedHashMap;

    const/4 v1, 0x2

    if-ne p1, v1, :cond_5

    const-string/jumbo p1, "\u91cd"

    goto :goto_4

    :cond_5
    const-string/jumbo p1, "\u4e2d"

    :goto_4
    const-string v1, "obfLevel"

    invoke-virtual {v0, v1, p1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public enabledKeys()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 189
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 190
    iget-object v1, p0, Lcn/mhook/protect/ProtectConfig;->opts:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public on(Ljava/lang/String;)Z
    .locals 1

    .line 28
    iget-object v0, p0, Lcn/mhook/protect/ProtectConfig;->opts:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    if-eqz p1, :cond_0

    .line 29
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
