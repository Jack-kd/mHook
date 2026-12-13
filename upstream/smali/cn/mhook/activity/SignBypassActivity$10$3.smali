.class Lcn/mhook/activity/SignBypassActivity$10$3;
.super Ljava/lang/Object;
.source "SignBypassActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SignBypassActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/SignBypassActivity$10;

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SignBypassActivity$10;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 452
    iput-object p1, p0, Lcn/mhook/activity/SignBypassActivity$10$3;->this$1:Lcn/mhook/activity/SignBypassActivity$10;

    iput-object p2, p0, Lcn/mhook/activity/SignBypassActivity$10$3;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 455
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity$10$3;->this$1:Lcn/mhook/activity/SignBypassActivity$10;

    iget-object v0, v0, Lcn/mhook/activity/SignBypassActivity$10;->this$0:Lcn/mhook/activity/SignBypassActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fputbusy(Lcn/mhook/activity/SignBypassActivity;Z)V

    .line 456
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity$10$3;->this$1:Lcn/mhook/activity/SignBypassActivity$10;

    iget-object v0, v0, Lcn/mhook/activity/SignBypassActivity$10;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {v0}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetbtnStart(Lcn/mhook/activity/SignBypassActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 457
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity$10$3;->val$t:Ljava/lang/Throwable;

    invoke-static {v0}, Lcn/mhook/npatch/Err;->log(Ljava/lang/Throwable;)V

    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity$10$3;->this$1:Lcn/mhook/activity/SignBypassActivity$10;

    iget-object v0, v0, Lcn/mhook/activity/SignBypassActivity$10;->this$0:Lcn/mhook/activity/SignBypassActivity;

    const-string/jumbo v1, "\u7b7e\u540d\u5f3a\u5ea6\u68c0\u6d4b\u5931\u8d25\uff0c\u4efb\u52a1\u5df2\u4e2d\u6b62"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
