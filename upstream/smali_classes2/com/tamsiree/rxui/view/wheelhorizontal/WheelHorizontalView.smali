.class public Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;
.super Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;
.source "WheelHorizontalView.java"


# static fields
.field private static itemID:I = -0x1


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private itemWidth:I

.field protected mSelectionDividerWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 51
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 61
    sget v0, Lcom/tamsiree/rxui/R$attr;->abstractWheelViewStyle:I

    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 72
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 28
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-class p2, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;

    .line 29
    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " #"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget p2, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->itemID:I

    add-int/lit8 p2, p2, 0x1

    sput p2, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->itemID:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->LOG_TAG:Ljava/lang/String;

    const/4 p1, 0x0

    .line 37
    iput p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->itemWidth:I

    return-void
.end method

.method private calculateLayoutHeight(II)I
    .locals 3

    .line 273
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsLayout:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    .line 275
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 276
    invoke-static {p1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 274
    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->measure(II)V

    .line 278
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    if-ne p2, v1, :cond_0

    goto :goto_0

    .line 283
    :cond_0
    iget v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsPadding:I

    mul-int/lit8 v2, v2, 0x2

    add-int/2addr v0, v2

    .line 286
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getSuggestedMinimumHeight()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/high16 v2, -0x80000000

    if-ne p2, v2, :cond_1

    if-ge p1, v0, :cond_1

    goto :goto_0

    :cond_1
    move p1, v0

    .line 293
    :goto_0
    iget-object p2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsLayout:Landroid/widget/LinearLayout;

    const/16 v0, 0x190

    .line 295
    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    iget v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsPadding:I

    mul-int/lit8 v2, v2, 0x2

    sub-int v2, p1, v2

    .line 296
    invoke-static {v2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 293
    invoke-virtual {p2, v0, v1}, Landroid/widget/LinearLayout;->measure(II)V

    return p1
.end method


# virtual methods
.method protected createItemsLayout()V
    .locals 2

    .line 214
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsLayout:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 215
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsLayout:Landroid/widget/LinearLayout;

    .line 216
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    :cond_0
    return-void
.end method

.method protected createScroller(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;)Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;
    .locals 2

    .line 141
    new-instance v0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalScroller;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalScroller;-><init>(Landroid/content/Context;Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;)V

    return-object v0
.end method

.method protected doItemsLayout()V
    .locals 4

    .line 222
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getMeasuredWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getMeasuredHeight()I

    move-result v2

    iget v3, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsPadding:I

    mul-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/widget/LinearLayout;->layout(IIII)V

    return-void
.end method

.method protected drawItems(Landroid/graphics/Canvas;)V
    .locals 13

    .line 311
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 312
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getMeasuredWidth()I

    move-result v0

    .line 313
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getMeasuredHeight()I

    move-result v1

    .line 314
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getItemDimension()I

    move-result v2

    .line 317
    iget-object v3, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mSpinBitmap:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 318
    new-instance v3, Landroid/graphics/Canvas;

    iget-object v5, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mSpinBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v3, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 319
    new-instance v6, Landroid/graphics/Canvas;

    iget-object v5, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mSpinBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v6, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 321
    iget v5, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mCurrentItemIdx:I

    iget v7, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mFirstItemIdx:I

    sub-int/2addr v5, v7

    mul-int/2addr v5, v2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getWidth()I

    move-result v7

    sub-int v7, v2, v7

    div-int/lit8 v7, v7, 0x2

    add-int/2addr v5, v7

    neg-int v5, v5

    .line 322
    iget v7, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mScrollingOffset:I

    add-int/2addr v5, v7

    int-to-float v5, v5

    iget v7, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsPadding:I

    int-to-float v7, v7

    invoke-virtual {v3, v5, v7}, Landroid/graphics/Canvas;->translate(FF)V

    .line 323
    iget-object v5, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->draw(Landroid/graphics/Canvas;)V

    .line 325
    iget-object v3, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mSeparatorsBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3, v4}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 326
    new-instance v3, Landroid/graphics/Canvas;

    iget-object v5, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mSeparatorsBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v3, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 328
    iget-object v5, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    if-eqz v5, :cond_0

    .line 330
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getWidth()I

    move-result v5

    sub-int/2addr v5, v2

    iget v7, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mSelectionDividerWidth:I

    sub-int/2addr v5, v7

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v7, v5

    .line 332
    iget-object v8, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getHeight()I

    move-result v9

    invoke-virtual {v8, v5, v4, v7, v9}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 333
    iget-object v8, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v8, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    add-int/2addr v5, v2

    add-int/2addr v7, v2

    .line 338
    iget-object v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getHeight()I

    move-result v8

    invoke-virtual {v2, v5, v4, v7, v8}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 339
    iget-object v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_0
    int-to-float v9, v0

    int-to-float v10, v1

    .line 342
    iget-object v11, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mSelectorWheelPaint:Landroid/graphics/Paint;

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 v0, 0x0

    .line 343
    iget-object v12, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mSeparatorsPaint:Landroid/graphics/Paint;

    move-object v7, v3

    move v11, v10

    move v10, v9

    move v9, v0

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 345
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mSpinBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 346
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mSeparatorsBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 347
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected getBaseDimension()I
    .locals 1

    .line 158
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getWidth()I

    move-result v0

    return v0
.end method

.method protected getItemDimension()I
    .locals 2

    .line 168
    iget v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->itemWidth:I

    if-eqz v0, :cond_0

    return v0

    .line 172
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 173
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->itemWidth:I

    return v0

    .line 177
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getBaseDimension()I

    move-result v0

    iget v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mVisibleItems:I

    div-int/2addr v0, v1

    return v0
.end method

.method protected getMotionEventPosition(Landroid/view/MotionEvent;)F
    .locals 0

    .line 146
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    return p1
.end method

.method protected initAttributes(Landroid/util/AttributeSet;I)V
    .locals 3

    .line 84
    invoke-super {p0, p1, p2}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->initAttributes(Landroid/util/AttributeSet;I)V

    .line 86
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/tamsiree/rxui/R$styleable;->WheelHorizontalView:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 87
    sget p2, Lcom/tamsiree/rxui/R$styleable;->WheelHorizontalView_selectionDividerWidth:I

    const/4 v0, 0x2

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mSelectionDividerWidth:I

    .line 88
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method protected measureLayout()V
    .locals 4

    .line 227
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsLayout:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsLayout:Landroid/widget/LinearLayout;

    .line 230
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getItemDimension()I

    move-result v2

    add-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 231
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getHeight()I

    move-result v2

    const/high16 v3, -0x80000000

    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 229
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->measure(II)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 239
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 240
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 241
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 242
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 244
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->rebuildItems()Z

    .line 246
    invoke-direct {p0, p2, v1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->calculateLayoutHeight(II)I

    move-result p2

    const/high16 v1, 0x40000000    # 2.0f

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 253
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getItemDimension()I

    move-result v1

    iget v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mVisibleItems:I

    iget v3, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemOffsetPercent:I

    div-int/lit8 v3, v3, 0x64

    sub-int/2addr v2, v3

    mul-int/2addr v1, v2

    .line 254
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getSuggestedMinimumWidth()I

    move-result v2

    .line 252
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/high16 v2, -0x80000000

    if-ne v0, v2, :cond_1

    .line 258
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_0

    :cond_1
    move p1, v1

    .line 261
    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onScrollTouchedUp()V
    .locals 6

    .line 189
    invoke-super {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->onScrollTouchedUp()V

    .line 190
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    .line 192
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " ----- layout: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " -------- dumping "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " items"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 195
    iget-object v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 196
    iget-object v3, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, " item #"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    invoke-virtual {v2}, Landroid/view/View;->forceLayout()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 199
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->LOG_TAG:Ljava/lang/String;

    const-string v1, " ---------- dumping finished "

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setSelectorPaintCoeff(F)V
    .locals 29

    move-object/from16 v0, p0

    .line 93
    iget v1, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsDimmedAlpha:I

    const/16 v2, 0x64

    if-lt v1, v2, :cond_0

    return-void

    .line 99
    :cond_0
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getMeasuredWidth()I

    move-result v1

    .line 100
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->getItemDimension()I

    move-result v2

    int-to-float v3, v2

    int-to-float v7, v1

    div-float/2addr v3, v7

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v4, v1, v3

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v1

    div-float/2addr v3, v5

    .line 103
    iget v6, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mItemsDimmedAlpha:I

    int-to-float v6, v6

    sub-float v8, v1, p1

    mul-float/2addr v6, v8

    const/high16 v8, 0x437f0000    # 255.0f

    mul-float v9, p1, v8

    add-float/2addr v9, v6

    .line 106
    iget v10, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mVisibleItems:I

    const/4 v11, 0x6

    const/4 v12, 0x5

    const/4 v13, 0x4

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x3

    move/from16 v18, v1

    const/4 v1, 0x2

    if-ne v10, v1, :cond_1

    .line 107
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/lit8 v20, v2, 0x18

    .line 108
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/lit8 v19, v2, 0x18

    const/high16 v21, -0x1000000

    const/high16 v22, -0x1000000

    move/from16 v23, v20

    move/from16 v24, v19

    .line 109
    filled-new-array/range {v19 .. v24}, [I

    move-result-object v9

    .line 110
    new-array v10, v11, [F

    aput v16, v10, v15

    aput v4, v10, v14

    aput v4, v10, v1

    aput v3, v10, v17

    aput v3, v10, v13

    aput v18, v10, v12

    .line 111
    new-instance v4, Landroid/graphics/LinearGradient;

    const/4 v8, 0x0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    goto :goto_0

    :cond_1
    mul-int/lit8 v2, v2, 0x3

    int-to-float v2, v2

    div-float/2addr v2, v7

    sub-float v10, v18, v2

    div-float/2addr v10, v5

    add-float v2, v2, v18

    div-float/2addr v2, v5

    mul-float/2addr v8, v10

    div-float/2addr v8, v4

    mul-float v8, v8, p1

    add-float/2addr v6, v8

    .line 120
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    .line 121
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v5

    shl-int/lit8 v19, v5, 0x18

    .line 122
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    const/high16 v23, -0x1000000

    const/high16 v24, -0x1000000

    move/from16 v20, v19

    move/from16 v21, v19

    move/from16 v22, v19

    move/from16 v25, v19

    move/from16 v26, v19

    move/from16 v27, v19

    move/from16 v28, v19

    .line 124
    filled-new-array/range {v19 .. v28}, [I

    move-result-object v9

    const/16 v5, 0xa

    .line 125
    new-array v5, v5, [F

    aput v16, v5, v15

    aput v10, v5, v14

    aput v10, v5, v1

    aput v4, v5, v17

    aput v4, v5, v13

    aput v3, v5, v12

    aput v3, v5, v11

    const/4 v1, 0x7

    aput v2, v5, v1

    const/16 v1, 0x8

    aput v2, v5, v1

    const/16 v1, 0x9

    aput v18, v5, v1

    .line 126
    new-instance v4, Landroid/graphics/LinearGradient;

    const/4 v8, 0x0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v10, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 128
    :goto_0
    iget-object v1, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 129
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelHorizontalView;->invalidate()V

    return-void
.end method
