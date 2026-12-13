.class public Lcn/mhook/mhook/xposed/dump/PackerDetector;
.super Ljava/lang/Object;
.source "PackerDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;,
        Lcn/mhook/mhook/xposed/dump/PackerDetector$Result;
    }
.end annotation


# static fields
.field private static final JCLASS:[[Ljava/lang/Object;

.field private static final SIGS:[Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;


# direct methods
.method static constructor <clinit>()V
    .locals 37

    const/16 v0, 0x40

    .line 87
    new-array v0, v0, [Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-instance v1, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    const/4 v8, 0x1

    new-array v4, v8, [Ljava/lang/String;

    const-string v2, "com.netease.nis.wrapper"

    const/4 v9, 0x0

    aput-object v2, v4, v9

    new-array v5, v8, [Ljava/lang/String;

    const-string v2, "libnesec"

    aput-object v2, v5, v9

    new-array v6, v8, [Ljava/lang/String;

    const-string v2, "nedata.db"

    aput-object v2, v6, v9

    const/4 v7, 0x0

    const-string/jumbo v2, "\u7f51\u6613\u6613\u76fe\u9ad8\u7ea7(NIS)"

    const/4 v3, 0x2

    invoke-direct/range {v1 .. v7}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    aput-object v1, v0, v9

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v13, v8, [Ljava/lang/String;

    const-string v1, "com.netease.android.protect"

    aput-object v1, v13, v9

    new-array v14, v8, [Ljava/lang/String;

    const-string v1, "libunisec"

    aput-object v1, v14, v9

    new-array v15, v8, [Ljava/lang/String;

    const-string v1, "_ntcfg_.data"

    aput-object v1, v15, v9

    const/16 v16, 0x0

    const-string/jumbo v11, "\u7f51\u6613\u6613\u76fe\u666e\u901a\u7248"

    const/4 v12, 0x2

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    aput-object v10, v0, v8

    new-instance v1, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v5, v8, [Ljava/lang/String;

    const-string v2, "libxgVipSecurity"

    aput-object v2, v5, v9

    const/4 v6, 0x0

    const-string/jumbo v2, "\u817e\u8baf\u4e50\u56fa(VMP)"

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v7}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/4 v2, 0x2

    .line 218
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 87
    aput-object v1, v0, v2

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    const/4 v1, 0x7

    new-array v14, v1, [Ljava/lang/String;

    const-string v4, "libshell-super"

    aput-object v4, v14, v9

    const-string v5, "libshellx"

    aput-object v5, v14, v8

    const-string v6, "libshell.so"

    aput-object v6, v14, v2

    const-string v6, "libtup"

    const/4 v7, 0x3

    .line 222
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 87
    aput-object v6, v14, v7

    const-string v6, "libshel1x"

    const/4 v12, 0x4

    aput-object v6, v14, v12

    const-string v6, "liblegudb"

    const/4 v13, 0x5

    aput-object v6, v14, v13

    const/4 v6, 0x6

    const-string v17, "libshella"

    aput-object v17, v14, v6

    const/16 v15, 0xd

    move/from16 v18, v1

    move v1, v15

    new-array v15, v1, [Ljava/lang/String;

    const-string v16, "o0oooOO0ooOo.dat"

    aput-object v16, v15, v9

    const-string v16, "mix.dex"

    aput-object v16, v15, v8

    const-string v16, "mixz.dex"

    aput-object v16, v15, v2

    const-string/jumbo v16, "tencent_stub"

    aput-object v16, v15, v7

    const-string/jumbo v19, "tosversion"

    aput-object v19, v15, v12

    const-string v16, "000000011111.dex"

    aput-object v16, v15, v13

    const-string v16, "000000111111.dex"

    aput-object v16, v15, v6

    const-string v16, "o0ooo000oo0o.dat"

    aput-object v16, v15, v18

    const-string/jumbo v16, "t86"

    const/16 v20, 0x8

    aput-object v16, v15, v20

    const-string/jumbo v16, "tosprotection"

    const/16 v21, 0x9

    aput-object v16, v15, v21

    const/16 v1, 0xa

    const-string v22, "0OO00l111l1l"

    aput-object v22, v15, v1

    const-string v23, "0000000lllll.dex"

    const/16 v24, 0xb

    aput-object v23, v15, v24

    const-string v23, "00000olllll.dex"

    move/from16 v25, v6

    const/16 v6, 0xc

    aput-object v23, v15, v6

    move/from16 v23, v9

    new-array v9, v13, [Ljava/lang/String;

    const-string v26, "libshella-\\d+\\.\\d+\\.\\d+\\.\\d+\\.so"

    aput-object v26, v9, v23

    const-string v26, "libshell-super.\\d+\\.so"

    aput-object v26, v9, v8

    const-string v26, "libshellx-super.\\d+\\.so"

    aput-object v26, v9, v2

    const-string v26, "libshell-superv.*\\.\\d{4}\\.so"

    aput-object v26, v9, v7

    const-string v26, "libWSSec(V?)\\.so"

    aput-object v26, v9, v12

    move-object/from16 v26, v11

    const-string/jumbo v11, "\u817e\u8baf\u52a0\u56fa"

    move/from16 v27, v12

    const/4 v12, 0x2

    move/from16 v28, v13

    const/4 v13, 0x0

    move-object/from16 v16, v9

    move-object/from16 v29, v26

    move/from16 v9, v27

    const/16 v27, 0xd

    move/from16 v26, v1

    move/from16 v1, v28

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    aput-object v10, v0, v7

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v10, v2, [Ljava/lang/String;

    const-string v11, "StubWrapperProxyApplication"

    aput-object v11, v10, v23

    const-string v11, "com.tencent.StubShell.TxAppEntry"

    aput-object v11, v10, v8

    new-array v11, v9, [Ljava/lang/String;

    const-string v12, "libtosprotection"

    aput-object v12, v11, v23

    aput-object v4, v11, v8

    aput-object v17, v11, v2

    aput-object v5, v11, v7

    new-array v4, v7, [Ljava/lang/String;

    aput-object v19, v4, v23

    aput-object v22, v4, v8

    const-string v5, "0OO00oo11l1l"

    aput-object v5, v4, v2

    new-array v5, v8, [Ljava/lang/String;

    const-string v12, "libtosprotection\\.(armeabi|armeabi-v7a|x86|arm64-v8a|x86_64)\\.so"

    aput-object v12, v5, v23

    const-string/jumbo v31, "\u817e\u8baf\u5fa1\u5b89\u5168"

    const/16 v32, 0x2

    move-object/from16 v35, v4

    move-object/from16 v36, v5

    move-object/from16 v33, v10

    move-object/from16 v34, v11

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    aput-object v30, v0, v9

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v8, [Ljava/lang/String;

    const-string v4, "libtprt"

    aput-object v4, v14, v23

    const/4 v15, 0x0

    const/16 v16, 0x0

    const-string/jumbo v11, "\u817e\u8baf\u624b\u6e38\u52a0\u56fa"

    const/4 v12, 0x2

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    aput-object v10, v0, v1

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v8, [Ljava/lang/String;

    const-string v4, "com.security.shell"

    aput-object v4, v14, v23

    new-array v15, v9, [Ljava/lang/String;

    const-string v4, "libapk0000"

    aput-object v4, v15, v23

    const-string v4, "libstub000"

    aput-object v4, v15, v8

    const-string v4, "libx3g"

    aput-object v4, v15, v2

    const-string v4, "libsys_misc"

    aput-object v4, v15, v7

    new-array v4, v7, [Ljava/lang/String;

    const-string v5, "dsnapk0000.vd"

    aput-object v5, v4, v23

    const-string v5, "dsnstub000.vd"

    aput-object v5, v4, v8

    const-string v5, "csnb4adab14.data"

    aput-object v5, v4, v2

    const/16 v17, 0x0

    const-string/jumbo v12, "\u9876\u8c61\u52a0\u56fa"

    const/4 v13, 0x3

    move-object/from16 v16, v4

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    aput-object v11, v0, v25

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v4, v8, [Ljava/lang/String;

    const-string v5, "com.kiwivm.security"

    aput-object v5, v4, v23

    new-array v5, v6, [Ljava/lang/String;

    const-string v10, "libKwProtectSDK"

    aput-object v10, v5, v23

    const-string v10, "libkwsdataenc"

    aput-object v10, v5, v8

    const-string v10, "libkwscmm"

    aput-object v10, v5, v2

    const-string v10, "libkwsgmain"

    aput-object v10, v5, v7

    const-string v10, "libkwscr"

    aput-object v10, v5, v9

    const-string v10, "libkwslinker"

    aput-object v10, v5, v1

    const-string v10, "kdpdata"

    aput-object v10, v5, v25

    const-string v10, "libkdp"

    aput-object v10, v5, v18

    const-string v10, "libkadp"

    aput-object v10, v5, v20

    const-string v10, "libkiwi_dumper"

    aput-object v10, v5, v21

    const-string v10, "libkiwicrash"

    aput-object v10, v5, v26

    const-string v10, "libkwdataenc"

    aput-object v10, v5, v24

    new-array v10, v8, [Ljava/lang/String;

    const-string v11, "dex.dat"

    aput-object v11, v10, v23

    const/16 v36, 0x0

    const-string/jumbo v31, "\u51e0\u7ef4\u5b89\u5168"

    const/16 v32, 0x3

    move-object/from16 v33, v4

    move-object/from16 v34, v5

    move-object/from16 v35, v10

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    aput-object v30, v0, v18

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v2, [Ljava/lang/String;

    const-string v4, "libjgcxi"

    aput-object v4, v14, v23

    const-string v4, "libjiagu_vip"

    aput-object v4, v14, v8

    const/4 v15, 0x0

    const/16 v16, 0x0

    const-string v11, "360\u4f01\u4e1a\u52a0\u56fa"

    const/4 v12, 0x3

    const/4 v13, 0x0

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    aput-object v10, v0, v20

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v2, [Ljava/lang/String;

    const-string v4, "com.stub.StubApp"

    aput-object v4, v14, v23

    const-string v4, "com.qihoo.util"

    aput-object v4, v14, v8

    new-array v15, v9, [Ljava/lang/String;

    const-string v4, "libjiagu"

    aput-object v4, v15, v23

    const-string v4, "libjgdtc"

    aput-object v4, v15, v8

    const-string v5, "libprotectClass"

    aput-object v5, v15, v2

    const-string v5, "libSafeManageService"

    aput-object v5, v15, v7

    new-array v5, v8, [Ljava/lang/String;

    const-string v10, ".appkey"

    aput-object v10, v5, v23

    new-array v10, v2, [Ljava/lang/String;

    const-string v12, "libjiagu_.*\\.so"

    aput-object v12, v10, v23

    const-string v12, "libjgdtc_.*\\.so"

    aput-object v12, v10, v8

    const-string v12, "360\u52a0\u56fa"

    const/4 v13, 0x3

    move-object/from16 v16, v5

    move-object/from16 v17, v10

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    aput-object v11, v0, v21

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v5, v8, [Ljava/lang/String;

    const-string v10, "libbaiduprotect"

    aput-object v10, v5, v23

    new-array v11, v8, [Ljava/lang/String;

    const-string v12, "baiduprotect.m"

    aput-object v12, v11, v23

    const-string/jumbo v31, "\u767e\u5ea6\u52a0\u56fa\u4f01\u4e1a"

    const/16 v32, 0x2

    const/16 v33, 0x0

    move-object/from16 v34, v5

    move-object/from16 v35, v11

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    aput-object v30, v0, v26

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v15, v8, [Ljava/lang/String;

    aput-object v10, v15, v23

    new-array v5, v2, [Ljava/lang/String;

    const-string v12, "baiduprotect-sec.dex"

    aput-object v12, v5, v23

    const-string v12, "baiduprotect1.i.dex"

    aput-object v12, v5, v8

    const/16 v17, 0x0

    const-string/jumbo v12, "\u65b0\u767e\u5ea6\u52a0\u56fa"

    const/4 v13, 0x2

    const/4 v14, 0x0

    move-object/from16 v16, v5

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    aput-object v11, v0, v24

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v5, v7, [Ljava/lang/String;

    aput-object v10, v5, v23

    const-string v10, "libbaiduprotect_art"

    aput-object v10, v5, v8

    const-string v10, "libbaiduprotect_x86"

    aput-object v10, v5, v2

    new-array v10, v2, [Ljava/lang/String;

    const-string v11, "baiduprotect1.jar"

    aput-object v11, v10, v23

    const-string v11, "baiduprotect.jar"

    aput-object v11, v10, v8

    const-string/jumbo v31, "\u767e\u5ea6\u52a0\u56fa"

    move-object/from16 v34, v5

    move-object/from16 v35, v10

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    aput-object v30, v0, v6

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v8, [Ljava/lang/String;

    const-string v5, "libijmDataEncryption"

    aput-object v5, v14, v23

    new-array v15, v7, [Ljava/lang/String;

    const-string v11, "IJMDal.Data"

    aput-object v11, v15, v23

    const-string v11, "ijiami.dat"

    aput-object v11, v15, v8

    const-string v11, "ijiami.ajm"

    aput-object v11, v15, v2

    const/16 v16, 0x0

    const-string/jumbo v11, "\u7231\u52a0\u5bc6\u4f01\u4e1a\u7248"

    const/4 v12, 0x3

    const/4 v13, 0x0

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    aput-object v10, v0, v27

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v15, v8, [Ljava/lang/String;

    aput-object v5, v15, v23

    new-array v5, v8, [Ljava/lang/String;

    const-string v10, "IJMDal.Data"

    aput-object v10, v5, v23

    const-string/jumbo v12, "\u7231\u52a0\u5bc65\u4ee3\u58f3"

    const/4 v13, 0x3

    const/4 v14, 0x0

    move-object/from16 v16, v5

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0xe

    aput-object v11, v0, v5

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v5, v8, [Ljava/lang/String;

    const-string v10, "libexecv3"

    aput-object v10, v5, v23

    new-array v10, v8, [Ljava/lang/String;

    const-string v11, "ijiami3.ajm"

    aput-object v11, v10, v23

    const-string/jumbo v31, "\u7231\u52a0\u5bc63\u4ee3\u58f3"

    const/16 v32, 0x3

    move-object/from16 v34, v5

    move-object/from16 v35, v10

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0xf

    aput-object v30, v0, v5

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v13, v2, [Ljava/lang/String;

    const-string v5, "s.h.e.l.l.S"

    aput-object v5, v13, v23

    const-string v5, "s.h.e.l.l.A"

    aput-object v5, v13, v8

    new-array v14, v2, [Ljava/lang/String;

    const-string v5, "libexec"

    aput-object v5, v14, v23

    const-string v5, "libexecmain"

    aput-object v5, v14, v8

    new-array v15, v7, [Ljava/lang/String;

    const-string v5, "af.bin"

    aput-object v5, v15, v23

    const-string/jumbo v5, "signed.bin"

    aput-object v5, v15, v8

    const-string v5, "ijm_lib"

    aput-object v5, v15, v2

    const/16 v16, 0x0

    const-string/jumbo v11, "\u7231\u52a0\u5bc6"

    const/4 v12, 0x2

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0x10

    aput-object v10, v0, v5

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v8, [Ljava/lang/String;

    const-string v5, "com.secneo.apkwrapper"

    aput-object v5, v14, v23

    new-array v15, v2, [Ljava/lang/String;

    const-string v5, "libDexHelper"

    aput-object v5, v15, v23

    const-string v5, "libdexjni"

    aput-object v5, v15, v8

    new-array v5, v8, [Ljava/lang/String;

    const-string v10, "classes.jar"

    aput-object v10, v5, v23

    new-array v10, v2, [Ljava/lang/String;

    const-string v12, "libDexHelper-.+\\.so"

    aput-object v12, v10, v23

    const-string v12, "libDexHelper-x86\\.so"

    aput-object v12, v10, v8

    const-string/jumbo v12, "\u6886\u6886\u4f01\u4e1a"

    const/4 v13, 0x3

    move-object/from16 v16, v5

    move-object/from16 v17, v10

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0x11

    aput-object v11, v0, v5

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v5, v8, [Ljava/lang/String;

    const-string v10, "com.SecShell.SecShell"

    aput-object v10, v5, v23

    new-array v10, v9, [Ljava/lang/String;

    const-string v11, "libSecShell"

    aput-object v11, v10, v23

    const-string v11, "libSecShel1"

    aput-object v11, v10, v8

    const-string v11, "libsecexe"

    aput-object v11, v10, v2

    const-string v11, "libsecmain"

    aput-object v11, v10, v7

    new-array v11, v2, [Ljava/lang/String;

    const-string v12, "classes0.jar"

    aput-object v12, v11, v23

    const-string v12, "secData0.jar"

    aput-object v12, v11, v8

    new-array v12, v8, [Ljava/lang/String;

    const-string v13, "libSecShell_art\\.so"

    aput-object v13, v12, v23

    const-string/jumbo v31, "\u6886\u6886\u52a0\u56fa"

    const/16 v32, 0x2

    move-object/from16 v33, v5

    move-object/from16 v34, v10

    move-object/from16 v35, v11

    move-object/from16 v36, v12

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0x12

    aput-object v30, v0, v5

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v13, v8, [Ljava/lang/String;

    const-string v5, "com.ali.mobisecenhance"

    aput-object v5, v13, v23

    move/from16 v5, v26

    new-array v14, v5, [Ljava/lang/String;

    const-string v5, "libalisecuritysdk"

    aput-object v5, v14, v23

    const-string v5, "libalijtca"

    aput-object v5, v14, v8

    const-string v5, "libcn.vcinema"

    aput-object v5, v14, v2

    const-string v5, "libmobisec"

    aput-object v5, v14, v7

    const-string v5, "libsgmain"

    aput-object v5, v14, v9

    const-string v5, "libsgsecuritybody"

    aput-object v5, v14, v1

    const-string v5, "libzuma"

    aput-object v5, v14, v25

    const-string v5, "libpreverify1"

    aput-object v5, v14, v18

    const-string v5, "libzumadata"

    aput-object v5, v14, v20

    const-string v5, "libfakejni"

    aput-object v5, v14, v21

    new-array v15, v7, [Ljava/lang/String;

    const-string v5, "ali_sec.dat"

    aput-object v5, v15, v23

    const-string v5, "alibaba_version"

    aput-object v5, v15, v8

    const-string v5, "aliprotect.dat"

    aput-object v5, v15, v2

    const/16 v16, 0x0

    const-string/jumbo v11, "\u963f\u91cc\u52a0\u56fa"

    const/4 v12, 0x2

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0x13

    aput-object v10, v0, v5

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v15, v2, [Ljava/lang/String;

    const-string v5, "libdemolish"

    aput-object v5, v15, v23

    const-string v5, "libdemolishdata"

    aput-object v5, v15, v8

    const/16 v17, 0x0

    const-string/jumbo v12, "\u963f\u91cc\u4e91\u52a0\u56fa"

    const/4 v13, 0x2

    const/4 v14, 0x0

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0x14

    aput-object v11, v0, v5

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v5, v1, [Ljava/lang/String;

    const-string v10, "libxloader"

    aput-object v10, v5, v23

    const-string v10, "libchaosvmp"

    aput-object v10, v5, v8

    const-string v10, "libddog"

    aput-object v10, v5, v2

    const-string v10, "libfdog"

    aput-object v10, v5, v7

    const-string v10, "libhdog"

    aput-object v10, v5, v9

    new-array v10, v8, [Ljava/lang/String;

    const-string v11, "maindata"

    aput-object v11, v10, v23

    new-array v11, v8, [Ljava/lang/String;

    const-string v12, "lib.dog\\.so"

    aput-object v12, v11, v23

    const-string/jumbo v31, "\u5a1c\u8fe6\u52a0\u56fa"

    const/16 v33, 0x0

    move-object/from16 v34, v5

    move-object/from16 v35, v10

    move-object/from16 v36, v11

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0x15

    aput-object v30, v0, v5

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v8, [Ljava/lang/String;

    const-string v5, "libedog"

    aput-object v5, v14, v23

    const/4 v15, 0x0

    const-string/jumbo v11, "\u5a1c\u8fe6\u4f01\u4e1a\u7248"

    const/4 v12, 0x2

    const/4 v13, 0x0

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0x16

    aput-object v10, v0, v5

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v15, v8, [Ljava/lang/String;

    const-string v5, "libvdog"

    aput-object v5, v15, v23

    new-array v5, v8, [Ljava/lang/String;

    const-string v10, "libvdog-.+\\.so"

    aput-object v10, v5, v23

    const-string/jumbo v12, "\u5a1c\u8fe6(VMP)"

    const/4 v13, 0x4

    const/4 v14, 0x0

    move-object/from16 v17, v5

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0x17

    aput-object v11, v0, v5

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v5, v7, [Ljava/lang/String;

    const-string v10, "libegis"

    aput-object v10, v5, v23

    const-string v10, "libNSaferOnly"

    aput-object v10, v5, v8

    const-string v10, "libgeiri"

    aput-object v10, v5, v2

    new-array v10, v8, [Ljava/lang/String;

    const-string v11, "libegis.a"

    aput-object v11, v10, v23

    const/16 v36, 0x0

    const-string/jumbo v31, "\u901a\u4ed8\u76fe"

    move-object/from16 v34, v5

    move-object/from16 v35, v10

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0x18

    aput-object v30, v0, v5

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v8, [Ljava/lang/String;

    const-string v5, "libnqshield"

    aput-object v5, v14, v23

    const/4 v15, 0x0

    const-string/jumbo v11, "\u7f51\u79e6\u52a0\u56fa"

    const/4 v12, 0x2

    const/4 v13, 0x0

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0x19

    aput-object v10, v0, v5

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v15, v8, [Ljava/lang/String;

    const-string v5, "libapssec"

    aput-object v5, v15, v23

    const/16 v17, 0x0

    const-string/jumbo v12, "\u76db\u5927\u52a0\u56fa"

    const/4 v13, 0x2

    const/4 v14, 0x0

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0x1a

    aput-object v11, v0, v5

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v5, v8, [Ljava/lang/String;

    const-string v10, "librsprotect"

    aput-object v10, v5, v23

    const/16 v35, 0x0

    const-string/jumbo v31, "\u745e\u661f\u52a0\u56fa"

    move-object/from16 v34, v5

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0x1b

    aput-object v30, v0, v5

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v8, [Ljava/lang/String;

    const-string v5, "libreincp"

    aput-object v5, v14, v23

    new-array v5, v8, [Ljava/lang/String;

    const-string v11, "libreincp_.+\\.so"

    aput-object v11, v5, v23

    const-string/jumbo v11, "\u73ca\u745a\u7075\u5fa1"

    const/4 v12, 0x2

    const/4 v13, 0x0

    const/4 v15, 0x0

    move-object/from16 v16, v5

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0x1c

    aput-object v10, v0, v5

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v15, v2, [Ljava/lang/String;

    const-string v5, "libsecidea"

    aput-object v5, v15, v23

    const-string v5, "libitsec"

    aput-object v5, v15, v8

    new-array v5, v7, [Ljava/lang/String;

    const-string v10, "secdata1.dat"

    aput-object v10, v5, v23

    const-string v10, "secdata2.dat"

    aput-object v10, v5, v8

    const-string v10, "itse"

    aput-object v10, v5, v2

    const-string/jumbo v12, "\u6d77\u4e91\u5b89\u52a0\u56fa"

    const/4 v13, 0x2

    const/4 v14, 0x0

    move-object/from16 v16, v5

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0x1d

    aput-object v11, v0, v5

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v5, v7, [Ljava/lang/String;

    const-string v10, "libvenustech"

    aput-object v10, v5, v23

    const-string v10, "libsqlen_venus"

    aput-object v10, v5, v8

    const-string v10, "libvenSec"

    aput-object v10, v5, v2

    new-array v10, v7, [Ljava/lang/String;

    const-string/jumbo v11, "venus0"

    aput-object v11, v10, v23

    const-string/jumbo v11, "venusmd"

    aput-object v11, v10, v8

    const-string/jumbo v11, "venusrc"

    aput-object v11, v10, v2

    const-string/jumbo v31, "\u542f\u660e\u661f\u8fb0"

    move-object/from16 v34, v5

    move-object/from16 v35, v10

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0x1e

    aput-object v30, v0, v5

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v9, [Ljava/lang/String;

    const-string v5, "libcmvmp"

    aput-object v5, v14, v23

    const-string v5, "libmogosecurity"

    aput-object v5, v14, v8

    const-string v5, "libmogosec_dex"

    aput-object v5, v14, v2

    const-string v5, "libmogosec_sodecrypt"

    aput-object v5, v14, v7

    new-array v15, v9, [Ljava/lang/String;

    const-string v5, "mogosec_classes"

    aput-object v5, v15, v23

    const-string v5, "mogosec_data"

    aput-object v5, v15, v8

    const-string v5, "mogosec_dexinfo"

    aput-object v5, v15, v2

    const-string v5, "decrypt.so"

    aput-object v5, v15, v7

    const/16 v16, 0x0

    const-string/jumbo v11, "\u4e2d\u56fd\u79fb\u52a8\u52a0\u56fa"

    const/4 v12, 0x3

    const/4 v13, 0x0

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0x1f

    aput-object v10, v0, v5

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v8, [Ljava/lang/String;

    const-string v5, "com.mx.shell"

    aput-object v5, v14, v23

    new-array v15, v9, [Ljava/lang/String;

    const-string v5, "libmxldd"

    aput-object v5, v15, v23

    const-string v5, "libdSafeShell"

    aput-object v5, v15, v8

    const-string v5, "libmxacc"

    aput-object v5, v15, v2

    const-string v5, "libmanxi"

    aput-object v5, v15, v7

    new-array v5, v8, [Ljava/lang/String;

    const-string v10, "mxsafe"

    aput-object v10, v5, v23

    const-string/jumbo v12, "\u86ee\u7280\u52a0\u56fa"

    const/4 v13, 0x2

    move-object/from16 v16, v5

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v5, 0x20

    aput-object v11, v0, v5

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v5, v8, [Ljava/lang/String;

    const-string v10, "hehua.StubApp"

    aput-object v10, v5, v23

    new-array v10, v2, [Ljava/lang/String;

    aput-object v4, v10, v23

    const-string v4, "libvmp"

    aput-object v4, v10, v8

    const/16 v35, 0x0

    const-string/jumbo v31, "\u6613\u56fa"

    move-object/from16 v33, v5

    move-object/from16 v34, v10

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x21

    aput-object v30, v0, v4

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v13, v8, [Ljava/lang/String;

    const-string v4, "com.frezrik.jiagu"

    aput-object v4, v13, v23

    const/4 v15, 0x0

    const/16 v16, 0x0

    const-string v11, "Frezrik\u52a0\u56fa"

    const/4 v12, 0x2

    const/4 v14, 0x0

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x22

    aput-object v10, v0, v4

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v15, v8, [Ljava/lang/String;

    const-string v4, "libvirbox"

    aput-object v4, v15, v23

    new-array v4, v8, [Ljava/lang/String;

    const-string v5, "libvirbox..\\.so"

    aput-object v5, v4, v23

    const-string/jumbo v12, "\u6df1\u76fe\u5b89\u5168(Virbox)"

    const/4 v13, 0x2

    move-object/from16 v17, v4

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x23

    aput-object v11, v0, v4

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v4, v2, [Ljava/lang/String;

    const-string v5, "libbasec"

    aput-object v5, v4, v23

    const-string v5, "libsecenh"

    aput-object v5, v4, v8

    new-array v5, v8, [Ljava/lang/String;

    const-string v10, "my_classes.jar"

    aput-object v10, v5, v23

    const-string v31, "CFCA\u52a0\u56fa"

    const/16 v33, 0x0

    move-object/from16 v34, v4

    move-object/from16 v35, v5

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x24

    aput-object v30, v0, v4

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v8, [Ljava/lang/String;

    const-string v4, "libapktoolplus_jiagu"

    aput-object v4, v14, v23

    new-array v15, v2, [Ljava/lang/String;

    const-string v4, "jiagu_data.bin"

    aput-object v4, v15, v23

    const-string/jumbo v4, "sign.bin"

    aput-object v4, v15, v8

    const-string v11, "apktoolplus"

    const/4 v12, 0x2

    const/4 v13, 0x0

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x25

    aput-object v10, v0, v4

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v15, v8, [Ljava/lang/String;

    const-string v4, "libzprotect"

    aput-object v4, v15, v23

    const/16 v17, 0x0

    const-string/jumbo v12, "\u80fd\u4fe1\u5b89\u79d1\u6280"

    const/4 v13, 0x2

    const/4 v14, 0x0

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x26

    aput-object v11, v0, v4

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v4, v8, [Ljava/lang/String;

    const-string v5, "libuusafe"

    aput-object v5, v4, v23

    const/16 v35, 0x0

    const-string v31, "UU\u5b89\u5168\u52a0\u56fa"

    move-object/from16 v34, v4

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x27

    aput-object v30, v0, v4

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v13, v8, [Ljava/lang/String;

    const-string v4, "com.lockincomp.liapp"

    aput-object v4, v13, v23

    new-array v15, v2, [Ljava/lang/String;

    const-string v4, "LIAPP.ini"

    aput-object v4, v15, v23

    const-string v4, "pkgInfo.txt"

    aput-object v4, v15, v8

    const-string v11, "LIAPP\u52a0\u56fa"

    const/4 v12, 0x2

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x28

    aput-object v10, v0, v4

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v8, [Ljava/lang/String;

    const-string v4, "com.omes.omas"

    aput-object v4, v14, v23

    new-array v15, v2, [Ljava/lang/String;

    const-string v4, "libomas"

    aput-object v4, v15, v23

    const-string v4, "OPPOProtect"

    aput-object v4, v15, v8

    new-array v4, v8, [Ljava/lang/String;

    const-string v5, "classes1.png"

    aput-object v5, v4, v23

    new-array v5, v8, [Ljava/lang/String;

    const-string v10, "OPPOProtect\\d{4}\\.so"

    aput-object v10, v5, v23

    const-string v12, "OPPO\u52a0\u56fa"

    const/4 v13, 0x2

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x29

    aput-object v11, v0, v4

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v4, v8, [Ljava/lang/String;

    const-string v5, "libomesStdSco"

    aput-object v5, v4, v23

    const-string v31, "OPPO\u5b89\u5168\u68c0\u6d4bSDK"

    move-object/from16 v34, v4

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x2a

    aput-object v30, v0, v4

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v13, v8, [Ljava/lang/String;

    const-string v4, "com.pairip.application"

    aput-object v4, v13, v23

    new-array v14, v8, [Ljava/lang/String;

    const-string v4, "libpairipcore"

    aput-object v4, v14, v23

    const/4 v15, 0x0

    const/16 v16, 0x0

    const-string v11, "Google\u52a0\u56fa"

    const/4 v12, 0x2

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x2b

    aput-object v10, v0, v4

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v8, [Ljava/lang/String;

    const-string v4, "android.support.v4.soft.ApplicationMain"

    aput-object v4, v14, v23

    new-array v4, v2, [Ljava/lang/String;

    const-string v5, "m7a"

    aput-object v5, v4, v23

    const-string v5, "m8a"

    aput-object v5, v4, v8

    const/16 v17, 0x0

    const-string v12, "Appdome\u52a0\u56fa"

    const/4 v13, 0x2

    move-object/from16 v16, v4

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x2c

    aput-object v11, v0, v4

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v4, v8, [Ljava/lang/String;

    const-string v5, "libdexprotector"

    aput-object v5, v4, v23

    new-array v5, v8, [Ljava/lang/String;

    const-string v10, "dexprotector"

    aput-object v10, v5, v23

    const-string v31, "DexProtector"

    move-object/from16 v34, v4

    move-object/from16 v35, v5

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x2d

    aput-object v30, v0, v4

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v13, v8, [Ljava/lang/String;

    const-string v4, "ProtectedTvPlayerApplication"

    aput-object v4, v13, v23

    new-array v14, v8, [Ljava/lang/String;

    const-string v4, "libdp"

    aput-object v4, v14, v23

    new-array v15, v1, [Ljava/lang/String;

    const-string v4, "dp.arm"

    aput-object v4, v15, v23

    const-string v4, "dp.x86"

    aput-object v4, v15, v8

    const-string v4, "classes.dex.dat"

    aput-object v4, v15, v2

    const-string v4, "ic.dat"

    aput-object v4, v15, v7

    const-string v4, "se.dat"

    aput-object v4, v15, v9

    const/16 v16, 0x0

    const-string v11, "DexProtect"

    const/4 v12, 0x2

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x2e

    aput-object v10, v0, v4

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v7, [Ljava/lang/String;

    const-string v4, "com.bishopsoft/Presto"

    aput-object v4, v14, v23

    const-string v4, "Presto_Init"

    aput-object v4, v14, v8

    const-string v4, "ATG_H init"

    aput-object v4, v14, v2

    new-array v15, v7, [Ljava/lang/String;

    const-string v4, "libATG_L"

    aput-object v4, v15, v23

    const-string v4, "libATG_D"

    aput-object v4, v15, v8

    const-string v4, "libATG_H"

    aput-object v4, v15, v2

    new-array v4, v8, [Ljava/lang/String;

    const-string v5, "ATG_E.sec"

    aput-object v5, v4, v23

    const-string v12, "G-Presto\u52a0\u56fa"

    const/4 v13, 0x2

    move-object/from16 v16, v4

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x2f

    aput-object v11, v0, v4

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v4, v2, [Ljava/lang/String;

    const-string v5, "AppGuard$IOnLoadInformation"

    aput-object v5, v4, v23

    const-string v5, "Lcom/nhnent/appguard/AppGuard"

    aput-object v5, v4, v8

    new-array v5, v2, [Ljava/lang/String;

    const-string v10, "libAppGuard"

    aput-object v10, v5, v23

    const-string v10, "libdiresu"

    aput-object v10, v5, v8

    const/16 v35, 0x0

    const-string v31, "appguard.us"

    move-object/from16 v33, v4

    move-object/from16 v34, v5

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x30

    aput-object v30, v0, v4

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v13, v8, [Ljava/lang/String;

    const-string v4, "com.secapk.wrapper"

    aput-object v4, v13, v23

    const/4 v15, 0x0

    const/16 v16, 0x0

    const-string/jumbo v11, "\u6886\u6886(bangcle\u65e7\u7248)"

    const/4 v12, 0x2

    const/4 v14, 0x0

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x31

    aput-object v10, v0, v4

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v2, [Ljava/lang/String;

    const-string v4, "com.ashield.Stub"

    aput-object v4, v14, v23

    const-string v4, "com.ashield"

    aput-object v4, v14, v8

    new-array v15, v7, [Ljava/lang/String;

    const-string v4, "libashield"

    aput-object v4, v15, v23

    const-string v4, "libashieldAdapter"

    aput-object v4, v15, v8

    const-string v4, "libsign"

    aput-object v4, v15, v2

    const-string/jumbo v12, "\u652f\u4ed8\u5b9d\u52a0\u56fa"

    const/4 v13, 0x2

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x32

    aput-object v11, v0, v4

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v4, v8, [Ljava/lang/String;

    const-string v5, "arm.StubApp"

    aput-object v5, v4, v23

    new-array v5, v2, [Ljava/lang/String;

    const-string v10, "libArmEpicVm"

    aput-object v10, v5, v23

    const-string v10, "libarm_protect"

    aput-object v10, v5, v8

    const-string v31, "ARM\u52a0\u56fa"

    move-object/from16 v33, v4

    move-object/from16 v34, v5

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x33

    aput-object v30, v0, v4

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v13, v8, [Ljava/lang/String;

    const-string v4, "Epic.ProtectApp"

    aput-object v4, v13, v23

    new-array v14, v2, [Ljava/lang/String;

    const-string v4, "libEP_arm"

    aput-object v4, v14, v23

    const-string v4, "libEP_arm64"

    aput-object v4, v14, v8

    new-array v15, v2, [Ljava/lang/String;

    const-string v4, "Epic_dexs"

    aput-object v4, v15, v23

    const-string v4, "Epic_so"

    aput-object v4, v15, v8

    const-string v11, "Epic v2"

    const/4 v12, 0x2

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x34

    aput-object v10, v0, v4

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v8, [Ljava/lang/String;

    const-string v4, "crash.stub.ProxyApplication"

    aput-object v4, v14, v23

    new-array v15, v2, [Ljava/lang/String;

    const-string v4, "libnmmp"

    aput-object v4, v15, v23

    const-string v4, "libnmmvm"

    aput-object v4, v15, v8

    const-string v12, "CTools\u52a0\u56fa"

    const/4 v13, 0x2

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x35

    aput-object v11, v0, v4

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v4, v8, [Ljava/lang/String;

    const-string v5, "com.nesun.stub"

    aput-object v5, v4, v23

    new-array v5, v8, [Ljava/lang/String;

    const-string v10, "libzprotect"

    aput-object v10, v5, v23

    new-array v10, v8, [Ljava/lang/String;

    const-string v11, "origin.apk"

    aput-object v11, v10, v23

    const-string v31, "Nesun"

    move-object/from16 v33, v4

    move-object/from16 v34, v5

    move-object/from16 v35, v10

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x36

    aput-object v30, v0, v4

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v13, v8, [Ljava/lang/String;

    const-string/jumbo v4, "v.m.p"

    aput-object v4, v13, v23

    new-array v14, v8, [Ljava/lang/String;

    const-string v4, "libshadowsafety"

    aput-object v4, v14, v23

    new-array v15, v8, [Ljava/lang/String;

    const-string v4, "libShadowSafetyProtect"

    aput-object v4, v15, v23

    const-string v11, "ShadowSafety"

    const/4 v12, 0x3

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x37

    aput-object v10, v0, v4

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v8, [Ljava/lang/String;

    const-string v4, "com.muxue.xue"

    aput-object v4, v14, v23

    new-array v15, v2, [Ljava/lang/String;

    const-string v4, "libTiamo"

    aput-object v4, v15, v23

    const-string v4, "libmuxue"

    aput-object v4, v15, v8

    new-array v4, v8, [Ljava/lang/String;

    const-string/jumbo v5, "\u6c90\u96ea"

    aput-object v5, v4, v23

    const-string v12, "TiamoMuxue"

    const/4 v13, 0x2

    move-object/from16 v16, v4

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x38

    aput-object v11, v0, v4

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v4, v2, [Ljava/lang/String;

    const-string/jumbo v5, "v5f259fe1.l5f259fe1"

    aput-object v5, v4, v23

    const-string v5, "l5f259fe1"

    aput-object v5, v4, v8

    new-array v5, v8, [Ljava/lang/String;

    const-string v10, "l5f259fe1"

    aput-object v10, v5, v23

    const-string/jumbo v31, "\u6df1\u601d\u6570\u76fe"

    const/16 v34, 0x0

    move-object/from16 v33, v4

    move-object/from16 v35, v5

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x39

    aput-object v30, v0, v4

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v2, [Ljava/lang/String;

    const-string v4, "libAPKProtect"

    aput-object v4, v14, v23

    const-string v4, "libapk-protect"

    aput-object v4, v14, v8

    const/4 v15, 0x0

    const/16 v16, 0x0

    const-string v11, "APKProtect"

    const/4 v12, 0x2

    const/4 v13, 0x0

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x3a

    aput-object v10, v0, v4

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v15, v8, [Ljava/lang/String;

    const-string v4, "libcovault"

    aput-object v4, v15, v23

    const-string v12, "AppSealin"

    const/4 v13, 0x2

    const/4 v14, 0x0

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x3b

    aput-object v11, v0, v4

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v4, v8, [Ljava/lang/String;

    const-string v5, "libahope"

    aput-object v5, v4, v23

    const/16 v35, 0x0

    const-string v31, "AppShield"

    const/16 v33, 0x0

    move-object/from16 v34, v4

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x3c

    aput-object v30, v0, v4

    new-instance v10, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v13, v2, [Ljava/lang/String;

    const-string v4, "4b089d578346008b.ProxyApplication"

    aput-object v4, v13, v23

    const-string v4, "4b089d578346008b.ProxyComponentFactory"

    aput-object v4, v13, v8

    new-array v15, v2, [Ljava/lang/String;

    const-string v4, "app_acf"

    aput-object v4, v15, v23

    const-string v4, "app_name"

    aput-object v4, v15, v8

    const-string/jumbo v11, "\u843d\u53f6\u52a0\u56fa\u9b54\u6539\u7248"

    const/4 v12, 0x2

    invoke-direct/range {v10 .. v16}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x3d

    aput-object v10, v0, v4

    new-instance v11, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v14, v8, [Ljava/lang/String;

    const-string v4, "com.luoyesiqiu.shell"

    aput-object v4, v14, v23

    new-array v4, v7, [Ljava/lang/String;

    const-string v5, "d_shell_data_001"

    aput-object v5, v4, v23

    const-string v5, "OoooooOooo"

    aput-object v5, v4, v8

    const-string/jumbo v5, "vwwwwwvwww"

    aput-object v5, v4, v2

    const-string/jumbo v12, "\u843d\u53f6\u52a0\u56fa\u5f00\u6e90\u7248"

    const/4 v13, 0x2

    const/4 v15, 0x0

    move-object/from16 v16, v4

    invoke-direct/range {v11 .. v17}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x3e

    aput-object v11, v0, v4

    new-instance v30, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    new-array v4, v8, [Ljava/lang/String;

    const-string v5, "cn.beingyi.sub"

    aput-object v5, v4, v23

    const-string/jumbo v31, "\u968f\u98ce\u52a0\u56fa"

    const/16 v34, 0x0

    move-object/from16 v33, v4

    invoke-direct/range {v30 .. v36}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;-><init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const/16 v4, 0x3f

    aput-object v30, v0, v4

    sput-object v0, Lcn/mhook/mhook/xposed/dump/PackerDetector;->SIGS:[Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    .line 218
    const-string v0, "AppGuard$IOnLoadInformation"

    const-string v4, "Lcom/nhnent/appguard/AppGuard"

    const-string v5, "appguard.us"

    filled-new-array {v5, v3, v0, v4}, [Ljava/lang/Object;

    move-result-object v0

    .line 219
    const-string v4, "Presto_Init"

    const-string v5, "ATG_H init"

    const-string v10, "G-Presto\u52a0\u56fa"

    const-string v11, "Lcom/bishopsoft/Presto"

    filled-new-array {v10, v3, v11, v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 220
    const-string v5, "com/netease/nis/wrapper"

    const-string v10, "nis.wrapper"

    const-string/jumbo v11, "\u7f51\u6613\u6613\u76fe\u9ad8\u7ea7(NIS)"

    filled-new-array {v11, v3, v5, v10}, [Ljava/lang/Object;

    move-result-object v5

    .line 221
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v11, "com/tencent/StubShell"

    const-string v12, "TxAppEntry"

    const-string/jumbo v13, "\u817e\u8baf\u4e50\u56fa(VMP)"

    filled-new-array {v13, v10, v11, v12}, [Ljava/lang/Object;

    move-result-object v10

    .line 222
    const-string v11, "dx.matrix"

    const-string v12, "DingXiang"

    const-string/jumbo v13, "\u9876\u8c61\u52a0\u56fa"

    const-string v14, "com/security/shell"

    move-object/from16 v15, v29

    filled-new-array {v13, v15, v14, v11, v12}, [Ljava/lang/Object;

    move-result-object v11

    .line 223
    const-string v12, "kwi.dumper"

    const-string v13, "kwsgmain"

    const-string/jumbo v14, "\u51e0\u7ef4\u5b89\u5168"

    const-string v1, "com/kiwivm/security"

    filled-new-array {v14, v15, v1, v12, v13}, [Ljava/lang/Object;

    move-result-object v1

    .line 224
    const-string v12, "ijiami"

    const-string v13, "com/secure/SignatureKiller"

    const-string/jumbo v14, "\u7231\u52a0\u5bc6"

    move/from16 v16, v2

    const-string v2, "s.h.e.l.l"

    filled-new-array {v14, v3, v2, v12, v13}, [Ljava/lang/Object;

    move-result-object v2

    .line 225
    const-string v12, "com/secneo/apkwrapper"

    const-string v13, "DexHelper"

    const-string/jumbo v14, "\u6886\u6886\u52a0\u56fa"

    filled-new-array {v14, v3, v12, v13}, [Ljava/lang/Object;

    move-result-object v12

    .line 226
    const-string v13, "com/stub/StubApp"

    const-string v14, "com/qihoo/util"

    move/from16 v17, v6

    const-string v6, "360\u52a0\u56fa"

    filled-new-array {v6, v15, v13, v14}, [Ljava/lang/Object;

    move-result-object v6

    .line 227
    const-string v13, "com/baidu/protect"

    const-string v14, "baiduprotect"

    move/from16 v19, v7

    const-string/jumbo v7, "\u767e\u5ea6\u52a0\u56fa"

    filled-new-array {v7, v3, v13, v14}, [Ljava/lang/Object;

    move-result-object v7

    .line 228
    const-string v13, "com/egis"

    const-string v14, "NSaferOnly"

    move/from16 v22, v8

    const-string/jumbo v8, "\u901a\u4ed8\u76fe"

    filled-new-array {v8, v3, v13, v14}, [Ljava/lang/Object;

    move-result-object v8

    .line 229
    const-string v13, "com/mx/shell"

    const-string v14, "mxsafe"

    move/from16 v29, v9

    const-string/jumbo v9, "\u86ee\u7280\u52a0\u56fa"

    filled-new-array {v9, v3, v13, v14}, [Ljava/lang/Object;

    move-result-object v9

    .line 230
    const-string v13, "mogosec"

    const-string v14, "mogosecurity"

    move-object/from16 v30, v0

    const-string/jumbo v0, "\u4e2d\u56fd\u79fb\u52a8\u52a0\u56fa"

    filled-new-array {v0, v15, v13, v14}, [Ljava/lang/Object;

    move-result-object v0

    .line 231
    const-string/jumbo v13, "v/m/p"

    const-string v14, "ShadowSafetyProtect"

    move-object/from16 v31, v0

    const-string v0, "ShadowSafety"

    filled-new-array {v0, v15, v13, v14}, [Ljava/lang/Object;

    move-result-object v0

    .line 232
    const-string v13, "com/secapk/wrapper"

    const-string/jumbo v14, "\u6886\u6886(bangcle\u65e7\u7248)"

    filled-new-array {v14, v3, v13}, [Ljava/lang/Object;

    move-result-object v13

    .line 233
    const-string v14, "com/lockincomp/liapp"

    const-string v15, "LiappCommon"

    move-object/from16 v32, v0

    const-string v0, "LIAPP\u52a0\u56fa"

    filled-new-array {v0, v3, v14, v15}, [Ljava/lang/Object;

    move-result-object v0

    .line 234
    const-string v14, "com/nagain"

    const-string v15, "libchaosvmp"

    move-object/from16 v33, v0

    const-string/jumbo v0, "\u5a1c\u8fe6\u52a0\u56fa"

    filled-new-array {v0, v3, v14, v15}, [Ljava/lang/Object;

    move-result-object v0

    const/16 v3, 0x11

    new-array v3, v3, [[Ljava/lang/Object;

    aput-object v30, v3, v23

    aput-object v4, v3, v22

    aput-object v5, v3, v16

    aput-object v10, v3, v19

    aput-object v11, v3, v29

    aput-object v1, v3, v28

    aput-object v2, v3, v25

    aput-object v12, v3, v18

    aput-object v6, v3, v20

    aput-object v7, v3, v21

    const/16 v26, 0xa

    aput-object v8, v3, v26

    aput-object v9, v3, v24

    aput-object v31, v3, v17

    aput-object v32, v3, v27

    const/16 v1, 0xe

    aput-object v13, v3, v1

    const/16 v1, 0xf

    aput-object v33, v3, v1

    const/16 v1, 0x10

    aput-object v0, v3, v1

    sput-object v3, Lcn/mhook/mhook/xposed/dump/PackerDetector;->JCLASS:[[Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static detect(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 286
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/PackerDetector;->detectResult(Landroid/content/Context;Ljava/lang/String;)Lcn/mhook/mhook/xposed/dump/PackerDetector$Result;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 287
    :cond_0
    iget-object p0, p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Result;->name:Ljava/lang/String;

    return-object p0
.end method

.method public static detectResult(Landroid/content/Context;Ljava/lang/String;)Lcn/mhook/mhook/xposed/dump/PackerDetector$Result;
    .locals 11

    .line 239
    const-string v0, "assets/"

    :try_start_0
    invoke-static {p0, p1}, Lcn/mhook/mhook/xposed/dump/PackerDetector;->getApplicationClass(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 240
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 241
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 242
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/4 v4, 0x0

    .line 244
    :try_start_1
    new-instance v5, Ljava/util/zip/ZipFile;

    invoke-direct {v5, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 246
    :try_start_2
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v6

    .line 247
    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7

    if-eqz v7, :cond_4

    .line 248
    invoke-interface {v6}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/zip/ZipEntry;

    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v7

    .line 249
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 250
    const-string v8, "lib/"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/16 v9, 0x2f

    const-string v10, ".so"

    if-eqz v8, :cond_2

    :try_start_3
    invoke-virtual {v7, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 251
    invoke-virtual {v7, v9}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 252
    invoke-virtual {v7, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, -0x3

    invoke-virtual {v7, v4, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 253
    :cond_1
    invoke-interface {v1, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 254
    :cond_2
    invoke-virtual {v7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 255
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 256
    invoke-interface {v2, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 258
    invoke-virtual {v7, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 259
    invoke-virtual {v7, v9}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 260
    invoke-virtual {v7, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, -0x3

    invoke-virtual {v7, v4, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 261
    :cond_3
    invoke-interface {v1, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 266
    :cond_4
    :try_start_4
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->close()V

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->close()V

    .line 267
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 270
    :catchall_1
    :goto_1
    :try_start_5
    sget-object v0, Lcn/mhook/mhook/xposed/dump/PackerDetector;->SIGS:[Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;

    array-length v5, v0

    :goto_2
    if-ge v4, v5, :cond_6

    aget-object v6, v0, v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 272
    :try_start_6
    invoke-virtual {v6, p0, v1, v2, v3}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;->matches(Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;Ljava/util/List;)Z

    move-result v7

    if-eqz v7, :cond_5

    new-instance v7, Lcn/mhook/mhook/xposed/dump/PackerDetector$Result;

    iget-object v8, v6, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;->name:Ljava/lang/String;

    iget v6, v6, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;->gen:I

    invoke-direct {v7, v8, v6}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Result;-><init>(Ljava/lang/String;I)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    return-object v7

    :catchall_2
    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 277
    :cond_6
    :try_start_7
    invoke-static {p1}, Lcn/mhook/mhook/xposed/dump/PackerDetector;->matchJclass(Ljava/lang/String;)Lcn/mhook/mhook/xposed/dump/PackerDetector$Result;

    move-result-object p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    if-eqz p0, :cond_7

    return-object p0

    :catchall_3
    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getApplicationClass(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 361
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 363
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->className:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 364
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->className:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 369
    :catchall_0
    :cond_0
    :try_start_1
    new-instance p0, Ljava/util/zip/ZipFile;

    invoke-direct {p0, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 370
    :try_start_2
    const-string p1, "AndroidManifest.xml"

    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 372
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p1

    .line 373
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v1, 0x10000

    .line 374
    new-array v1, v1, [B

    .line 376
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 377
    :cond_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 378
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/npatch/AxmlPatch;->findApplicationName([B)Ljava/lang/String;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 380
    :try_start_3
    invoke-virtual {p0}, Ljava/util/zip/ZipFile;->close()V

    return-object p1

    :cond_2
    invoke-virtual {p0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_2

    :catchall_1
    move-exception p1

    .line 369
    :try_start_4
    invoke-virtual {p0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p0

    :try_start_5
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    :goto_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static matchJclass(Ljava/lang/String;)Lcn/mhook/mhook/xposed/dump/PackerDetector$Result;
    .locals 8

    const/4 v0, 0x0

    .line 292
    :try_start_0
    invoke-static {p0}, Lcn/mhook/mhook/xposed/dump/PackerDetector;->readDexBlob(Ljava/lang/String;)[B

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    .line 294
    :cond_0
    new-instance v1, Ljava/lang/String;

    const-string v2, "ISO-8859-1"

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 295
    sget-object p0, Lcn/mhook/mhook/xposed/dump/PackerDetector;->JCLASS:[[Ljava/lang/Object;

    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v5, p0, v4

    const/4 v6, 0x2

    .line 296
    :goto_1
    array-length v7, v5

    if-ge v6, v7, :cond_2

    .line 297
    aget-object v7, v5, v6

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v1, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1

    new-instance p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Result;

    aget-object v1, v5, v3

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x1

    aget-object v2, v5, v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Result;-><init>(Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catchall_0
    :cond_3
    return-object v0
.end method

.method private static readDexBlob(Ljava/lang/String;)[B
    .locals 11

    const/4 v0, 0x0

    .line 306
    :try_start_0
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 307
    :try_start_1
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 308
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v2

    const-wide/16 v3, 0x0

    .line 310
    :goto_0
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 311
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/zip/ZipEntry;

    .line 312
    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "classes\\d*\\.dex"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    goto :goto_0

    :cond_0
    const-wide/32 v6, 0x3000000

    cmp-long v8, v3, v6

    if-lez v8, :cond_1

    goto :goto_1

    .line 314
    :cond_1
    invoke-virtual {v1, v5}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v5

    const/high16 v8, 0x10000

    .line 315
    new-array v8, v8, [B

    .line 317
    :cond_2
    invoke-virtual {v5, v8}, Ljava/io/InputStream;->read([B)I

    move-result v9

    const/4 v10, -0x1

    if-eq v9, v10, :cond_3

    const/4 v10, 0x0

    .line 318
    invoke-virtual {p0, v8, v10, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    int-to-long v9, v9

    add-long/2addr v3, v9

    cmp-long v9, v3, v6

    if-lez v9, :cond_2

    .line 322
    :cond_3
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    goto :goto_0

    .line 324
    :cond_4
    :goto_1
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    if-lez v2, :cond_5

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :cond_5
    move-object p0, v0

    .line 325
    :goto_2
    :try_start_2
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object p0

    :catchall_0
    move-exception p0

    .line 306
    :try_start_3
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    return-object v0
.end method

.method public static report(Lcn/mhook/mhook/xposed/dump/PackerDetector$Result;Z)Ljava/lang/String;
    .locals 2

    .line 332
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p0, :cond_1

    .line 334
    const-string/jumbo p0, "\u52a0\u56fa\u65b9\u6848\uff1a\u672a\u8bc6\u522b"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-eqz p1, :cond_0

    const-string/jumbo p1, "\uff08\u68c0\u6d4b\u5230\u58f3\u7279\u5f81\uff09"

    goto :goto_0

    :cond_0
    const-string/jumbo p1, "\uff08\u672a\u68c0\u6d4b\u5230\u5df2\u77e5\u52a0\u56fa\uff09"

    :goto_0
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\n\n\u53ef\u8131\u6027\uff1a\u672a\u77e5\n\u5efa\u8bae\uff1a\u4ecd\u53ef\u5c1d\u8bd5\u81ea\u52a8\u5904\u7406\uff0c\u6216\u6539\u7528\u300c\u7b7e\u540d\u5f3a\u5ea6\u68c0\u6d4b\u300d"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 336
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 338
    :cond_1
    const-string/jumbo p1, "\u52a0\u56fa\u65b9\u6848\uff1a"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Result;->name:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n\u4ee3\u9645\uff1a"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 339
    invoke-virtual {p0}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Result;->genName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 340
    iget p0, p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Result;->gen:I

    const/4 p1, 0x1

    if-eq p0, p1, :cond_4

    const/4 p1, 0x2

    if-eq p0, p1, :cond_4

    const/4 p1, 0x3

    if-eq p0, p1, :cond_3

    const/4 p1, 0x4

    if-eq p0, p1, :cond_2

    .line 355
    const-string/jumbo p0, "\u53ef\u8131\u6027\uff1a\u672a\u77e5"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 351
    :cond_2
    const-string/jumbo p0, "\u53ef\u8131\u6027\uff1a\u8f83\u4f4e\uff08VMP / Java2C\uff0c\u6307\u4ee4\u5df2\u8f6c\u8bd1\uff09\n\u5efa\u8bae\uff1a\u81ea\u52a8\u8131\u58f3\u901a\u5e38\u65e0\u6548\uff0c\u5efa\u8bae\u4ec5\u505a\u300c\u7b7e\u540d\u5f3a\u5ea6\u68c0\u6d4b\u300d\u6216\u624b\u5de5\u5206\u6790"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 347
    :cond_3
    const-string/jumbo p0, "\u53ef\u8131\u6027\uff1a\u4e2d\u7b49\uff08\u51fd\u6570\u62bd\u53d6\uff0c\u65b9\u6cd5\u4f53\u8fd0\u884c\u65f6\u624d\u89e3\u5bc6\uff09\n\u5efa\u8bae\uff1a\u5f00\u59cb\u68c0\u6d4b\u540e\u82e5\u65b9\u6cd5\u4f53\u4e3a nop\uff0c\u6539\u7528 SR\u65b9\u6848 Lv.4\uff0c\u6216\u7b49\u5f85\u6df1\u5ea6\u56de\u586b"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 343
    :cond_4
    const-string/jumbo p0, "\u53ef\u8131\u6027\uff1a\u8f83\u9ad8\uff08\u6574\u4f53\u58f3\uff0c\u5185\u5b58 dump \u53ef\u8131\uff09\n\u5efa\u8bae\uff1a\u76f4\u63a5\u5f00\u59cb\u68c0\u6d4b\uff08\u539f\u751f / IO \u91cd\u5b9a\u5411\uff09"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 357
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
