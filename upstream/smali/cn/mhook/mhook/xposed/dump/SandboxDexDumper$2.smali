.class Lcn/mhook/mhook/xposed/dump/SandboxDexDumper$2;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "SandboxDexDumper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->installLoadHooks(Ljava/io/File;Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 468
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 7

    .line 472
    :try_start_0
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    aget-object v3, p1, v2

    .line 473
    instance-of v4, v3, Ljava/nio/ByteBuffer;

    if-eqz v4, :cond_0

    .line 474
    check-cast v3, Ljava/nio/ByteBuffer;

    invoke-static {v3}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->-$$Nest$smcaptureBuffer(Ljava/nio/ByteBuffer;)V

    goto :goto_2

    .line 475
    :cond_0
    instance-of v4, v3, [Ljava/nio/ByteBuffer;

    if-eqz v4, :cond_1

    .line 476
    check-cast v3, [Ljava/nio/ByteBuffer;

    array-length v4, v3

    move v5, v1

    :goto_1
    if-ge v5, v4, :cond_1

    aget-object v6, v3, v5

    invoke-static {v6}, Lcn/mhook/mhook/xposed/dump/SandboxDexDumper;->-$$Nest$smcaptureBuffer(Ljava/nio/ByteBuffer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    :cond_2
    return-void
.end method
