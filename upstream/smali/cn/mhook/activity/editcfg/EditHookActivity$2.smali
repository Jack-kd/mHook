.class Lcn/mhook/activity/editcfg/EditHookActivity$2;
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

    .line 54
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$2;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 57
    iget-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$2;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    invoke-static {p1}, Lcn/mhook/activity/editcfg/EditHookActivity;->-$$Nest$msaveCfg(Lcn/mhook/activity/editcfg/EditHookActivity;)V

    return-void
.end method
