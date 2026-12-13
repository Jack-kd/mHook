.class Lcn/mhook/fragment/page/StressPage$9$2;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/StressPage$9;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/StressPage$9;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/StressPage$9;)V
    .locals 0

    .line 524
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage$9$2;->this$1:Lcn/mhook/fragment/page/StressPage$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 527
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage$9$2;->this$1:Lcn/mhook/fragment/page/StressPage$9;

    iget-object p1, p1, Lcn/mhook/fragment/page/StressPage$9;->this$0:Lcn/mhook/fragment/page/StressPage;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fputauthorized(Lcn/mhook/fragment/page/StressPage;Z)V

    .line 528
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage$9$2;->this$1:Lcn/mhook/fragment/page/StressPage$9;

    iget-object p1, p1, Lcn/mhook/fragment/page/StressPage$9;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$mupdateSignRow(Lcn/mhook/fragment/page/StressPage;)V

    .line 529
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage$9$2;->this$1:Lcn/mhook/fragment/page/StressPage$9;

    iget-object p1, p1, Lcn/mhook/fragment/page/StressPage$9;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$mupdateSubmit(Lcn/mhook/fragment/page/StressPage;)V

    .line 530
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage$9$2;->this$1:Lcn/mhook/fragment/page/StressPage$9;

    iget-object p1, p1, Lcn/mhook/fragment/page/StressPage$9;->val$d:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 531
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage$9$2;->this$1:Lcn/mhook/fragment/page/StressPage$9;

    iget-object p1, p1, Lcn/mhook/fragment/page/StressPage$9;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$msubmit(Lcn/mhook/fragment/page/StressPage;)V

    return-void
.end method
