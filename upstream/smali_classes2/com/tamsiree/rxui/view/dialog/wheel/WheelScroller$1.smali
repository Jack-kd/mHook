.class Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "WheelScroller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;)V
    .locals 0

    .line 141
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 9

    .line 151
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->access$002(Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;I)I

    .line 154
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->access$100(Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;)Landroid/widget/Scroller;

    move-result-object v0

    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->access$000(Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;)I

    move-result v2

    neg-float p1, p4

    float-to-int v4, p1

    const v7, -0x7fffffff

    const v8, 0x7fffffff

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v8}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    .line 155
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-static {p1, p2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->access$200(Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;I)V

    const/4 p1, 0x1

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method
