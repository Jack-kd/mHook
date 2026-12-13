.class Lcom/tamsiree/rxui/view/RxRulerWheelView$1;
.super Ljava/lang/Object;
.source "RxRulerWheelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/RxRulerWheelView;->selectIndex(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxRulerWheelView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxRulerWheelView;)V
    .locals 0

    .line 403
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView$1;->this$0:Lcom/tamsiree/rxui/view/RxRulerWheelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 406
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView$1;->this$0:Lcom/tamsiree/rxui/view/RxRulerWheelView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->access$000(Lcom/tamsiree/rxui/view/RxRulerWheelView;)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView$1;->this$0:Lcom/tamsiree/rxui/view/RxRulerWheelView;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->access$100(Lcom/tamsiree/rxui/view/RxRulerWheelView;)F

    move-result v2

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView$1;->this$0:Lcom/tamsiree/rxui/view/RxRulerWheelView;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->access$200(Lcom/tamsiree/rxui/view/RxRulerWheelView;)F

    move-result v2

    sub-float/2addr v1, v2

    float-to-int v1, v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->scrollTo(II)V

    .line 407
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView$1;->this$0:Lcom/tamsiree/rxui/view/RxRulerWheelView;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->invalidate()V

    .line 408
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView$1;->this$0:Lcom/tamsiree/rxui/view/RxRulerWheelView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->access$300(Lcom/tamsiree/rxui/view/RxRulerWheelView;)V

    return-void
.end method
