.class Lcn/mhook/mhook/xposed/XposedMain$4;
.super Ljava/lang/Thread;
.source "XposedMain.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/XposedMain;->savaLog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/mhook/xposed/XposedMain;


# direct methods
.method constructor <init>(Lcn/mhook/mhook/xposed/XposedMain;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lcn/mhook/mhook/xposed/XposedMain$4;->this$0:Lcn/mhook/mhook/xposed/XposedMain;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 124
    const-string v0, "logcat -c"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxShellTool;->execCmd(Ljava/lang/String;Z)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "logcat -v time > "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcn/mhook/mhook/xposed/utils/mHookCfg;->logDir:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxShellTool;->execCmd(Ljava/lang/String;Z)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;

    return-void
.end method
