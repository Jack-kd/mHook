.class Lcn/mhook/fragment/page/ForumPage$1$1;
.super Ljava/lang/Object;
.source "ForumPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/ForumPage$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/ForumPage$1;

.field final synthetic val$t:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/ForumPage$1;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 151
    iput-object p1, p0, Lcn/mhook/fragment/page/ForumPage$1$1;->this$1:Lcn/mhook/fragment/page/ForumPage$1;

    iput-object p2, p0, Lcn/mhook/fragment/page/ForumPage$1$1;->val$t:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 154
    iget-object v0, p0, Lcn/mhook/fragment/page/ForumPage$1$1;->this$1:Lcn/mhook/fragment/page/ForumPage$1;

    iget-object v0, v0, Lcn/mhook/fragment/page/ForumPage$1;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$fgetdestroyed(Lcn/mhook/fragment/page/ForumPage;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 157
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/ForumPage$1$1;->this$1:Lcn/mhook/fragment/page/ForumPage$1;

    iget-object v0, v0, Lcn/mhook/fragment/page/ForumPage$1;->this$0:Lcn/mhook/fragment/page/ForumPage;

    iget-object v1, p0, Lcn/mhook/fragment/page/ForumPage$1$1;->val$t:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$mapplyCookie(Lcn/mhook/fragment/page/ForumPage;Ljava/lang/String;)V

    .line 158
    iget-object v0, p0, Lcn/mhook/fragment/page/ForumPage$1$1;->this$1:Lcn/mhook/fragment/page/ForumPage$1;

    iget-object v0, v0, Lcn/mhook/fragment/page/ForumPage$1;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$mload(Lcn/mhook/fragment/page/ForumPage;)V

    return-void
.end method
