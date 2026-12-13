.class Lcn/mhook/floatprint/FloatActivity$5;
.super Ljava/lang/Object;
.source "FloatActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/floatprint/FloatActivity;->initLogPanel(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/floatprint/FloatActivity;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcn/mhook/floatprint/FloatActivity;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 162
    iput-object p1, p0, Lcn/mhook/floatprint/FloatActivity$5;->this$0:Lcn/mhook/floatprint/FloatActivity;

    iput-object p2, p0, Lcn/mhook/floatprint/FloatActivity$5;->val$view:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 165
    iget-object p1, p0, Lcn/mhook/floatprint/FloatActivity$5;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {p1}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fgetstop(Lcn/mhook/floatprint/FloatActivity;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p1, v0}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fputstop(Lcn/mhook/floatprint/FloatActivity;Ljava/lang/Boolean;)V

    .line 166
    iget-object p1, p0, Lcn/mhook/floatprint/FloatActivity$5;->val$view:Landroid/view/View;

    sget v0, Lcn/mhook/mhook/R$id;->stop:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object v0, p0, Lcn/mhook/floatprint/FloatActivity$5;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {v0}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fgetstop(Lcn/mhook/floatprint/FloatActivity;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string/jumbo v0, "\u7ee7\u7eed"

    goto :goto_0

    :cond_0
    const-string/jumbo v0, "\u6682\u505c"

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
