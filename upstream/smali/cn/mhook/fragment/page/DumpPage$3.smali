.class Lcn/mhook/fragment/page/DumpPage$3;
.super Ljava/lang/Object;
.source "DumpPage.java"

# interfaces
.implements Lcom/chad/library/adapter/base/listener/OnItemChildClickListener;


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

    .line 110
    iput-object p1, p0, Lcn/mhook/fragment/page/DumpPage$3;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemChildClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 2

    if-ltz p3, :cond_7

    .line 113
    iget-object p1, p0, Lcn/mhook/fragment/page/DumpPage$3;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$fgetdatas(Lcn/mhook/fragment/page/DumpPage;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt p3, p1, :cond_0

    goto/16 :goto_3

    .line 116
    :cond_0
    iget-object p1, p0, Lcn/mhook/fragment/page/DumpPage$3;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$fgetdatas(Lcn/mhook/fragment/page/DumpPage;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/mhook/activity/selectapp/SelectAppItem;

    invoke-virtual {p1}, Lcn/mhook/activity/selectapp/SelectAppItem;->getPkg()Ljava/lang/String;

    move-result-object p1

    .line 117
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p3

    sget v0, Lcn/mhook/mhook/R$id;->item_dump_btn:I

    if-ne p3, v0, :cond_1

    .line 118
    iget-object p2, p0, Lcn/mhook/fragment/page/DumpPage$3;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {p2, p1}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$mdumpNow(Lcn/mhook/fragment/page/DumpPage;Ljava/lang/String;)V

    return-void

    .line 121
    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p3

    sget v0, Lcn/mhook/mhook/R$id;->item_dir_btn:I

    if-ne p3, v0, :cond_2

    .line 122
    iget-object p2, p0, Lcn/mhook/fragment/page/DumpPage$3;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {p2, p1}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$mopenDumpDir(Lcn/mhook/fragment/page/DumpPage;Ljava/lang/String;)V

    return-void

    .line 125
    :cond_2
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p2

    sget p3, Lcn/mhook/mhook/R$id;->item_zip_btn:I

    if-ne p2, p3, :cond_3

    .line 126
    iget-object p2, p0, Lcn/mhook/fragment/page/DumpPage$3;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {p2, p1}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$mexportZip(Lcn/mhook/fragment/page/DumpPage;Ljava/lang/String;)V

    return-void

    .line 129
    :cond_3
    invoke-static {p1}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$smisDumpOn(Ljava/lang/String;)Z

    move-result p2

    .line 130
    new-instance p3, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcn/mhook/fragment/page/DumpPage$3;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/DumpPage;)Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p3, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-eqz p2, :cond_4

    .line 131
    const-string/jumbo v0, "\u5173\u95ed\u52a8\u6001\u5206\u6790"

    goto :goto_0

    :cond_4
    const-string/jumbo v0, "\u5f00\u542f\u52a8\u6001\u5206\u6790"

    :goto_0
    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    if-eqz p2, :cond_5

    .line 132
    const-string/jumbo v0, "\u5173\u95ed\u540e\u5c06\u5220\u9664\u8be5\u5e94\u7528\u7684 dump \u5f00\u5173\u76ee\u5f55\uff08\u5df2\u52a8\u6001\u5206\u6790\u7684 dex \u4e5f\u4f1a\u88ab\u79fb\u9664\uff09"

    goto :goto_1

    .line 133
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u5f00\u542f\u540e\u91cd\u542f\u76ee\u6807\u5e94\u7528\u5373\u81ea\u52a8\u52a8\u6001\u5206\u6790\u3002\n\ndex \u6587\u4ef6\u4fdd\u5b58\u4f4d\u7f6e\uff1a\n/data/mHook/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/dump/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 132
    :goto_1
    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    const-string/jumbo v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    .line 134
    invoke-virtual {p3, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    if-eqz p2, :cond_6

    .line 135
    const-string/jumbo v0, "\u5173\u95ed"

    goto :goto_2

    :cond_6
    const-string/jumbo v0, "\u5f00\u542f"

    :goto_2
    new-instance v1, Lcn/mhook/fragment/page/DumpPage$3$1;

    invoke-direct {v1, p0, p1, p2}, Lcn/mhook/fragment/page/DumpPage$3$1;-><init>(Lcn/mhook/fragment/page/DumpPage$3;Ljava/lang/String;Z)V

    invoke-virtual {p3, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 148
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    :cond_7
    :goto_3
    return-void
.end method
