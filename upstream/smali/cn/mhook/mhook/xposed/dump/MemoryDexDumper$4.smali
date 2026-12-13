.class Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$4;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "MemoryDexDumper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->hookDexClassLoader(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 345
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 348
    const-string v0, "DexClassLoader"

    invoke-static {v0}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookHit(Ljava/lang/String;)V

    .line 349
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->dumpedCount()I

    move-result v1

    .line 350
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v2, 0x0

    aget-object p1, p1, v2

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->-$$Nest$smdumpDexPath(Ljava/lang/String;)V

    .line 351
    invoke-static {}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->dumpedCount()I

    move-result p1

    if-le p1, v1, :cond_0

    invoke-static {v0}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookValid(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
