.class Lcn/mhook/floatprint/FloatActivity$10;
.super Ljava/lang/Object;
.source "FloatActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/floatprint/FloatActivity;->initDragAndResize(Landroid/view/View;)V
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

    .line 217
    iput-object p1, p0, Lcn/mhook/floatprint/FloatActivity$10;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 220
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 221
    const-string p2, "print"

    invoke-static {p1, p2}, Lcom/lzf/easyfloat/EasyFloat;->appFloatDragEnable(ZLjava/lang/String;)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
