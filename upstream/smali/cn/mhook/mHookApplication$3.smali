.class Lcn/mhook/mHookApplication$3;
.super Ljava/lang/Thread;
.source "mHookApplication.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mHookApplication;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/mHookApplication;


# direct methods
.method constructor <init>(Lcn/mhook/mHookApplication;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcn/mhook/mHookApplication$3;->this$0:Lcn/mhook/mHookApplication;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 108
    const-string v0, "logcat -c"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxShellTool;->execCmd(Ljava/lang/String;Z)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;

    .line 109
    const-string v0, "logcat -v time > /sdcard/mHookLog.txt"

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxShellTool;->execCmd(Ljava/lang/String;Z)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;

    return-void
.end method
