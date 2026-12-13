.class Lcn/mhook/activity/editcfg/EditHookActivity$4;
.super Ljava/lang/Object;
.source "EditHookActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/editcfg/EditHookActivity;->initForm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/editcfg/EditHookActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/editcfg/EditHookActivity;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$4;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 92
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 93
    const-string v0, "appType"

    const-string v1, "all"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$4;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    const-class v1, Lcn/mhook/activity/selectapp/SelectActivity;

    const/16 v2, 0x2330

    invoke-static {v0, v1, p1, v2}, Lcom/tamsiree/rxkit/RxActivityTool;->skipActivityForResult(Landroid/app/Activity;Ljava/lang/Class;Landroid/os/Bundle;I)V

    return-void
.end method
