.class Lcn/mhook/fragment/page/SoDumpPage$1;
.super Ljava/lang/Object;
.source "SoDumpPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SoDumpPage;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/SoDumpPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SoDumpPage;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcn/mhook/fragment/page/SoDumpPage$1;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 89
    iget-object p1, p0, Lcn/mhook/fragment/page/SoDumpPage$1;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$fgetrunning(Lcn/mhook/fragment/page/SoDumpPage;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 92
    :cond_0
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 93
    const-string v0, "appType"

    const-string v1, "all"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage$1;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SoDumpPage;)Landroid/app/Activity;

    move-result-object v0

    const-class v1, Lcn/mhook/activity/selectapp/SelectActivity;

    const/16 v2, 0x2332

    invoke-static {v0, v1, p1, v2}, Lcom/tamsiree/rxkit/RxActivityTool;->skipActivityForResult(Landroid/app/Activity;Ljava/lang/Class;Landroid/os/Bundle;I)V

    return-void
.end method
