.class public Lcn/mhook/mhook/xposed/utils/ReflectionUtils;
.super Ljava/lang/Object;
.source "ReflectionUtils.java"


# static fields
.field static addWhiteListMethod:Ljava/lang/reflect/Method;

.field public static forNameMethod:Ljava/lang/reflect/Method;

.field public static getMethodMethod:Ljava/lang/reflect/Method;

.field static vmRuntime:Ljava/lang/Object;

.field static vmRuntimeClass:Ljava/lang/Class;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 25
    :try_start_0
    const-class v0, Ljava/lang/Class;

    const-string v1, "getDeclaredMethod"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, [Ljava/lang/Class;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcn/mhook/mhook/xposed/utils/ReflectionUtils;->getMethodMethod:Ljava/lang/reflect/Method;

    .line 26
    const-class v0, Ljava/lang/Class;

    const-string v1, "forName"

    new-array v2, v5, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcn/mhook/mhook/xposed/utils/ReflectionUtils;->forNameMethod:Ljava/lang/reflect/Method;

    .line 27
    const-string v1, "dalvik.system.VMRuntime"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    sput-object v0, Lcn/mhook/mhook/xposed/utils/ReflectionUtils;->vmRuntimeClass:Ljava/lang/Class;

    .line 28
    sget-object v1, Lcn/mhook/mhook/xposed/utils/ReflectionUtils;->getMethodMethod:Ljava/lang/reflect/Method;

    const-string/jumbo v3, "setHiddenApiExemptions"

    new-array v5, v5, [Ljava/lang/Class;

    const-class v6, [Ljava/lang/String;

    aput-object v6, v5, v4

    filled-new-array {v3, v5}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Method;

    sput-object v0, Lcn/mhook/mhook/xposed/utils/ReflectionUtils;->addWhiteListMethod:Ljava/lang/reflect/Method;

    .line 29
    sget-object v0, Lcn/mhook/mhook/xposed/utils/ReflectionUtils;->getMethodMethod:Ljava/lang/reflect/Method;

    sget-object v1, Lcn/mhook/mhook/xposed/utils/ReflectionUtils;->vmRuntimeClass:Ljava/lang/Class;

    const-string v3, "getRuntime"

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Method;

    .line 30
    new-array v1, v4, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lcn/mhook/mhook/xposed/utils/ReflectionUtils;->vmRuntime:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 32
    const-string v1, "ReflectionUtils"

    const-string v2, "error get methods"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static varargs addReflectionWhiteList([Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 52
    sget-object v0, Lcn/mhook/mhook/xposed/utils/ReflectionUtils;->addWhiteListMethod:Ljava/lang/reflect/Method;

    sget-object v1, Lcn/mhook/mhook/xposed/utils/ReflectionUtils;->vmRuntime:Ljava/lang/Object;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static passApiCheck()Z
    .locals 5

    const/4 v0, 0x5

    const/4 v1, 0x0

    .line 38
    :try_start_0
    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "Landroid/"

    aput-object v2, v0, v1

    const-string v2, "Lcom/android/"

    const/4 v3, 0x1

    aput-object v2, v0, v3

    const-string v2, "Ljava/lang/"

    const/4 v4, 0x2

    aput-object v2, v0, v4

    const-string v2, "Ldalvik/system/"

    const/4 v4, 0x3

    aput-object v2, v0, v4

    const-string v2, "Llibcore/io/"

    const/4 v4, 0x4

    aput-object v2, v0, v4

    invoke-static {v0}, Lcn/mhook/mhook/xposed/utils/ReflectionUtils;->addReflectionWhiteList([Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v3

    :catchall_0
    move-exception v0

    .line 45
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return v1
.end method
