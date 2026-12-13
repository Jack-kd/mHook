.class Lcn/mhook/fragment/page/CloudAccountPage$10$1$2;
.super Ljava/lang/Object;
.source "CloudAccountPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudAccountPage$10$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcn/mhook/fragment/page/CloudAccountPage$10$1;

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudAccountPage$10$1;Ljava/lang/Exception;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 364
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$10$1$2;->this$2:Lcn/mhook/fragment/page/CloudAccountPage$10$1;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudAccountPage$10$1$2;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 367
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$10$1$2;->this$2:Lcn/mhook/fragment/page/CloudAccountPage$10$1;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$10$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudAccountPage$10;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage$10$1$2;->this$2:Lcn/mhook/fragment/page/CloudAccountPage$10$1;

    iget-object v1, v1, Lcn/mhook/fragment/page/CloudAccountPage$10$1;->this$1:Lcn/mhook/fragment/page/CloudAccountPage$10;

    iget-object v1, v1, Lcn/mhook/fragment/page/CloudAccountPage$10;->val$tvPwdMsg:Landroid/widget/TextView;

    iget-object v2, p0, Lcn/mhook/fragment/page/CloudAccountPage$10$1$2;->val$e:Ljava/lang/Exception;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$mpwdMsg(Lcn/mhook/fragment/page/CloudAccountPage;Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method
