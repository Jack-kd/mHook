.class Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;
.super Ljava/lang/Object;
.source "AbstractWheel.java"

# interfaces
.implements Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->initData(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinished()V
    .locals 2

    .line 183
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    iget-boolean v0, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mIsScrollingPerformed:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 184
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->notifyScrollingListenersAboutEnd()V

    .line 185
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    iput-boolean v1, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mIsScrollingPerformed:Z

    .line 186
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->onScrollFinished()V

    .line 190
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    iput v1, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScrollingOffset:I

    .line 191
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->invalidate()V

    return-void
.end method

.method public onJustify()V
    .locals 3

    .line 196
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    iget v0, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScrollingOffset:I

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 197
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    iget-object v0, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScroller:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    iget v1, v1, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScrollingOffset:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->scroll(II)V

    :cond_0
    return-void
.end method

.method public onScroll(I)V
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->access$000(Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;I)V

    .line 171
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getBaseDimension()I

    move-result p1

    .line 172
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    iget v0, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScrollingOffset:I

    if-le v0, p1, :cond_0

    .line 173
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    iput p1, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScrollingOffset:I

    .line 174
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    iget-object p1, p1, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScroller:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->stopScrolling()V

    return-void

    .line 175
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    iget v0, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScrollingOffset:I

    neg-int p1, p1

    if-ge v0, p1, :cond_1

    .line 176
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    iput p1, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScrollingOffset:I

    .line 177
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    iget-object p1, p1, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mScroller:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->stopScrolling()V

    :cond_1
    return-void
.end method

.method public onStarted()V
    .locals 2

    .line 150
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mIsScrollingPerformed:Z

    .line 151
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->notifyScrollingListenersAboutStart()V

    .line 152
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->onScrollStarted()V

    return-void
.end method

.method public onTouch()V
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->onScrollTouched()V

    return-void
.end method

.method public onTouchUp()V
    .locals 1

    .line 162
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    iget-boolean v0, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->mIsScrollingPerformed:Z

    if-nez v0, :cond_0

    .line 163
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->onScrollTouchedUp()V

    :cond_0
    return-void
.end method
