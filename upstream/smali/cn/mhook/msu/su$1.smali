.class Lcn/mhook/msu/su$1;
.super Ljava/lang/Object;
.source "su.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/msu/su;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 19
    iput-object p1, p0, Lcn/mhook/msu/su$1;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 24
    const-string/jumbo v0, "su"

    :try_start_0
    new-instance v1, Leu/darken/rxshell/root/Root$Builder;

    invoke-direct {v1}, Leu/darken/rxshell/root/Root$Builder;-><init>()V

    invoke-virtual {v1}, Leu/darken/rxshell/root/Root$Builder;->build()Lio/reactivex/Single;

    move-result-object v1

    invoke-virtual {v1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Leu/darken/rxshell/root/Root;

    .line 25
    invoke-virtual {v1}, Leu/darken/rxshell/root/Root;->getState()Leu/darken/rxshell/root/Root$State;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/Root$State;->ROOTED:Leu/darken/rxshell/root/Root$State;

    if-ne v1, v2, :cond_0

    .line 26
    invoke-static {}, Leu/darken/rxshell/cmd/RxCmdShell;->builder()Leu/darken/rxshell/cmd/RxCmdShell$Builder;

    move-result-object v1

    invoke-virtual {v1}, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->build()Leu/darken/rxshell/cmd/RxCmdShell;

    move-result-object v1

    invoke-virtual {v1}, Leu/darken/rxshell/cmd/RxCmdShell;->open()Lio/reactivex/Single;

    move-result-object v1

    invoke-virtual {v1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Leu/darken/rxshell/cmd/RxCmdShell$Session;

    sput-object v1, Lcn/mhook/msu/su;->session:Leu/darken/rxshell/cmd/RxCmdShell$Session;

    const/4 v1, 0x6

    .line 27
    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string/jumbo v2, "setenforce 0"

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const-string v2, "mount -o remount /data"

    const/4 v3, 0x2

    aput-object v2, v1, v3

    const-string v2, "cd /data/"

    const/4 v3, 0x3

    aput-object v2, v1, v3

    const-string v2, "mkdir mHook"

    const/4 v3, 0x4

    aput-object v2, v1, v3

    const-string v2, "chmod -R 777 mHook"

    const/4 v3, 0x5

    aput-object v2, v1, v3

    invoke-static {v1}, Leu/darken/rxshell/cmd/Cmd;->builder([Ljava/lang/String;)Leu/darken/rxshell/cmd/Cmd$Builder;

    move-result-object v1

    sget-object v2, Lcn/mhook/msu/su;->session:Leu/darken/rxshell/cmd/RxCmdShell$Session;

    .line 34
    invoke-virtual {v1, v2}, Leu/darken/rxshell/cmd/Cmd$Builder;->execute(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Leu/darken/rxshell/cmd/Cmd$Result;

    .line 35
    iget-object v1, p0, Lcn/mhook/msu/su$1;->val$ctx:Landroid/content/Context;

    invoke-static {v1}, Lcn/mhook/msu/su;->initPath(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v1

    .line 40
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "init err: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
