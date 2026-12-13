.class public Lcn/mhook/mhook/xposed/dump/StartDump;
.super Ljava/lang/Object;
.source "StartDump.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init()V
    .locals 1

    .line 11
    sget-object v0, Lcn/mhook/mhook/xposed/utils/mHookCfg;->dumpDir:Ljava/lang/String;

    invoke-static {v0}, Lcom/tamsiree/rxkit/RxFileTool;->isFileExists(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 12
    sget-object v0, Lcn/mhook/mhook/xposed/utils/H;->loadPackageParam:Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;

    invoke-static {v0}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->init(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V

    :cond_0
    return-void
.end method
