.class Lcn/mhook/fragment/page/MKFixPage$4;
.super Ljava/lang/Object;
.source "MKFixPage.java"

# interfaces
.implements Lcom/chad/library/adapter/base/listener/OnItemChildClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/MKFixPage;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/MKFixPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/MKFixPage;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lcn/mhook/fragment/page/MKFixPage$4;->this$0:Lcn/mhook/fragment/page/MKFixPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemChildClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 5

    const/4 p1, 0x4

    .line 115
    new-array p2, p1, [Ljava/lang/String;

    const-string/jumbo v0, "\u6a21\u5f0f\u4e00"

    const/4 v1, 0x0

    aput-object v0, p2, v1

    const-string/jumbo v0, "\u6a21\u5f0f\u4e8c"

    const/4 v2, 0x1

    aput-object v0, p2, v2

    const-string/jumbo v0, "\u6a21\u5f0f\u4e09"

    const/4 v3, 0x2

    aput-object v0, p2, v3

    const-string/jumbo v0, "\u6a21\u5f0f\u56db"

    const/4 v4, 0x3

    aput-object v0, p2, v4

    .line 116
    new-array p1, p1, [Ljava/lang/String;

    const-string v0, "dex\u76f4\u63a5\u52a0\u8f7d\u70ed\u4fee\u590d"

    aput-object v0, p1, v1

    const-string v0, "dex\u9884\u4f18\u5316\u52a0\u8f7d\u70ed\u4fee\u590d"

    aput-object v0, p1, v2

    const-string v0, "dex\u5408\u5e76\u70ed\u4fee\u590d(\u63a8\u8350\u666e\u901a\u5e94\u7528)"

    aput-object v0, p1, v3

    const-string v0, "AutoJS\u811a\u672c\u8986\u76d6\u70ed\u4fee\u590d(js/snapshot/project.json\uff0c\u9002\u5408AutoJS\u6253\u5305\u5e94\u7528\u6539\u811a\u672c)"

    aput-object v0, p1, v4

    .line 122
    iget-object v0, p0, Lcn/mhook/fragment/page/MKFixPage$4;->this$0:Lcn/mhook/fragment/page/MKFixPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/MKFixPage;->-$$Nest$fgetdatas(Lcn/mhook/fragment/page/MKFixPage;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcn/mhook/activity/selectapp/SelectAppItem;

    invoke-virtual {p3}, Lcn/mhook/activity/selectapp/SelectAppItem;->getPkg()Ljava/lang/String;

    move-result-object p3

    .line 123
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcn/mhook/fragment/page/MKFixPage$4;->this$0:Lcn/mhook/fragment/page/MKFixPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/MKFixPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/MKFixPage;)Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v1, "\u9009\u62e9\u4fee\u590d\u6a21\u5f0f"

    .line 124
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 125
    invoke-static {p3}, Lcn/mhook/activity/mkfix/MK;->getCheck(Ljava/lang/String;)I

    move-result v1

    new-instance v2, Lcn/mhook/fragment/page/MKFixPage$4$1;

    invoke-direct {v2, p0, p3, p2, p1}, Lcn/mhook/fragment/page/MKFixPage$4$1;-><init>(Lcn/mhook/fragment/page/MKFixPage$4;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    invoke-virtual {v0, p2, v1, v2}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string/jumbo p2, "\u53d6\u6d88"

    const/4 p3, 0x0

    .line 133
    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 134
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
