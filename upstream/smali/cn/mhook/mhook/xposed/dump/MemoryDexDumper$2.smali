.class Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$2;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "MemoryDexDumper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->hookInMemoryDexClassLoader(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 312
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 315
    const-string v0, "InMemoryDexClassLoader"

    invoke-static {v0}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookHit(Ljava/lang/String;)V

    .line 316
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object p1, p1, v1

    check-cast p1, Ljava/nio/ByteBuffer;

    invoke-static {p1}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->-$$Nest$smdumpByteBuffer(Ljava/nio/ByteBuffer;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 317
    invoke-static {v0}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookValid(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
