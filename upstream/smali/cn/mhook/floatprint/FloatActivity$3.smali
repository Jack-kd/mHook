.class Lcn/mhook/floatprint/FloatActivity$3;
.super Ljava/lang/Object;
.source "FloatActivity.java"

# interfaces
.implements Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;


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

    .line 109
    iput-object p1, p0, Lcn/mhook/floatprint/FloatActivity$3;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createdResult(ZLjava/lang/String;Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public dismiss()V
    .locals 2

    .line 124
    iget-object v0, p0, Lcn/mhook/floatprint/FloatActivity$3;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {v0}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fgethandler(Lcn/mhook/floatprint/FloatActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/floatprint/FloatActivity$3;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {v1}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fgettask(Lcn/mhook/floatprint/FloatActivity;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public drag(Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 0

    return-void
.end method

.method public dragEnd(Landroid/view/View;)V
    .locals 1

    const/4 p1, 0x0

    .line 137
    const-string v0, "print"

    invoke-static {p1, v0}, Lcom/lzf/easyfloat/EasyFloat;->appFloatDragEnable(ZLjava/lang/String;)V

    return-void
.end method

.method public hide(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public show(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public touchEvent(Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 0

    return-void
.end method
