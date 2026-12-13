.class Lcn/mhook/activity/editcfg/EditHookActivity$3;
.super Ljava/lang/Object;
.source "EditHookActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/editcfg/EditHookActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 60
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$3;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 63
    iget-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$3;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcn/mhook/activity/editcfg/EditHookActivity;->-$$Nest$fputedit(Lcn/mhook/activity/editcfg/EditHookActivity;Landroid/view/View;)V

    .line 64
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 65
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$3;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    const-class v1, Lcn/mhook/activity/editcfg/EditSetReturn;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 66
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$3;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcn/mhook/activity/editcfg/EditHookActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
