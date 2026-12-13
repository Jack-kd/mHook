.class Lcn/mhook/floatprint/FloatActivity$2$1;
.super Ljava/lang/Object;
.source "FloatActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/floatprint/FloatActivity$2;->invoke(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/floatprint/FloatActivity$2;


# direct methods
.method constructor <init>(Lcn/mhook/floatprint/FloatActivity$2;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcn/mhook/floatprint/FloatActivity$2$1;->this$1:Lcn/mhook/floatprint/FloatActivity$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 88
    iget-object p1, p0, Lcn/mhook/floatprint/FloatActivity$2$1;->this$1:Lcn/mhook/floatprint/FloatActivity$2;

    iget-object p1, p1, Lcn/mhook/floatprint/FloatActivity$2;->this$0:Lcn/mhook/floatprint/FloatActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fputcanshow(Lcn/mhook/floatprint/FloatActivity;Z)V

    .line 89
    const-string p1, "print"

    invoke-static {p1}, Lcom/lzf/easyfloat/EasyFloat;->hideAppFloat(Ljava/lang/String;)Lkotlin/Unit;

    .line 90
    iget-object p1, p0, Lcn/mhook/floatprint/FloatActivity$2$1;->this$1:Lcn/mhook/floatprint/FloatActivity$2;

    iget-object p1, p1, Lcn/mhook/floatprint/FloatActivity$2;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {p1}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$minitIcon(Lcn/mhook/floatprint/FloatActivity;)V

    return-void
.end method
