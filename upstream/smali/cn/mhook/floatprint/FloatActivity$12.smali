.class Lcn/mhook/floatprint/FloatActivity$12;
.super Ljava/lang/Object;
.source "FloatActivity.java"

# interfaces
.implements Lcom/lzf/easyfloat/interfaces/OnInvokeView;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/floatprint/FloatActivity;->initIcon()V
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

    .line 281
    iput-object p1, p0, Lcn/mhook/floatprint/FloatActivity$12;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Landroid/view/View;)V
    .locals 1

    .line 284
    sget v0, Lcn/mhook/mhook/R$id;->fd:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/floatprint/FloatActivity$12$1;

    invoke-direct {v0, p0}, Lcn/mhook/floatprint/FloatActivity$12$1;-><init>(Lcn/mhook/floatprint/FloatActivity$12;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
