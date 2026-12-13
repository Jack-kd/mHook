.class Lcn/mhook/activity/SelectApp$2;
.super Ljava/lang/Object;
.source "SelectApp.java"

# interfaces
.implements Lcom/chad/library/adapter/base/listener/OnItemChildClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SelectApp;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/SelectApp;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SelectApp;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcn/mhook/activity/SelectApp$2;->this$0:Lcn/mhook/activity/SelectApp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemChildClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 77
    iget-object p1, p0, Lcn/mhook/activity/SelectApp$2;->this$0:Lcn/mhook/activity/SelectApp;

    invoke-static {p1}, Lcn/mhook/activity/SelectApp;->-$$Nest$fgetdatas(Lcn/mhook/activity/SelectApp;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcn/mhook/activity/SelectAppItem;

    invoke-virtual {p2}, Lcn/mhook/activity/SelectAppItem;->getAppPkg()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcn/mhook/activity/SelectApp;->-$$Nest$fputpkg(Lcn/mhook/activity/SelectApp;Ljava/lang/String;)V

    .line 78
    iget-object p1, p0, Lcn/mhook/activity/SelectApp$2;->this$0:Lcn/mhook/activity/SelectApp;

    invoke-virtual {p1}, Lcn/mhook/activity/SelectApp;->dismiss()V

    return-void
.end method
