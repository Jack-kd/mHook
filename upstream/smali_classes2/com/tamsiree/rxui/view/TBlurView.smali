.class public final Lcom/tamsiree/rxui/view/TBlurView;
.super Landroidx/appcompat/widget/AppCompatImageView;
.source "TBlurView.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000N\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\n\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\u0018\u00002\u00020\u0001B\u000f\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004B\u0019\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0002\u0010\u0007B!\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0002\u0010\nJ\u0008\u0010!\u001a\u00020\"H\u0002J\u001a\u0010#\u001a\u00020$2\u0006\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0002J\u000e\u0010%\u001a\u00020$2\u0006\u0010&\u001a\u00020\tJ\u0008\u0010\'\u001a\u00020$H\u0002R\u001e\u0010\u000b\u001a\u00020\u000c8\u0006@\u0006X\u0087\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010R\u001a\u0010\u0011\u001a\u00020\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\"\u0004\u0008\u0014\u0010\u0015R\u001a\u0010\u0016\u001a\u00020\u0017X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019\"\u0004\u0008\u001a\u0010\u001bR\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0003X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020 X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006("
    }
    d2 = {
        "Lcom/tamsiree/rxui/view/TBlurView;",
        "Landroidx/appcompat/widget/AppCompatImageView;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "attrs",
        "Landroid/util/AttributeSet;",
        "(Landroid/content/Context;Landroid/util/AttributeSet;)V",
        "defStyleAttr",
        "",
        "(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
        "blurRadius",
        "",
        "getBlurRadius",
        "()F",
        "setBlurRadius",
        "(F)V",
        "blurSrc",
        "getBlurSrc",
        "()I",
        "setBlurSrc",
        "(I)V",
        "delayTime",
        "",
        "getDelayTime",
        "()J",
        "setDelayTime",
        "(J)V",
        "mBlurRunnable",
        "Ljava/lang/Runnable;",
        "mContext",
        "mImageView",
        "Landroid/widget/ImageView;",
        "generateBlurImage",
        "Landroid/graphics/Bitmap;",
        "initView",
        "",
        "notifyChange",
        "resId",
        "setBlurImage",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private _$_findViewCache:Ljava/util/HashMap;

.field private blurRadius:F

.field private blurSrc:I

.field private delayTime:J

.field private mBlurRunnable:Ljava/lang/Runnable;

.field private mContext:Landroid/content/Context;

.field private mImageView:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x41700000    # 15.0f

    .line 32
    iput v0, p0, Lcom/tamsiree/rxui/view/TBlurView;->blurRadius:F

    const-wide/16 v0, 0xc8

    .line 40
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/TBlurView;->delayTime:J

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/TBlurView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/high16 v0, 0x41700000    # 15.0f

    .line 32
    iput v0, p0, Lcom/tamsiree/rxui/view/TBlurView;->blurRadius:F

    const-wide/16 v0, 0xc8

    .line 40
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/TBlurView;->delayTime:J

    .line 48
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/TBlurView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/high16 p3, 0x41700000    # 15.0f

    .line 32
    iput p3, p0, Lcom/tamsiree/rxui/view/TBlurView;->blurRadius:F

    const-wide/16 v0, 0xc8

    .line 40
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/TBlurView;->delayTime:J

    .line 52
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/TBlurView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public static final synthetic access$setBlurImage(Lcom/tamsiree/rxui/view/TBlurView;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/TBlurView;->setBlurImage()V

    return-void
.end method

.method private final generateBlurImage()Landroid/graphics/Bitmap;
    .locals 3

    .line 86
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TBlurView;->mContext:Landroid/content/Context;

    const-string v1, "mContext"

    if-nez v0, :cond_0

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v2, p0, Lcom/tamsiree/rxui/view/TBlurView;->blurSrc:I

    invoke-static {v0, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 87
    iget-object v2, p0, Lcom/tamsiree/rxui/view/TBlurView;->mContext:Landroid/content/Context;

    if-nez v2, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_1
    const-string v1, "bitmap"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    iget v1, p0, Lcom/tamsiree/rxui/view/TBlurView;->blurRadius:F

    invoke-static {v2, v0, v1}, Lcom/tamsiree/rxkit/TBlurTool;->getBlurBitmap(Landroid/content/Context;Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method private final initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 56
    iput-object p1, p0, Lcom/tamsiree/rxui/view/TBlurView;->mContext:Landroid/content/Context;

    .line 57
    move-object v0, p0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/TBlurView;->mImageView:Landroid/widget/ImageView;

    .line 58
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 60
    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->TBlurView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 63
    :try_start_0
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TBlurView_blurSrc:I

    sget v0, Lcom/tamsiree/rxui/R$drawable;->icon_placeholder:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/TBlurView;->blurSrc:I

    .line 64
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TBlurView_blurRadius:I

    const/16 v0, 0xf

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lcom/tamsiree/rxui/view/TBlurView;->blurRadius:F

    .line 65
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TBlurView_blurDelayTime:I

    const/16 v0, 0xc8

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    int-to-long v0, p2

    iput-wide v0, p0, Lcom/tamsiree/rxui/view/TBlurView;->delayTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 68
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 70
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/TBlurView;->isInEditMode()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 71
    iget-object p1, p0, Lcom/tamsiree/rxui/view/TBlurView;->mContext:Landroid/content/Context;

    if-nez p1, :cond_0

    const-string p2, "mContext"

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget p2, p0, Lcom/tamsiree/rxui/view/TBlurView;->blurSrc:I

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 72
    iget-object p2, p0, Lcom/tamsiree/rxui/view/TBlurView;->mImageView:Landroid/widget/ImageView;

    if-nez p2, :cond_1

    const-string v0, "mImageView"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_1
    const-string v0, "bitmap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lcom/tamsiree/rxui/view/TBlurView;->blurRadius:F

    float-to-int v0, v0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/tamsiree/rxkit/TBlurTool;->stackBlur(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void

    .line 74
    :cond_2
    iget p1, p0, Lcom/tamsiree/rxui/view/TBlurView;->blurSrc:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/TBlurView;->notifyChange(I)V

    return-void

    :catchall_0
    move-exception p2

    .line 68
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw p2
.end method

.method private final setBlurImage()V
    .locals 2

    .line 91
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TBlurView;->mImageView:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    const-string v1, "mImageView"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/TBlurView;->generateBlurImage()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxAnimationTool;->startSwitchBackgroundAnim(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    return-void
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .locals 1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/TBlurView;->_$_findViewCache:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_0
    return-void
.end method

.method public _$_findCachedViewById(I)Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcom/tamsiree/rxui/view/TBlurView;->_$_findViewCache:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/TBlurView;->_$_findViewCache:Ljava/util/HashMap;

    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TBlurView;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/TBlurView;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method public final getBlurRadius()F
    .locals 1

    .line 32
    iget v0, p0, Lcom/tamsiree/rxui/view/TBlurView;->blurRadius:F

    return v0
.end method

.method public final getBlurSrc()I
    .locals 1

    .line 35
    iget v0, p0, Lcom/tamsiree/rxui/view/TBlurView;->blurSrc:I

    return v0
.end method

.method public final getDelayTime()J
    .locals 2

    .line 40
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/TBlurView;->delayTime:J

    return-wide v0
.end method

.method public final notifyChange(I)V
    .locals 2

    .line 79
    iput p1, p0, Lcom/tamsiree/rxui/view/TBlurView;->blurSrc:I

    .line 80
    iget-object p1, p0, Lcom/tamsiree/rxui/view/TBlurView;->mBlurRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/TBlurView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 81
    new-instance p1, Lcom/tamsiree/rxui/view/TBlurView$notifyChange$1;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/TBlurView$notifyChange$1;-><init>(Lcom/tamsiree/rxui/view/TBlurView;)V

    check-cast p1, Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/TBlurView;->mBlurRunnable:Ljava/lang/Runnable;

    .line 82
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/TBlurView;->delayTime:J

    invoke-virtual {p0, p1, v0, v1}, Lcom/tamsiree/rxui/view/TBlurView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final setBlurRadius(F)V
    .locals 0

    .line 32
    iput p1, p0, Lcom/tamsiree/rxui/view/TBlurView;->blurRadius:F

    return-void
.end method

.method public final setBlurSrc(I)V
    .locals 0

    .line 35
    iput p1, p0, Lcom/tamsiree/rxui/view/TBlurView;->blurSrc:I

    return-void
.end method

.method public final setDelayTime(J)V
    .locals 0

    .line 40
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/TBlurView;->delayTime:J

    return-void
.end method
