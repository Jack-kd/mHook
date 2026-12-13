.class Lcn/mhook/msu/su$2;
.super Ljava/lang/Object;
.source "su.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/msu/su;->set777()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$s:Leu/darken/rxshell/cmd/RxCmdShell$Session;


# direct methods
.method constructor <init>(Leu/darken/rxshell/cmd/RxCmdShell$Session;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 62
    iput-object p1, p0, Lcn/mhook/msu/su$2;->val$s:Leu/darken/rxshell/cmd/RxCmdShell$Session;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v0, 0x1

    .line 66
    :try_start_0
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "chmod -R 777 /data/mHook"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {v0}, Leu/darken/rxshell/cmd/Cmd;->builder([Ljava/lang/String;)Leu/darken/rxshell/cmd/Cmd$Builder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/msu/su$2;->val$s:Leu/darken/rxshell/cmd/RxCmdShell$Session;

    invoke-virtual {v0, v1}, Leu/darken/rxshell/cmd/Cmd$Builder;->execute(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Leu/darken/rxshell/cmd/Cmd$Result;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 68
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "set777 err: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "su"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
