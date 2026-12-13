.class Lcn/mhook/fragment/page/AppXWPage$4;
.super Ljava/lang/Object;
.source "AppXWPage.java"

# interfaces
.implements Lcom/chad/library/adapter/base/listener/OnItemChildClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/AppXWPage;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/AppXWPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/AppXWPage;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcn/mhook/fragment/page/AppXWPage$4;->this$0:Lcn/mhook/fragment/page/AppXWPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemChildClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 110
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 111
    iget-object p2, p0, Lcn/mhook/fragment/page/AppXWPage$4;->this$0:Lcn/mhook/fragment/page/AppXWPage;

    invoke-static {p2}, Lcn/mhook/fragment/page/AppXWPage;->-$$Nest$fgetdatas(Lcn/mhook/fragment/page/AppXWPage;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcn/mhook/activity/selectapp/SelectAppItem;

    invoke-virtual {p2}, Lcn/mhook/activity/selectapp/SelectAppItem;->getPkg()Ljava/lang/String;

    move-result-object p2

    const-string p3, "pkg"

    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    iget-object p2, p0, Lcn/mhook/fragment/page/AppXWPage$4;->this$0:Lcn/mhook/fragment/page/AppXWPage;

    invoke-static {p2}, Lcn/mhook/fragment/page/AppXWPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/AppXWPage;)Landroid/app/Activity;

    move-result-object p2

    const-class p3, Lcn/mhook/activity/appxw/AppSetCfg;

    invoke-static {p2, p3, p1}, Lcom/tamsiree/rxkit/RxActivityTool;->skipActivity(Landroid/content/Context;Ljava/lang/Class;Landroid/os/Bundle;)V

    return-void
.end method
