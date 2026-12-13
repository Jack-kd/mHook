.class Lcn/mhook/fragment/page/StressPage$7;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/StressPage;->renderTiers()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/StressPage;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/StressPage;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 350
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage$7;->this$0:Lcn/mhook/fragment/page/StressPage;

    iput p2, p0, Lcn/mhook/fragment/page/StressPage$7;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 353
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage$7;->this$0:Lcn/mhook/fragment/page/StressPage;

    iget v0, p0, Lcn/mhook/fragment/page/StressPage$7;->val$idx:I

    invoke-static {p1, v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fputtierIndex(Lcn/mhook/fragment/page/StressPage;I)V

    .line 354
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage$7;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$mrenderTiers(Lcn/mhook/fragment/page/StressPage;)V

    return-void
.end method
