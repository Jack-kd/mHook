.class public Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;
.super Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;
.source "WheelVerticalView.java"


# static fields
.field private static itemID:I = -0x1


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private mItemHeight:I

.field protected mSelectionDividerHeight:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 48
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 58
    sget v0, Lcom/tamsiree/rxui/R$attr;->abstractWheelViewStyle:I

    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 25
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-class p2, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;

    .line 26
    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " #"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget p2, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->itemID:I

    add-int/lit8 p2, p2, 0x1

    sput p2, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->itemID:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->LOG_TAG:Ljava/lang/String;

    const/4 p1, 0x0

    .line 34
    iput p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemHeight:I

    return-void
.end method

.method private calculateLayoutWidth(II)I
    .locals 4

    .line 244
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsLayout:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    .line 246
    invoke-static {p1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 247
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 245
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->measure(II)V

    .line 249
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v0

    const/high16 v2, 0x40000000    # 2.0f

    if-ne p2, v2, :cond_0

    goto :goto_0

    .line 254
    :cond_0
    iget v3, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsPadding:I

    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v0, v3

    .line 257
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->getSuggestedMinimumWidth()I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/high16 v3, -0x80000000

    if-ne p2, v3, :cond_1

    if-ge p1, v0, :cond_1

    goto :goto_0

    :cond_1
    move p1, v0

    .line 265
    :goto_0
    iget-object p2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsLayout:Landroid/widget/LinearLayout;

    iget v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsPadding:I

    mul-int/lit8 v0, v0, 0x2

    sub-int v0, p1, v0

    .line 266
    invoke-static {v0, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 267
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 265
    invoke-virtual {p2, v0, v1}, Landroid/widget/LinearLayout;->measure(II)V

    return p1
.end method


# virtual methods
.method protected createItemsLayout()V
    .locals 2

    .line 184
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsLayout:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 185
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsLayout:Landroid/widget/LinearLayout;

    .line 186
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    :cond_0
    return-void
.end method

.method protected createScroller(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;)Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;
    .locals 2

    .line 135
    new-instance v0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalScroller;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalScroller;-><init>(Landroid/content/Context;Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;)V

    return-object v0
.end method

.method protected doItemsLayout()V
    .locals 4

    .line 192
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->getMeasuredWidth()I

    move-result v1

    iget v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsPadding:I

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->getMeasuredHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/widget/LinearLayout;->layout(IIII)V

    return-void
.end method

.method protected drawItems(Landroid/graphics/Canvas;)V
    .locals 13

    .line 282
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 283
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->getMeasuredWidth()I

    move-result v0

    .line 284
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->getMeasuredHeight()I

    move-result v1

    .line 285
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->getItemDimension()I

    move-result v2

    .line 288
    iget-object v3, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mSpinBitmap:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 289
    new-instance v3, Landroid/graphics/Canvas;

    iget-object v5, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mSpinBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v3, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 290
    new-instance v6, Landroid/graphics/Canvas;

    iget-object v5, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mSpinBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v6, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 292
    iget v5, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mCurrentItemIdx:I

    iget v7, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mFirstItemIdx:I

    sub-int/2addr v5, v7

    mul-int/2addr v5, v2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->getHeight()I

    move-result v7

    sub-int v7, v2, v7

    div-int/lit8 v7, v7, 0x2

    add-int/2addr v5, v7

    .line 293
    iget v7, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsPadding:I

    int-to-float v7, v7

    neg-int v5, v5

    iget v8, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mScrollingOffset:I

    add-int/2addr v5, v8

    int-to-float v5, v5

    invoke-virtual {v3, v7, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 294
    iget-object v5, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->draw(Landroid/graphics/Canvas;)V

    .line 296
    iget-object v3, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mSeparatorsBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3, v4}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 297
    new-instance v3, Landroid/graphics/Canvas;

    iget-object v5, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mSeparatorsBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v3, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 299
    iget-object v5, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    if-eqz v5, :cond_0

    .line 301
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->getHeight()I

    move-result v5

    sub-int/2addr v5, v2

    iget v7, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mSelectionDividerHeight:I

    sub-int/2addr v5, v7

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v7, v5

    .line 303
    iget-object v8, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v8, v4, v5, v0, v7}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 304
    iget-object v8, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v8, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    add-int/2addr v5, v2

    add-int/2addr v7, v2

    .line 309
    iget-object v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v4, v5, v0, v7}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 310
    iget-object v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mSelectionDivider:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_0
    int-to-float v9, v0

    int-to-float v10, v1

    .line 313
    iget-object v11, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mSelectorWheelPaint:Landroid/graphics/Paint;

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 v0, 0x0

    .line 314
    iget-object v12, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mSeparatorsPaint:Landroid/graphics/Paint;

    move-object v7, v3

    move v11, v10

    move v10, v9

    move v9, v0

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 316
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mSpinBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 317
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mSeparatorsBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 318
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected getBaseDimension()I
    .locals 1

    .line 151
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->getHeight()I

    move-result v0

    return v0
.end method

