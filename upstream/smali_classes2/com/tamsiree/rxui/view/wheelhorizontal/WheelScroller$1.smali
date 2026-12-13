.class Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "WheelScroller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;-><init>(Landroid/content/Context;Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$1;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 1

    .line 95
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$1;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->access$002(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;I)I

    .line 96
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$1;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->access$000(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;)I

    move-result v0

    float-to-int p3, p3

    float-to-int p4, p4

    invoke-virtual {p1, v0, p3, p4}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->scrollerFling(III)V

    .line 97
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$1;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    invoke-static {p1, p2}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->access$100(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;I)V

    const/4 p1, 0x1

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method
