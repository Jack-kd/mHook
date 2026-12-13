.class Lcn/mhook/fragment/page/StressPage$8;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/StressPage;->updateSubmit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/StressPage;

.field final synthetic val$canTap:Z


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/StressPage;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 424
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage$8;->this$0:Lcn/mhook/fragment/page/StressPage;

    iput-boolean p2, p0, Lcn/mhook/fragment/page/StressPage$8;->val$canTap:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 427
    iget-boolean p1, p0, Lcn/mhook/fragment/page/StressPage$8;->val$canTap:Z

    if-nez p1, :cond_0

    return-void

    .line 430
    :cond_0
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage$8;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetauthorized(Lcn/mhook/fragment/page/StressPage;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 431
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage$8;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$mopenTerms(Lcn/mhook/fragment/page/StressPage;)V

    return-void

    .line 433
    :cond_1
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage$8;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$msubmit(Lcn/mhook/fragment/page/StressPage;)V

    return-void
.end method
