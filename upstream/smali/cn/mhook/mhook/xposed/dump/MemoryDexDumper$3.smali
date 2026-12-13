.class Lcn/mhook/mhook/xposed/dump/MemoryDexDumper$3;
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

    .line 324
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 327
    const-string v0, "InMemoryDexClassLoader"

    invoke-static {v0}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookHit(Ljava/lang/String;)V

    .line 328
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object p1, p1, v1

    check-cast p1, [Ljava/nio/ByteBuffer;

    if-nez p1, :cond_0

    goto :goto_1

    .line 331
    :cond_0
    array-length v2, p1

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_2

    aget-object v4, p1, v1

    .line 332
    invoke-static {v4}, Lcn/mhook/mhook/xposed/dump/MemoryDexDumper;->-$$Nest$smdumpByteBuffer(Ljava/nio/ByteBuffer;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v3, 0x1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    if-eqz v3, :cond_3

    .line 334
    invoke-static {v0}, Lcn/mhook/mhook/xposed/dump/DumpLogger;->hookValid(Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method
