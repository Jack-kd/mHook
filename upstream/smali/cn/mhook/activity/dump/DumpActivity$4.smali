.class Lcn/mhook/activity/dump/DumpActivity$4;
.super Ljava/lang/Object;
.source "DumpActivity.java"

# interfaces
.implements Lcom/chad/library/adapter/base/listener/OnItemChildClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/dump/DumpActivity;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/dump/DumpActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/dump/DumpActivity;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcn/mhook/activity/dump/DumpActivity$4;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemChildClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 2

    .line 102
    iget-object p1, p0, Lcn/mhook/activity/dump/DumpActivity$4;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    invoke-static {p1}, Lcn/mhook/activity/dump/DumpActivity;->-$$Nest$fgetdatas(Lcn/mhook/activity/dump/DumpActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/mhook/activity/selectapp/SelectAppItem;

    invoke-virtual {p1}, Lcn/mhook/activity/selectapp/SelectAppItem;->getPkg()Ljava/lang/String;

    move-result-object p1

    .line 103
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p3

    sget v0, Lcn/mhook/mhook/R$id;->item_dump_btn:I

    if-ne p3, v0, :cond_0

    .line 104
    iget-object p2, p0, Lcn/mhook/activity/dump/DumpActivity$4;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    invoke-static {p2, p1}, Lcn/mhook/activity/dump/DumpActivity;->-$$Nest$mdumpNow(Lcn/mhook/activity/dump/DumpActivity;Ljava/lang/String;)V

    return-void

    .line 107
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p3

    sget v0, Lcn/mhook/mhook/R$id;->item_dir_btn:I

    if-ne p3, v0, :cond_1

    .line 108
    iget-object p2, p0, Lcn/mhook/activity/dump/DumpActivity$4;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    invoke-static {p2, p1}, Lcn/mhook/activity/dump/DumpActivity;->-$$Nest$mopenDumpDir(Lcn/mhook/activity/dump/DumpActivity;Ljava/lang/String;)V

    return-void

    .line 111
    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p2

    sget p3, Lcn/mhook/mhook/R$id;->item_zip_btn:I

    if-ne p2, p3, :cond_2

    .line 112
    iget-object p2, p0, Lcn/mhook/activity/dump/DumpActivity$4;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    invoke-static {p2, p1}, Lcn/mhook/activity/dump/DumpActivity;->-$$Nest$mexportZip(Lcn/mhook/activity/dump/DumpActivity;Ljava/lang/String;)V

    return-void

    .line 115
    :cond_2
    invoke-static {p1}, Lcn/mhook/activity/dump/DumpActivity;->-$$Nest$smisDumpOn(Ljava/lang/String;)Z

    move-result p2

    .line 116
    new-instance p3, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcn/mhook/activity/dump/DumpActivity$4;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    invoke-direct {p3, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-eqz p2, :cond_3

    .line 117
    const-string/jumbo v0, "\u5173\u95ed\u52a8\u6001\u5206\u6790"

    goto :goto_0

    :cond_3
    const-string/jumbo v0, "\u5f00\u542f\u52a8\u6001\u5206\u6790"

    :goto_0
    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    if-eqz p2, :cond_4

    .line 118
    const-string/jumbo v0, "\u5173\u95ed\u540e\u5c06\u5220\u9664\u8be5\u5e94\u7528\u7684 dump \u5f00\u5173\u76ee\u5f55\uff08\u5df2\u52a8\u6001\u5206\u6790\u7684 dex \u4e5f\u4f1a\u88ab\u79fb\u9664\uff09"

    goto :goto_1

    .line 119
    :cond_4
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

    .line 118
    :goto_1
    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    const-string/jumbo v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    .line 120
    invoke-virtual {p3, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    if-eqz p2, :cond_5

    .line 121
    const-string/jumbo v0, "\u5173\u95ed"

    goto :goto_2

    :cond_5
    const-string/jumbo v0, "\u5f00\u542f"

    :goto_2
    new-instance v1, Lcn/mhook/activity/dump/DumpActivity$4$1;

    invoke-direct {v1, p0, p1, p2}, Lcn/mhook/activity/dump/DumpActivity$4$1;-><init>(Lcn/mhook/activity/dump/DumpActivity$4;Ljava/lang/String;Z)V

    invoke-virtual {p3, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 133
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
