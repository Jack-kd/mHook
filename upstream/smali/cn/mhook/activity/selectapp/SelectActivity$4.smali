.class Lcn/mhook/activity/selectapp/SelectActivity$4;
.super Ljava/lang/Object;
.source "SelectActivity.java"

# interfaces
.implements Lcom/chad/library/adapter/base/listener/OnItemChildClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/selectapp/SelectActivity;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/selectapp/SelectActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/selectapp/SelectActivity;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcn/mhook/activity/selectapp/SelectActivity$4;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemChildClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    if-ltz p3, :cond_2

    .line 83
    iget-object p1, p0, Lcn/mhook/activity/selectapp/SelectActivity$4;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    invoke-static {p1}, Lcn/mhook/activity/selectapp/SelectActivity;->-$$Nest$fgetdatas(Lcn/mhook/activity/selectapp/SelectActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt p3, p1, :cond_0

    goto :goto_0

    .line 84
    :cond_0
    iget-object p1, p0, Lcn/mhook/activity/selectapp/SelectActivity$4;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    invoke-static {p1}, Lcn/mhook/activity/selectapp/SelectActivity;->-$$Nest$fgetdatas(Lcn/mhook/activity/selectapp/SelectActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/mhook/activity/selectapp/SelectAppItem;

    .line 85
    invoke-virtual {p1}, Lcn/mhook/activity/selectapp/SelectAppItem;->isHeader()Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    .line 86
    :cond_1
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 87
    const-string p3, "pkg"

    invoke-virtual {p1}, Lcn/mhook/activity/selectapp/SelectAppItem;->getPkg()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 88
    iget-object p1, p0, Lcn/mhook/activity/selectapp/SelectActivity$4;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    const/4 p3, -0x1

    invoke-virtual {p1, p3, p2}, Lcn/mhook/activity/selectapp/SelectActivity;->setResult(ILandroid/content/Intent;)V

    .line 89
    iget-object p1, p0, Lcn/mhook/activity/selectapp/SelectActivity$4;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    invoke-virtual {p1}, Lcn/mhook/activity/selectapp/SelectActivity;->finish()V

    :cond_2
    :goto_0
    return-void
.end method
