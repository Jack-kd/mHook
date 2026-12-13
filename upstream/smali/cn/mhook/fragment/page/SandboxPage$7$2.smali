.class Lcn/mhook/fragment/page/SandboxPage$7$2;
.super Ljava/lang/Object;
.source "SandboxPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SandboxPage$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/SandboxPage$7;

.field final synthetic val$sb:Ljava/lang/StringBuilder;

.field final synthetic val$zname:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SandboxPage$7;Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 413
    iput-object p1, p0, Lcn/mhook/fragment/page/SandboxPage$7$2;->this$1:Lcn/mhook/fragment/page/SandboxPage$7;

    iput-object p2, p0, Lcn/mhook/fragment/page/SandboxPage$7$2;->val$sb:Ljava/lang/StringBuilder;

    iput-object p3, p0, Lcn/mhook/fragment/page/SandboxPage$7$2;->val$zname:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 416
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7$2;->this$1:Lcn/mhook/fragment/page/SandboxPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    const-string/jumbo v1, "\u6b65\u9aa4 4/4\uff1a\u5206\u6790\u5b8c\u6210"

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$msetStatus(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;)V

    .line 417
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7$2;->this$1:Lcn/mhook/fragment/page/SandboxPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7$2;->val$sb:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mlogLine(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;)V

    .line 418
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7$2;->this$1:Lcn/mhook/fragment/page/SandboxPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u6c99\u7bb1\u5206\u6790\u5b8c\u6210\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcn/mhook/fragment/page/SandboxPage$7$2;->val$zname:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mlogLine(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;)V

    .line 419
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7$2;->this$1:Lcn/mhook/fragment/page/SandboxPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SandboxPage;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/fragment/page/SandboxPage$7$2;->val$zname:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 420
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 421
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7$2;->this$1:Lcn/mhook/fragment/page/SandboxPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mreset(Lcn/mhook/fragment/page/SandboxPage;)V

    return-void
.end method
