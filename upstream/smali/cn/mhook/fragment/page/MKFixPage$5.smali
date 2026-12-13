.class Lcn/mhook/fragment/page/MKFixPage$5;
.super Ljava/lang/Object;
.source "MKFixPage.java"

# interfaces
.implements Lcom/chad/library/adapter/base/listener/OnItemChildLongClickListener;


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

    .line 137
    iput-object p1, p0, Lcn/mhook/fragment/page/MKFixPage$5;->this$0:Lcn/mhook/fragment/page/MKFixPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemChildLongClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)Z
    .locals 1

    .line 140
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p2, p0, Lcn/mhook/fragment/page/MKFixPage$5;->this$0:Lcn/mhook/fragment/page/MKFixPage;

    invoke-static {p2}, Lcn/mhook/fragment/page/MKFixPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/MKFixPage;)Landroid/app/Activity;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo p2, "\u63d0\u793a"

    .line 141
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string/jumbo p2, "\u786e\u5b9a\u8981\u79fb\u9664\u8be5\u5e94\u7528\u5417\uff1f"

    .line 142
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string/jumbo p2, "\u53d6\u6d88"

    const/4 v0, 0x0

    .line 143
    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcn/mhook/fragment/page/MKFixPage$5$1;

    invoke-direct {p2, p0, p3}, Lcn/mhook/fragment/page/MKFixPage$5$1;-><init>(Lcn/mhook/fragment/page/MKFixPage$5;I)V

    .line 144
    const-string/jumbo p3, "\u786e\u5b9a"

    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 152
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    const/4 p1, 0x1

    return p1
.end method
