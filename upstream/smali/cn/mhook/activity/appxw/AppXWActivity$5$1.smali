.class Lcn/mhook/activity/appxw/AppXWActivity$5$1;
.super Ljava/lang/Object;
.source "AppXWActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/appxw/AppXWActivity$5;->onItemChildLongClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/appxw/AppXWActivity$5;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcn/mhook/activity/appxw/AppXWActivity$5;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 99
    iput-object p1, p0, Lcn/mhook/activity/appxw/AppXWActivity$5$1;->this$1:Lcn/mhook/activity/appxw/AppXWActivity$5;

    iput p2, p0, Lcn/mhook/activity/appxw/AppXWActivity$5$1;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 102
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcn/mhook/mData;->mDir:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lcn/mhook/activity/appxw/AppXWActivity$5$1;->this$1:Lcn/mhook/activity/appxw/AppXWActivity$5;

    iget-object v0, v0, Lcn/mhook/activity/appxw/AppXWActivity$5;->this$0:Lcn/mhook/activity/appxw/AppXWActivity;

    invoke-static {v0}, Lcn/mhook/activity/appxw/AppXWActivity;->-$$Nest$fgetdatas(Lcn/mhook/activity/appxw/AppXWActivity;)Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lcn/mhook/activity/appxw/AppXWActivity$5$1;->val$position:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/mhook/activity/selectapp/SelectAppItem;

    invoke-virtual {v0}, Lcn/mhook/activity/selectapp/SelectAppItem;->getPkg()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "/Setting.json"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 103
    invoke-static {p2}, Lcom/tamsiree/rxkit/RxFileTool;->deleteFile(Ljava/lang/String;)Z

    .line 104
    iget-object p2, p0, Lcn/mhook/activity/appxw/AppXWActivity$5$1;->this$1:Lcn/mhook/activity/appxw/AppXWActivity$5;

    iget-object p2, p2, Lcn/mhook/activity/appxw/AppXWActivity$5;->this$0:Lcn/mhook/activity/appxw/AppXWActivity;

    const-string v0, ""

    invoke-static {p2, v0}, Lcn/mhook/activity/appxw/AppXWActivity;->-$$Nest$minitList(Lcn/mhook/activity/appxw/AppXWActivity;Ljava/lang/String;)V

    .line 105
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
