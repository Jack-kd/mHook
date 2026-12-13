.class Lcn/mhook/activity/dump/DumpActivity$5;
.super Ljava/lang/Object;
.source "DumpActivity.java"

# interfaces
.implements Lcom/chad/library/adapter/base/listener/OnItemChildLongClickListener;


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

    .line 136
    iput-object p1, p0, Lcn/mhook/activity/dump/DumpActivity$5;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemChildLongClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)Z
    .locals 1

    .line 139
    iget-object p1, p0, Lcn/mhook/activity/dump/DumpActivity$5;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    invoke-static {p1}, Lcn/mhook/activity/dump/DumpActivity;->-$$Nest$fgetdatas(Lcn/mhook/activity/dump/DumpActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/mhook/activity/selectapp/SelectAppItem;

    invoke-virtual {p1}, Lcn/mhook/activity/selectapp/SelectAppItem;->getPkg()Ljava/lang/String;

    move-result-object p1

    .line 140
    new-instance p2, Landroid/app/AlertDialog$Builder;

    iget-object p3, p0, Lcn/mhook/activity/dump/DumpActivity$5;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    invoke-direct {p2, p3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo p3, "\u63d0\u793a"

    .line 141
    invoke-virtual {p2, p3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string/jumbo p3, "\u786e\u5b9a\u8981\u79fb\u9664\u8be5\u5e94\u7528\u5417\uff1f"

    .line 142
    invoke-virtual {p2, p3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string/jumbo p3, "\u53d6\u6d88"

    const/4 v0, 0x0

    .line 143
    invoke-virtual {p2, p3, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance p3, Lcn/mhook/activity/dump/DumpActivity$5$1;

    invoke-direct {p3, p0, p1}, Lcn/mhook/activity/dump/DumpActivity$5$1;-><init>(Lcn/mhook/activity/dump/DumpActivity$5;Ljava/lang/String;)V

    .line 144
    const-string/jumbo p1, "\u786e\u5b9a"

    invoke-virtual {p2, p1, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 152
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    const/4 p1, 0x1

    return p1
.end method
