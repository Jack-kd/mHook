.class Lcn/mhook/fragment/page/SoDumpPage$4$2;
.super Ljava/lang/Object;
.source "SoDumpPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SoDumpPage$4;->onProgress(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/SoDumpPage$4;

.field final synthetic val$done:I

.field final synthetic val$total:I


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SoDumpPage$4;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 163
    iput-object p1, p0, Lcn/mhook/fragment/page/SoDumpPage$4$2;->this$1:Lcn/mhook/fragment/page/SoDumpPage$4;

    iput p2, p0, Lcn/mhook/fragment/page/SoDumpPage$4$2;->val$total:I

    iput p3, p0, Lcn/mhook/fragment/page/SoDumpPage$4$2;->val$done:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 166
    iget v0, p0, Lcn/mhook/fragment/page/SoDumpPage$4$2;->val$total:I

    if-lez v0, :cond_0

    .line 167
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage$4$2;->this$1:Lcn/mhook/fragment/page/SoDumpPage$4;

    iget-object v0, v0, Lcn/mhook/fragment/page/SoDumpPage$4;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$fgetpb(Lcn/mhook/fragment/page/SoDumpPage;)Landroid/widget/ProgressBar;

    move-result-object v0

    iget v1, p0, Lcn/mhook/fragment/page/SoDumpPage$4$2;->val$done:I

    const/16 v2, 0x64

    mul-int/2addr v1, v2

    iget v3, p0, Lcn/mhook/fragment/page/SoDumpPage$4$2;->val$total:I

    div-int/2addr v1, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_0
    return-void
.end method
