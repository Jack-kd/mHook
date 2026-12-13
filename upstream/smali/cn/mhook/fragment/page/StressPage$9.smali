.class Lcn/mhook/fragment/page/StressPage$9;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/StressPage;->openTerms()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/StressPage;

.field final synthetic val$d:Landroid/app/AlertDialog;

.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$need:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/StressPage;Landroid/app/AlertDialog;Landroid/widget/EditText;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 505
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage$9;->this$0:Lcn/mhook/fragment/page/StressPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/StressPage$9;->val$d:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcn/mhook/fragment/page/StressPage$9;->val$input:Landroid/widget/EditText;

    iput-object p4, p0, Lcn/mhook/fragment/page/StressPage$9;->val$need:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .locals 2

    .line 508
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage$9;->val$d:Landroid/app/AlertDialog;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    const/4 v0, 0x0

    .line 509
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 510
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$9;->val$input:Landroid/widget/EditText;

    new-instance v1, Lcn/mhook/fragment/page/StressPage$9$1;

    invoke-direct {v1, p0, p1}, Lcn/mhook/fragment/page/StressPage$9$1;-><init>(Lcn/mhook/fragment/page/StressPage$9;Landroid/widget/Button;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 524
    new-instance v0, Lcn/mhook/fragment/page/StressPage$9$2;

    invoke-direct {v0, p0}, Lcn/mhook/fragment/page/StressPage$9$2;-><init>(Lcn/mhook/fragment/page/StressPage$9;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
