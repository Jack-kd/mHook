.class Lcn/mhook/fragment/page/CloudRegisterPage$7$2;
.super Ljava/lang/Object;
.source "CloudRegisterPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudRegisterPage$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/CloudRegisterPage$7;

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudRegisterPage$7;Ljava/lang/Exception;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 272
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7$2;->this$1:Lcn/mhook/fragment/page/CloudRegisterPage$7;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7$2;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 275
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7$2;->this$1:Lcn/mhook/fragment/page/CloudRegisterPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudRegisterPage$7;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/CloudRegisterPage;->-$$Nest$msetBusy(Lcn/mhook/fragment/page/CloudRegisterPage;Z)V

    .line 276
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7$2;->this$1:Lcn/mhook/fragment/page/CloudRegisterPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudRegisterPage$7;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7$2;->val$e:Ljava/lang/Exception;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/CloudRegisterPage;->-$$Nest$mmsg(Lcn/mhook/fragment/page/CloudRegisterPage;Ljava/lang/String;)V

    return-void
.end method
