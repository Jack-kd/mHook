.class Lcn/mhook/floatprint/FloatActivity$2;
.super Ljava/lang/Object;
.source "FloatActivity.java"

# interfaces
.implements Lcom/lzf/easyfloat/interfaces/OnInvokeView;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/floatprint/FloatActivity;->showFloat()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/floatprint/FloatActivity;


# direct methods
.method constructor <init>(Lcn/mhook/floatprint/FloatActivity;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcn/mhook/floatprint/FloatActivity$2;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Landroid/view/View;)V
    .locals 2

    .line 81
    iget-object v0, p0, Lcn/mhook/floatprint/FloatActivity$2;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {v0, p1}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$minitLogPanel(Lcn/mhook/floatprint/FloatActivity;Landroid/view/View;)V

    .line 82
    iget-object v0, p0, Lcn/mhook/floatprint/FloatActivity$2;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {v0, p1}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$minitTabs(Lcn/mhook/floatprint/FloatActivity;Landroid/view/View;)V

    .line 83
    iget-object v0, p0, Lcn/mhook/floatprint/FloatActivity$2;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {v0, p1}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$minitDragAndResize(Lcn/mhook/floatprint/FloatActivity;Landroid/view/View;)V

    .line 85
    sget v0, Lcn/mhook/mhook/R$id;->reduce:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/floatprint/FloatActivity$2$1;

    invoke-direct {v1, p0}, Lcn/mhook/floatprint/FloatActivity$2$1;-><init>(Lcn/mhook/floatprint/FloatActivity$2;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 93
    sget v0, Lcn/mhook/mhook/R$id;->closeFloat:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/floatprint/FloatActivity$2$2;

    invoke-direct {v0, p0}, Lcn/mhook/floatprint/FloatActivity$2$2;-><init>(Lcn/mhook/floatprint/FloatActivity$2;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
