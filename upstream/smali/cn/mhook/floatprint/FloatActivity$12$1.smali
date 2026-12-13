.class Lcn/mhook/floatprint/FloatActivity$12$1;
.super Ljava/lang/Object;
.source "FloatActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/floatprint/FloatActivity$12;->invoke(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/floatprint/FloatActivity$12;


# direct methods
.method constructor <init>(Lcn/mhook/floatprint/FloatActivity$12;)V
    .locals 0

    .line 284
    iput-object p1, p0, Lcn/mhook/floatprint/FloatActivity$12$1;->this$1:Lcn/mhook/floatprint/FloatActivity$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 287
    iget-object p1, p0, Lcn/mhook/floatprint/FloatActivity$12$1;->this$1:Lcn/mhook/floatprint/FloatActivity$12;

    iget-object p1, p1, Lcn/mhook/floatprint/FloatActivity$12;->this$0:Lcn/mhook/floatprint/FloatActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fputcanshow(Lcn/mhook/floatprint/FloatActivity;Z)V

    .line 288
    const-string p1, "print"

    invoke-static {p1}, Lcom/lzf/easyfloat/EasyFloat;->showAppFloat(Ljava/lang/String;)Lkotlin/Unit;

    .line 289
    const-string p1, "icon"

    invoke-static {p1}, Lcom/lzf/easyfloat/EasyFloat;->hideAppFloat(Ljava/lang/String;)Lkotlin/Unit;

    return-void
.end method
