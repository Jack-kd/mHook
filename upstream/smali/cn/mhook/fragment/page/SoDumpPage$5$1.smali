.class Lcn/mhook/fragment/page/SoDumpPage$5$1;
.super Ljava/lang/Object;
.source "SoDumpPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SoDumpPage$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/SoDumpPage$5;

.field final synthetic val$r:Lcn/mhook/sodump/SoDumpRunner$Outcome;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SoDumpPage$5;Lcn/mhook/sodump/SoDumpRunner$Outcome;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 184
    iput-object p1, p0, Lcn/mhook/fragment/page/SoDumpPage$5$1;->this$1:Lcn/mhook/fragment/page/SoDumpPage$5;

    iput-object p2, p0, Lcn/mhook/fragment/page/SoDumpPage$5$1;->val$r:Lcn/mhook/sodump/SoDumpRunner$Outcome;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 187
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage$5$1;->this$1:Lcn/mhook/fragment/page/SoDumpPage$5;

    iget-object v0, v0, Lcn/mhook/fragment/page/SoDumpPage$5;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$fgetpb(Lcn/mhook/fragment/page/SoDumpPage;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 188
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage$5$1;->this$1:Lcn/mhook/fragment/page/SoDumpPage$5;

    iget-object v0, v0, Lcn/mhook/fragment/page/SoDumpPage$5;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$fgettvStatus(Lcn/mhook/fragment/page/SoDumpPage;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5b8c\u6210\uff1aSO "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/fragment/page/SoDumpPage$5$1;->val$r:Lcn/mhook/sodump/SoDumpRunner$Outcome;

    iget v2, v2, Lcn/mhook/sodump/SoDumpRunner$Outcome;->soCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a\uff0cdex "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/fragment/page/SoDumpPage$5$1;->val$r:Lcn/mhook/sodump/SoDumpRunner$Outcome;

    iget v2, v2, Lcn/mhook/sodump/SoDumpRunner$Outcome;->dexCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a \u2192 Download/mhook_dump/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/fragment/page/SoDumpPage$5$1;->val$r:Lcn/mhook/sodump/SoDumpRunner$Outcome;

    iget-object v2, v2, Lcn/mhook/sodump/SoDumpRunner$Outcome;->zip:Ljava/io/File;

    .line 189
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 188
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 190
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage$5$1;->this$1:Lcn/mhook/fragment/page/SoDumpPage$5;

    iget-object v0, v0, Lcn/mhook/fragment/page/SoDumpPage$5;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SoDumpPage;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5df2\u4fdd\u5b58\u5230 Download/mhook_dump/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/fragment/page/SoDumpPage$5$1;->val$r:Lcn/mhook/sodump/SoDumpRunner$Outcome;

    iget-object v2, v2, Lcn/mhook/sodump/SoDumpRunner$Outcome;->zip:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 191
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage$5$1;->this$1:Lcn/mhook/fragment/page/SoDumpPage$5;

    invoke-static {v0}, Lcn/mhook/fragment/page/SoDumpPage$5;->-$$Nest$mfinish(Lcn/mhook/fragment/page/SoDumpPage$5;)V

    return-void
.end method
