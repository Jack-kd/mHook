.class Lcn/mhook/floatprint/FloatActivity$8;
.super Ljava/lang/Object;
.source "FloatActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/floatprint/FloatActivity;->initTabs(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/floatprint/FloatActivity;

.field final synthetic val$logPanel:Landroid/view/View;

.field final synthetic val$settingPanel:Landroid/view/View;

.field final synthetic val$tabDebug:Landroid/widget/TextView;

.field final synthetic val$tabOther:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcn/mhook/floatprint/FloatActivity;Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 195
    iput-object p1, p0, Lcn/mhook/floatprint/FloatActivity$8;->this$0:Lcn/mhook/floatprint/FloatActivity;

    iput-object p2, p0, Lcn/mhook/floatprint/FloatActivity$8;->val$logPanel:Landroid/view/View;

    iput-object p3, p0, Lcn/mhook/floatprint/FloatActivity$8;->val$settingPanel:Landroid/view/View;

    iput-object p4, p0, Lcn/mhook/floatprint/FloatActivity$8;->val$tabDebug:Landroid/widget/TextView;

    iput-object p5, p0, Lcn/mhook/floatprint/FloatActivity$8;->val$tabOther:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 198
    iget-object p1, p0, Lcn/mhook/floatprint/FloatActivity$8;->val$logPanel:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 199
    iget-object p1, p0, Lcn/mhook/floatprint/FloatActivity$8;->val$settingPanel:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 200
    iget-object p1, p0, Lcn/mhook/floatprint/FloatActivity$8;->val$tabDebug:Landroid/widget/TextView;

    const v0, -0x15a7f4

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 201
    iget-object p1, p0, Lcn/mhook/floatprint/FloatActivity$8;->val$tabOther:Landroid/widget/TextView;

    const v0, -0x7f000001

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method