.method protected getItemDimension()I
    .locals 2

    .line 161
    iget v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemHeight:I

    if-eqz v0, :cond_0

    return v0

    .line 165
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 166
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemHeight:I

    return v0

    .line 170
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->getBaseDimension()I

    move-result v0

    iget v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mVisibleItems:I

    div-int/2addr v0, v1

    return v0
.end method

.method protected getMotionEventPosition(Landroid/view/MotionEvent;)F
    .locals 0

    .line 140
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    return p1
.end method

.method protected initAttributes(Landroid/util/AttributeSet;I)V
    .locals 3

    .line 81
    invoke-super {p0, p1, p2}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheelView;->initAttributes(Landroid/util/AttributeSet;I)V

    .line 83
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/tamsiree/rxui/R$styleable;->WheelVerticalView:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 84
    sget p2, Lcom/tamsiree/rxui/R$styleable;->WheelVerticalView_selectionDividerHeight:I

    const/4 v0, 0x2

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mSelectionDividerHeight:I

    .line 85
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method protected measureLayout()V
    .locals 3

    .line 198
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsLayout:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 200
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsLayout:Landroid/widget/LinearLayout;

    .line 201
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->getWidth()I

    move-result v1

    iget v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsPadding:I

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    const/4 v2, 0x0

    .line 202
    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 200
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->measure(II)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 211
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 212
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 213
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 214
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 216
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->rebuildItems()Z

    .line 218
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->calculateLayoutWidth(II)I

    move-result p1

    const/high16 v0, 0x40000000    # 2.0f

    if-ne v1, v0, :cond_0

    goto :goto_0

    .line 225
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->getItemDimension()I

    move-result v0

    iget v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mVisibleItems:I

    iget v3, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemOffsetPercent:I

    div-int/lit8 v3, v3, 0x64

    sub-int/2addr v2, v3

    mul-int/2addr v0, v2

    .line 226
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->getSuggestedMinimumHeight()I

    move-result v2

    .line 224
    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/high16 v2, -0x80000000

    if-ne v1, v2, :cond_1

    .line 230
    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    goto :goto_0

    :cond_1
    move p2, v0

    .line 233
    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->setMeasuredDimension(II)V

    return-void
.end method

.method public setSelectorPaintCoeff(F)V
    .locals 29

    move-object/from16 v0, p0

    .line 92
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->getMeasuredHeight()I

    move-result v1

    .line 93
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->getItemDimension()I

    move-result v2

    int-to-float v3, v2

    int-to-float v8, v1

    div-float/2addr v3, v8

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v4, v1, v3

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v1

    div-float/2addr v3, v5

    .line 96
    iget v6, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mItemsDimmedAlpha:I

    int-to-float v6, v6

    sub-float v7, v1, p1

    mul-float/2addr v6, v7

    const/high16 v7, 0x437f0000    # 255.0f

    mul-float v9, p1, v7

    add-float/2addr v9, v6

    .line 99
    iget v10, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mVisibleItems:I

    const/4 v11, 0x6

    const/4 v12, 0x5

    const/4 v13, 0x4

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x3

    move/from16 v18, v1

    const/4 v1, 0x2

    if-ne v10, v1, :cond_0

    .line 100
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/lit8 v20, v2, 0x18

    .line 101
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v2

    shl-int/lit8 v19, v2, 0x18

    const/high16 v21, -0x1000000

    const/high16 v22, -0x1000000

    move/from16 v23, v20

    move/from16 v24, v19

    .line 102
    filled-new-array/range {v19 .. v24}, [I

    move-result-object v9

    .line 103
    new-array v10, v11, [F

    aput v16, v10, v15

    aput v4, v10, v14

    aput v4, v10, v1

    aput v3, v10, v17

    aput v3, v10, v13

    aput v18, v10, v12

    .line 104
    new-instance v4, Landroid/graphics/LinearGradient;

    const/4 v7, 0x0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    goto :goto_0

    :cond_0
    mul-int/lit8 v2, v2, 0x3

    int-to-float v2, v2

    div-float/2addr v2, v8

    sub-float v10, v18, v2

    div-float/2addr v10, v5

    add-float v2, v2, v18

    div-float/2addr v2, v5

    mul-float/2addr v7, v10

    div-float/2addr v7, v4

    mul-float v7, v7, p1

    add-float/2addr v6, v7

    .line 113
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v5

    shl-int/lit8 v22, v5, 0x18

    .line 114
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v5

    shl-int/lit8 v21, v5, 0x18

    .line 115
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v5

    shl-int/lit8 v20, v5, 0x18

    const/high16 v24, -0x1000000

    const/16 v28, 0x0

    const/16 v19, 0x0

    const/high16 v23, -0x1000000

    move/from16 v25, v22

    move/from16 v26, v21

    move/from16 v27, v20

    .line 117
    filled-new-array/range {v19 .. v28}, [I

    move-result-object v9

    const/16 v5, 0xa

    .line 118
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

    .line 119
    new-instance v4, Landroid/graphics/LinearGradient;

    const/4 v7, 0x0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v10, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 121
    :goto_0
    iget-object v1, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->mSelectorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 122
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelVerticalView;->invalidate()V

    return-void
.end method
