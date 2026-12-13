.class Lcn/mhook/fragment/page/DumpPage$4$1;
.super Ljava/lang/Object;
.source "DumpPage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/DumpPage$4;->onItemChildLongClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/DumpPage$4;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/DumpPage$4;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 162
    iput-object p1, p0, Lcn/mhook/fragment/page/DumpPage$4$1;->this$1:Lcn/mhook/fragment/page/DumpPage$4;

    iput-object p2, p0, Lcn/mhook/fragment/page/DumpPage$4$1;->val$pkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 165
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcn/mhook/mData;->mDir:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lcn/mhook/fragment/page/DumpPage$4$1;->val$pkg:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "/dump/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/tamsiree/rxkit/RxFileTool;->deleteDir(Ljava/lang/String;)Z

    .line 166
    iget-object p2, p0, Lcn/mhook/fragment/page/DumpPage$4$1;->this$1:Lcn/mhook/fragment/page/DumpPage$4;

    iget-object p2, p2, Lcn/mhook/fragment/page/DumpPage$4;->this$0:Lcn/mhook/fragment/page/DumpPage;

    const-string v0, ""

    invoke-static {p2, v0}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$minitList(Lcn/mhook/fragment/page/DumpPage;Ljava/lang/String;)V

    .line 167
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
