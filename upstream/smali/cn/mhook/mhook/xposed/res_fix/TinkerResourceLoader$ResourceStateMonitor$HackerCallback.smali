.class Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader$ResourceStateMonitor$HackerCallback;
.super Ljava/lang/Object;
.source "TinkerResourceLoader.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader$ResourceStateMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HackerCallback"
.end annotation


# instance fields
.field private final APPLICATION_INFO_CHANGED:I

.field private origin:Landroid/os/Handler$Callback;


# direct methods
.method constructor <init>(Landroid/os/Handler$Callback;Ljava/lang/Class;)V
    .locals 0

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    iput-object p1, p0, Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader$ResourceStateMonitor$HackerCallback;->origin:Landroid/os/Handler$Callback;

    .line 115
    :try_start_0
    const-string p1, "APPLICATION_INFO_CHANGED"

    invoke-static {p2, p1}, Lcn/mhook/mhook/xposed/fix/ShareReflectUtil;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/16 p1, 0x9c

    .line 119
    :goto_0
    iput p1, p0, Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader$ResourceStateMonitor$HackerCallback;->APPLICATION_INFO_CHANGED:I

    return-void
.end method

.method private hackMessage(Landroid/os/Message;)Z
    .locals 1

    .line 134
    iget p1, p1, Landroid/os/Message;->what:I

    iget v0, p0, Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader$ResourceStateMonitor$HackerCallback;->APPLICATION_INFO_CHANGED:I

    if-ne p1, v0, :cond_0

    .line 139
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    invoke-static {p1}, Landroid/os/Process;->killProcess(I)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 1

    .line 125
    invoke-direct {p0, p1}, Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader$ResourceStateMonitor$HackerCallback;->hackMessage(Landroid/os/Message;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 127
    :cond_0
    iget-object v0, p0, Lcn/mhook/mhook/xposed/res_fix/TinkerResourceLoader$ResourceStateMonitor$HackerCallback;->origin:Landroid/os/Handler$Callback;

    if-eqz v0, :cond_1

    .line 128
    invoke-interface {v0, p1}, Landroid/os/Handler$Callback;->handleMessage(Landroid/os/Message;)Z

    move-result p1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method
