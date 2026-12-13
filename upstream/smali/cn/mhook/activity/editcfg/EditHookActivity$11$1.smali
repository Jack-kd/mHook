.class Lcn/mhook/activity/editcfg/EditHookActivity$11$1;
.super Ljava/lang/Object;
.source "EditHookActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/editcfg/EditHookActivity$11;->onLongClick(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/editcfg/EditHookActivity$11;


# direct methods
.method constructor <init>(Lcn/mhook/activity/editcfg/EditHookActivity$11;)V
    .locals 0

    .line 364
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$11$1;->this$1:Lcn/mhook/activity/editcfg/EditHookActivity$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 367
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$11$1;->this$1:Lcn/mhook/activity/editcfg/EditHookActivity$11;

    iget-object p2, p2, Lcn/mhook/activity/editcfg/EditHookActivity$11;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object p2, p2, Lcn/mhook/activity/editcfg/EditHookActivity;->hookList:Ljava/util/List;

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$11$1;->this$1:Lcn/mhook/activity/editcfg/EditHookActivity$11;

    iget-object v0, v0, Lcn/mhook/activity/editcfg/EditHookActivity$11;->val$row:Landroid/widget/LinearLayout;

    invoke-interface {p2, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 368
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$11$1;->this$1:Lcn/mhook/activity/editcfg/EditHookActivity$11;

    iget-object p2, p2, Lcn/mhook/activity/editcfg/EditHookActivity$11;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object p2, p2, Lcn/mhook/activity/editcfg/EditHookActivity;->hookContainer:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$11$1;->this$1:Lcn/mhook/activity/editcfg/EditHookActivity$11;

    iget-object v0, v0, Lcn/mhook/activity/editcfg/EditHookActivity$11;->val$row:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 369
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
