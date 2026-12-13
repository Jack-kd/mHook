.class Lcn/mhook/fragment/page/SandboxPage$7$11;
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

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SandboxPage$7;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 519
    iput-object p1, p0, Lcn/mhook/fragment/page/SandboxPage$7$11;->this$1:Lcn/mhook/fragment/page/SandboxPage$7;

    iput-object p2, p0, Lcn/mhook/fragment/page/SandboxPage$7$11;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 522
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7$11;->this$1:Lcn/mhook/fragment/page/SandboxPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7$11;->val$t:Ljava/lang/Throwable;

    invoke-static {v1}, Lcn/mhook/npatch/Err;->brief(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$msetStatus(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;)V

    .line 523
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7$11;->this$1:Lcn/mhook/fragment/page/SandboxPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7$11;->val$t:Ljava/lang/Throwable;

    invoke-static {v1}, Lcn/mhook/npatch/Err;->brief(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mlogLine(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;)V

    .line 524
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7$11;->this$1:Lcn/mhook/fragment/page/SandboxPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mreset(Lcn/mhook/fragment/page/SandboxPage;)V

    return-void
.end method
