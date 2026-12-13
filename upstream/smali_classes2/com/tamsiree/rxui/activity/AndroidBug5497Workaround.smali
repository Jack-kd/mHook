.class public final Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;
.super Ljava/lang/Object;
.source "AndroidBug5497Workaround.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0018\u0000 \u00122\u00020\u0001:\u0001\u0012B\u000f\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010\u000f\u001a\u00020\u0006H\u0002J\u0008\u0010\u0010\u001a\u00020\u0011H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;",
        "",
        "activity",
        "Landroid/app/Activity;",
        "(Landroid/app/Activity;)V",
        "contentHeight",
        "",
        "frameLayoutParams",
        "Landroid/widget/FrameLayout$LayoutParams;",
        "isfirst",
        "",
        "mChildOfContent",
        "Landroid/view/View;",
        "statusBarHeight",
        "usableHeightPrevious",
        "computeUsableHeight",
        "possiblyResizeChildOfContent",
        "",
        "Companion",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final Companion:Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround$Companion;


# instance fields
.field private final activity:Landroid/app/Activity;

.field private contentHeight:I

.field private final frameLayoutParams:Landroid/widget/FrameLayout$LayoutParams;

.field private isfirst:Z

.field private final mChildOfContent:Landroid/view/View;

.field private final statusBarHeight:I

.field private usableHeightPrevious:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->Companion:Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround$Companion;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .locals 4

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 18
    iput-boolean v0, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->isfirst:Z

    .line 62
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 63
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->statusBarHeight:I

    .line 64
    iput-object p1, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->activity:Landroid/app/Activity;

    const v0, 0x1020002

    .line 65
    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    check-cast p1, Landroid/widget/FrameLayout;

    const/4 v0, 0x0

    .line 66
    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "content.getChildAt(0)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->mChildOfContent:Landroid/view/View;

    .line 69
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround$1;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround$1;-><init>(Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;)V

    check-cast v1, Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 76
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_0

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    iput-object p1, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->frameLayoutParams:Landroid/widget/FrameLayout$LayoutParams;

    return-void

    :cond_0
    new-instance p1, Lkotlin/TypeCastException;

    const-string v0, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-direct {p1, v0}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 65
    :cond_1
    new-instance p1, Lkotlin/TypeCastException;

    const-string v0, "null cannot be cast to non-null type android.widget.FrameLayout"

    invoke-direct {p1, v0}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public synthetic constructor <init>(Landroid/app/Activity;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;-><init>(Landroid/app/Activity;)V

    return-void
.end method

.method public static final synthetic access$getContentHeight$p(Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;)I
    .locals 0

    .line 13
    iget p0, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->contentHeight:I

    return p0
.end method

.method public static final synthetic access$getIsfirst$p(Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;)Z
    .locals 0

    .line 13
    iget-boolean p0, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->isfirst:Z

    return p0
.end method

.method public static final synthetic access$getMChildOfContent$p(Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;)Landroid/view/View;
    .locals 0

    .line 13
    iget-object p0, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->mChildOfContent:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$possiblyResizeChildOfContent(Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->possiblyResizeChildOfContent()V

    return-void
.end method

.method public static final synthetic access$setContentHeight$p(Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;I)V
    .locals 0

    .line 13
    iput p1, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->contentHeight:I

    return-void
.end method

.method public static final synthetic access$setIsfirst$p(Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;Z)V
    .locals 0

    .line 13
    iput-boolean p1, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->isfirst:Z

    return-void
.end method

.method private final computeUsableHeight()I
    .locals 2

    .line 49
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 50
    iget-object v1, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->mChildOfContent:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 51
    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    iget v0, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, v0

    return v1
.end method

.method private final possiblyResizeChildOfContent()V
    .locals 4

    .line 24
    invoke-direct {p0}, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->computeUsableHeight()I

    move-result v0

    .line 27
    iget v1, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->usableHeightPrevious:I

    if-eq v0, v1, :cond_1

    .line 29
    iget-object v1, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->mChildOfContent:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    const-string v2, "mChildOfContent.rootView"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    sub-int v2, v1, v0

    .line 31
    div-int/lit8 v3, v1, 0x4

    if-le v2, v3, :cond_0

    .line 34
    iget-object v3, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->frameLayoutParams:Landroid/widget/FrameLayout$LayoutParams;

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->statusBarHeight:I

    add-int/2addr v1, v2

    iput v1, v3, Landroid/widget/FrameLayout$LayoutParams;->height:I

    goto :goto_0

    .line 36
    :cond_0
    iget-object v1, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->frameLayoutParams:Landroid/widget/FrameLayout$LayoutParams;

    iget v2, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->contentHeight:I

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 38
    :goto_0
    iget-object v1, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->mChildOfContent:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->requestLayout()V

    .line 39
    iput v0, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->usableHeightPrevious:I

    :cond_1
    return-void
.end method
