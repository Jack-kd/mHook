.class Lcn/mhook/activity/dump/DumpActivity$5$1;
.super Ljava/lang/Object;
.source "DumpActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/dump/DumpActivity$5;->onItemChildLongClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/dump/DumpActivity$5;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/dump/DumpActivity$5;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 144
    iput-object p1, p0, Lcn/mhook/activity/dump/DumpActivity$5$1;->this$1:Lcn/mhook/activity/dump/DumpActivity$5;

    iput-object p2, p0, Lcn/mhook/activity/dump/DumpActivity$5$1;->val$pkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 147
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcn/mhook/mData;->mDir:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lcn/mhook/activity/dump/DumpActivity$5$1;->val$pkg:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "/dump/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/tamsiree/rxkit/RxFileTool;->deleteDir(Ljava/lang/String;)Z

    .line 148
    iget-object p2, p0, Lcn/mhook/activity/dump/DumpActivity$5$1;->this$1:Lcn/mhook/activity/dump/DumpActivity$5;

    iget-object p2, p2, Lcn/mhook/activity/dump/DumpActivity$5;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    const-string v0, ""

    invoke-static {p2, v0}, Lcn/mhook/activity/dump/DumpActivity;->-$$Nest$minitList(Lcn/mhook/activity/dump/DumpActivity;Ljava/lang/String;)V

    .line 149
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
