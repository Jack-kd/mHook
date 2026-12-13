.class Lcn/mhook/activity/MainActivity$16;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/MainActivity;->showMoreMenu(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/MainActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/MainActivity;)V
    .locals 0

    .line 751
    iput-object p1, p0, Lcn/mhook/activity/MainActivity$16;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 4

    .line 754
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const/4 v0, 0x3

    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 765
    :cond_0
    iget-object p1, p0, Lcn/mhook/activity/MainActivity$16;->this$0:Lcn/mhook/activity/MainActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v2, p0, Lcn/mhook/activity/MainActivity$16;->this$0:Lcn/mhook/activity/MainActivity;

    const-class v3, Lcn/mhook/activity/DonateActivity;

    invoke-direct {v0, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcn/mhook/activity/MainActivity;->startActivity(Landroid/content/Intent;)V

    return v1

    .line 762
    :cond_1
    iget-object p1, p0, Lcn/mhook/activity/MainActivity$16;->this$0:Lcn/mhook/activity/MainActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v2, p0, Lcn/mhook/activity/MainActivity$16;->this$0:Lcn/mhook/activity/MainActivity;

    const-class v3, Lcn/mhook/activity/ThanksActivity;

    invoke-direct {v0, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcn/mhook/activity/MainActivity;->startActivity(Landroid/content/Intent;)V

    return v1

    .line 759
    :cond_2
    iget-object p1, p0, Lcn/mhook/activity/MainActivity$16;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-static {p1, v1}, Lcn/mhook/update/UpdateManager;->checkAndShow(Landroid/app/Activity;Z)V

    return v1

    .line 756
    :cond_3
    iget-object p1, p0, Lcn/mhook/activity/MainActivity$16;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-static {p1, v0, v1}, Lcn/mhook/activity/MainActivity;->-$$Nest$mshowPage(Lcn/mhook/activity/MainActivity;IZ)V

    return v1
.end method
