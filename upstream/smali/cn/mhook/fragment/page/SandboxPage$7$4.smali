.class Lcn/mhook/fragment/page/SandboxPage$7$4;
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


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SandboxPage$7;)V
    .locals 0

    .line 435
    iput-object p1, p0, Lcn/mhook/fragment/page/SandboxPage$7$4;->this$1:Lcn/mhook/fragment/page/SandboxPage$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 438
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7$4;->this$1:Lcn/mhook/fragment/page/SandboxPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    const-string/jumbo v1, "\u5df2\u53d6\u6d88\uff08\u672a\u5c1d\u8bd5\u6c99\u7bb1\u8131\u58f3\uff09"

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mlogLine(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;)V

    .line 439
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7$4;->this$1:Lcn/mhook/fragment/page/SandboxPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mreset(Lcn/mhook/fragment/page/SandboxPage;)V

    return-void
.end method
