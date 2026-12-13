.class Lcn/mhook/fragment/page/SandboxPage$7$7;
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

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SandboxPage$7;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 473
    iput-object p1, p0, Lcn/mhook/fragment/page/SandboxPage$7$7;->this$1:Lcn/mhook/fragment/page/SandboxPage$7;

    iput-object p2, p0, Lcn/mhook/fragment/page/SandboxPage$7$7;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 476
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7$7;->this$1:Lcn/mhook/fragment/page/SandboxPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5b89\u88c5\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/fragment/page/SandboxPage$7$7;->val$msg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$msetStatus(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;)V

    .line 477
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7$7;->this$1:Lcn/mhook/fragment/page/SandboxPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u9519\u8bef\uff1a\u5b89\u88c5\u5931\u8d25 - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/fragment/page/SandboxPage$7$7;->val$msg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mlogLine(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;)V

    .line 478
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7$7;->this$1:Lcn/mhook/fragment/page/SandboxPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mreset(Lcn/mhook/fragment/page/SandboxPage;)V

    return-void
.end method
