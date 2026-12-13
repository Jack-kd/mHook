.class public final Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;
.super Landroid/widget/FrameLayout;
.source "ParentFrameLayout.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout$OnLayoutListener;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000N\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0008\u0008\u0001\u0018\u00002\u00020\u0001:\u0001&B+\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0002\u0010\nJ\u0012\u0010\u0019\u001a\u00020\u000c2\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u0016J\u0012\u0010\u001c\u001a\u00020\u000c2\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001dH\u0016J0\u0010\u001e\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u000c2\u0006\u0010!\u001a\u00020\t2\u0006\u0010\"\u001a\u00020\t2\u0006\u0010#\u001a\u00020\t2\u0006\u0010$\u001a\u00020\tH\u0014J\u0012\u0010%\u001a\u00020\u000c2\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001dH\u0017R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u001c\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016\"\u0004\u0008\u0017\u0010\u0018\u00a8\u0006\'"
    }
    d2 = {
        "Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;",
        "Landroid/widget/FrameLayout;",
        "context",
        "Landroid/content/Context;",
        "config",
        "Lcom/lzf/easyfloat/data/FloatConfig;",
        "attrs",
        "Landroid/util/AttributeSet;",
        "defStyleAttr",
        "",
        "(Landroid/content/Context;Lcom/lzf/easyfloat/data/FloatConfig;Landroid/util/AttributeSet;I)V",
        "isCreated",
        "",
        "layoutListener",
        "Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout$OnLayoutListener;",
        "getLayoutListener",
        "()Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout$OnLayoutListener;",
        "setLayoutListener",
        "(Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout$OnLayoutListener;)V",
        "touchListener",
        "Lcom/lzf/easyfloat/interfaces/OnFloatTouchListener;",
        "getTouchListener",
        "()Lcom/lzf/easyfloat/interfaces/OnFloatTouchListener;",
        "setTouchListener",
        "(Lcom/lzf/easyfloat/interfaces/OnFloatTouchListener;)V",
        "dispatchKeyEventPreIme",
        "event",
        "Landroid/view/KeyEvent;",
        "onInterceptTouchEvent",
        "Landroid/view/MotionEvent;",
        "onLayout",
        "",
        "changed",
        "left",
        "top",
        "right",
        "bottom",
        "onTouchEvent",
        "OnLayoutListener",
        "easyfloat_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0xf
    }
.end annotation


# instance fields
.field private _$_findViewCache:Ljava/util/HashMap;

.field private final config:Lcom/lzf/easyfloat/data/FloatConfig;

.field private isCreated:Z

.field private layoutListener:Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout$OnLayoutListener;

.field private touchListener:Lcom/lzf/easyfloat/interfaces/OnFloatTouchListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/lzf/easyfloat/data/FloatConfig;Landroid/util/AttributeSet;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "config"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    invoke-direct {p0, p1, p3, p4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object p2, p0, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lcom/lzf/easyfloat/data/FloatConfig;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_0

    const/4 p3, 0x0

    .line 22
    move-object p6, p3

    check-cast p6, Landroid/util/AttributeSet;

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    const/4 p4, 0x0

    .line 23
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;-><init>(Landroid/content/Context;Lcom/lzf/easyfloat/data/FloatConfig;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .locals 1

    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->_$_findViewCache:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_0
    return-void
.end method

.method public _$_findCachedViewById(I)Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->_$_findViewCache:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->_$_findViewCache:Ljava/util/HashMap;

    :cond_0
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method public dispatchKeyEventPreIme(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 61
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/data/FloatConfig;->getHasEditText()Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 62
    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->INSTANCE:Lcom/lzf/easyfloat/widget/appfloat/FloatManager;

    iget-object v1, p0, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/data/FloatConfig;->getFloatTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->getTag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/lzf/easyfloat/utils/InputMethodUtils;->closedInputMethod(Ljava/lang/String;)Lkotlin/Unit;

    .line 64
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEventPreIme(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public final getLayoutListener()Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout$OnLayoutListener;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->layoutListener:Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout$OnLayoutListener;

    return-object v0
.end method

.method public final getTouchListener()Lcom/lzf/easyfloat/interfaces/OnFloatTouchListener;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->touchListener:Lcom/lzf/easyfloat/interfaces/OnFloatTouchListener;

    return-object v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 45
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->touchListener:Lcom/lzf/easyfloat/interfaces/OnFloatTouchListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/lzf/easyfloat/interfaces/OnFloatTouchListener;->onTouch(Landroid/view/MotionEvent;)V

    .line 48
    :cond_0
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/data/FloatConfig;->isDrag()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 36
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    move-object p1, p0

    .line 38
    iget-boolean p2, p1, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->isCreated:Z

    if-nez p2, :cond_0

    const/4 p2, 0x1

    .line 39
    iput-boolean p2, p1, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->isCreated:Z

    .line 40
    iget-object p2, p1, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->layoutListener:Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout$OnLayoutListener;

    if-eqz p2, :cond_0

    invoke-interface {p2}, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout$OnLayoutListener;->onLayout()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 53
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->touchListener:Lcom/lzf/easyfloat/interfaces/OnFloatTouchListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/lzf/easyfloat/interfaces/OnFloatTouchListener;->onTouch(Landroid/view/MotionEvent;)V

    .line 54
    :cond_0
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/data/FloatConfig;->isDrag()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public final setLayoutListener(Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout$OnLayoutListener;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->layoutListener:Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout$OnLayoutListener;

    return-void
.end method

.method public final setTouchListener(Lcom/lzf/easyfloat/interfaces/OnFloatTouchListener;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;->touchListener:Lcom/lzf/easyfloat/interfaces/OnFloatTouchListener;

    return-void
.end method
