.class public abstract Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;
.super Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;
.source "AbstractWheelView.java"


# static fields
.field protected static final DEF_ITEMS_DIMMED_ALPHA:I = 0x32

.field protected static final DEF_ITEM_OFFSET_PERCENT:I = 0xa

.field protected static final DEF_ITEM_PADDING:I = 0xa

.field protected static final DEF_SELECTION_DIVIDER_ACTIVE_ALPHA:I = 0x46

.field protected static final DEF_SELECTION_DIVIDER_DIMMED_ALPHA:I = 0x46

.field protected static final DEF_SELECTION_DIVIDER_SIZE:I = 0x2

.field protected static final PROPERTY_SELECTOR_PAINT_COEFF:Ljava/lang/String; = "selectorPaintCoeff"

.field protected static final PROPERTY_SEPARATORS_PAINT_ALPHA:Ljava/lang/String; = "separatorsPaintAlpha"

.field private static itemID:I = -0x1


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field protected mDimSelectorWheelAnimator:Landroid/animation/Animator;

.field protected mDimSeparatorsAnimator:Landroid/animation/Animator;

.field protected mItemOffsetPercent:I

.field protected mItemsDimmedAlpha:I

.field protected mItemsPadding:I

.field protected mSelectionDivider:Landroid/graphics/drawable/Drawable;

.field protected mSelectionDividerActiveAlpha:I

.field protected mSelectionDividerDimmedAlpha:I

.field protected mSelectorWheelPaint:Landroid/graphics/Paint;

.field protected mSeparatorsBitmap:Landroid/graphics/Bitmap;

.field protected mSeparatorsPaint:Landroid/graphics/Paint;

.field protected mSpinBitmap:Landroid/graphics/Bitmap;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 127
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 28
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-class p2, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;

    .line 29
    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " #"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget p2, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->itemID:I

    add-int/lit8 p2, p2, 0x1

    sput p2, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->itemID:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method private fadeSelectorWheel(J)V
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mDimSelectorWheelAnimator:Landroid/animation/Animator;

    invoke-virtual {v0, p1, p2}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 242
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mDimSelectorWheelAnimator:Landroid/animation/Animator;

    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    return-void
.end method

.method private lightSeparators(J)V
    .locals 1

    .line 251
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mDimSeparatorsAnimator:Landroid/animation/Animator;

    invoke-virtual {v0, p1, p2}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 252
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mDimSeparatorsAnimator:Landroid/animation/Animator;

    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    return-void
.end method


# virtual methods
.method protected abstract drawItems(Landroid/graphics/Canvas;)V
.end method

.method protected initAttributes(Landroid/util/AttributeSet;I)V
    .locals 3

    .line 138
    invoke-super {p0, p1, p2}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->initAttributes(Landroid/util/AttributeSet;I)V

    .line 140
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/tamsiree/rxui/R$styleable;->AbstractWheelView:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 141
    sget p2, Lcom/tamsiree/rxui/R$styleable;->AbstractWheelView_itemsDimmedAlpha:I

    const/16 v0, 0x32

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mItemsDimmedAlpha:I

    .line 142
    sget p2, Lcom/tamsiree/rxui/R$styleable;->AbstractWheelView_selectionDividerActiveAlpha:I

    const/16 v0, 0x46

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mSelectionDividerActiveAlpha:I

    .line 143
    sget p2, Lcom/tamsiree/rxui/R$styleable;->AbstractWheelView_selectionDividerDimmedAlpha:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mSelectionDividerDimmedAlpha:I

    .line 144
    sget p2, Lcom/tamsiree/rxui/R$styleable;->AbstractWheelView_itemOffsetPercent:I

    const/16 v0, 0xa

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mItemOffsetPercent:I

    .line 145
    sget p2, Lcom/tamsiree/rxui/R$styleable;->AbstractWheelView_itemsPadding:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mItemsPadding:I

    .line 146
    sget p2, Lcom/tamsiree/rxui/R$styleable;->AbstractWheelView_selectionDivider:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    .line 147
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method protected initData(Landroid/content/Context;)V
    .locals 2

    .line 152
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->initData(Landroid/content/Context;)V

    const/4 p1, 0x2

    .line 155
    new-array p1, p1, [F

    fill-array-data p1, :array_0

    const-string v0, "selectorPaintCoeff"

    invoke-static {p0, v0, p1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mDimSelectorWheelAnimator:Landroid/animation/Animator;

    .line 157
    iget p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mSelectionDividerActiveAlpha:I

    iget v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mSelectionDividerDimmedAlpha:I

    filled-new-array {p1, v0}, [I

    move-result-object p1

    const-string v0, "separatorsPaintAlpha"

    invoke-static {p0, v0, p1}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mDimSeparatorsAnimator:Landroid/animation/Animator;

    .line 162
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mSeparatorsPaint:Landroid/graphics/Paint;

    .line 163
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 164
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mSeparatorsPaint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mSelectionDividerDimmedAlpha:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 166
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mSelectorWheelPaint:Landroid/graphics/Paint;

    .line 167
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method protected abstract measureLayout()V
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 276
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->onDraw(Landroid/graphics/Canvas;)V

    .line 278
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mViewAdapter:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mViewAdapter:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;->getItemsCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 279
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->rebuildItems()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 280
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->measureLayout()V

    .line 282
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->doItemsLayout()V

    .line 283
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->drawItems(Landroid/graphics/Canvas;)V

    :cond_1
    return-void
.end method

.method protected onScrollFinished()V
    .locals 2

    const-wide/16 v0, 0x1f4

    .line 227
    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->fadeSelectorWheel(J)V

    .line 228
    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->lightSeparators(J)V

    return-void
.end method

.method protected onScrollTouched()V
    .locals 1

    .line 212
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mDimSelectorWheelAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 213
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mDimSeparatorsAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 214
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->setSelectorPaintCoeff(F)V

    .line 215
    iget v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mSelectionDividerActiveAlpha:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->setSeparatorsPaintAlpha(I)V

    return-void
.end method

.method protected onScrollTouchedUp()V
    .locals 2

    .line 220
    invoke-super {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->onScrollTouchedUp()V

    const-wide/16 v0, 0x2ee

    .line 221
    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->fadeSelectorWheel(J)V

    .line 222
    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->lightSeparators(J)V

    return-void
.end method

.method protected recreateAssets(II)V
    .locals 1

    .line 178
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mSpinBitmap:Landroid/graphics/Bitmap;

    .line 179
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mSeparatorsBitmap:Landroid/graphics/Bitmap;

    const/4 p1, 0x0

    .line 180
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->setSelectorPaintCoeff(F)V

    return-void
.end method

.method public abstract setSelectorPaintCoeff(F)V
.end method

.method public setSeparatorsPaintAlpha(I)V
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->mSeparatorsPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 192
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->invalidate()V

    return-void
.end method
