.class Lcn/mhook/fragment/page/DumpPage$4;
.super Ljava/lang/Object;
.source "DumpPage.java"

# interfaces
.implements Lcom/chad/library/adapter/base/listener/OnItemChildLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/DumpPage;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/DumpPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/DumpPage;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lcn/mhook/fragment/page/DumpPage$4;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemChildLongClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)Z
    .locals 1

    if-ltz p3, :cond_1

    .line 154
    iget-object p1, p0, Lcn/mhook/fragment/page/DumpPage$4;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$fgetdatas(Lcn/mhook/fragment/page/DumpPage;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt p3, p1, :cond_0

    goto :goto_0

    .line 157
    :cond_0
    iget-object p1, p0, Lcn/mhook/fragment/page/DumpPage$4;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$fgetdatas(Lcn/mhook/fragment/page/DumpPage;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/mhook/activity/selectapp/SelectAppItem;

    invoke-virtual {p1}, Lcn/mhook/activity/selectapp/SelectAppItem;->getPkg()Ljava/lang/String;

    move-result-object p1

    .line 158
    new-instance p2, Landroid/app/AlertDialog$Builder;

    iget-object p3, p0, Lcn/mhook/fragment/page/DumpPage$4;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {p3}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/DumpPage;)Landroid/app/Activity;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo p3, "\u63d0\u793a"

    .line 159
    invoke-virtual {p2, p3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string/jumbo p3, "\u786e\u5b9a\u8981\u79fb\u9664\u8be5\u5e94\u7528\u5417\uff1f"

    .line 160
    invoke-virtual {p2, p3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string/jumbo p3, "\u53d6\u6d88"

    const/4 v0, 0x0

    .line 161
    invoke-virtual {p2, p3, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance p3, Lcn/mhook/fragment/page/DumpPage$4$1;

    invoke-direct {p3, p0, p1}, Lcn/mhook/fragment/page/DumpPage$4$1;-><init>(Lcn/mhook/fragment/page/DumpPage$4;Ljava/lang/String;)V

    .line 162
    const-string/jumbo p1, "\u786e\u5b9a"

    invoke-virtual {p2, p1, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 170
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method
