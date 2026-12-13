.class public Lcom/tamsiree/rxui/view/RxTextAutoZoom;
.super Landroid/widget/EditText;
.source "RxTextAutoZoom.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/RxTextAutoZoom$SizeTester;
    }
.end annotation


# static fields
.field private static final NO_LINE_LIMIT:I = -0x1


# instance fields
.field private final availableSpaceRect:Landroid/graphics/RectF;

.field private enableSizeCache:Z

.field private initiallized:Z

.field private maxLines:I

.field private maxTextSize:F

.field private minTextSize:Ljava/lang/Float;

.field private paint:Landroid/text/TextPaint;

.field private sizeTester:Lcom/tamsiree/rxui/view/RxTextAutoZoom$SizeTester;

.field private spacingAdd:F

.field private spacingMult:F

.field private final textCachedSizes:Landroid/util/SparseIntArray;

.field private widthLimit:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 45
    invoke-direct {p0, p1, v0, v1}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 46
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 50
    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 51
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 31
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->availableSpaceRect:Landroid/graphics/RectF;

    .line 32
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->textCachedSizes:Landroid/util/SparseIntArray;

    const/high16 p1, 0x3f800000    # 1.0f

    .line 35
    iput p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->spacingMult:F

    const/4 p1, 0x0

    .line 36
    iput p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->spacingAdd:F

    const/4 p1, 0x1

    .line 40
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->enableSizeCache:Z

    const/4 p1, 0x0

    .line 41
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->initiallized:Z

    .line 57
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 61
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 31
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->availableSpaceRect:Landroid/graphics/RectF;

    .line 32
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->textCachedSizes:Landroid/util/SparseIntArray;

    const/high16 p1, 0x3f800000    # 1.0f

    .line 35
    iput p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->spacingMult:F

    const/4 p1, 0x0

    .line 36
    iput p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->spacingAdd:F

    const/4 p1, 0x1

    .line 40
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->enableSizeCache:Z

    const/4 p1, 0x0

    .line 41
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->initiallized:Z

    .line 62
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->initView()V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/RxTextAutoZoom;)Landroid/text/TextPaint;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->paint:Landroid/text/TextPaint;

    return-object p0
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/RxTextAutoZoom;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->widthLimit:I

    return p0
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/RxTextAutoZoom;)F
    .locals 0

    .line 29
    iget p0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->spacingMult:F

    return p0
.end method

.method static synthetic access$300(Lcom/tamsiree/rxui/view/RxTextAutoZoom;)F
    .locals 0

    .line 29
    iget p0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->spacingAdd:F

    return p0
.end method

.method private adjustTextSize()V
    .locals 4

    .line 243
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->initiallized:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 246
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->minTextSize:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 247
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getMeasuredHeight()I

    move-result v1

    .line 248
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getCompoundPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getCompoundPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    .line 249
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getMeasuredWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getCompoundPaddingLeft()I

    move-result v3

    sub-int/2addr v2, v3

    .line 250
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getCompoundPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    iput v2, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->widthLimit:I

    if-gtz v2, :cond_1

    :goto_0
    return-void

    .line 254
    :cond_1
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->availableSpaceRect:Landroid/graphics/RectF;

    int-to-float v2, v2

    iput v2, v3, Landroid/graphics/RectF;->right:F

    .line 255
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->availableSpaceRect:Landroid/graphics/RectF;

    int-to-float v1, v1

    iput v1, v2, Landroid/graphics/RectF;->bottom:F

    .line 256
    iget v1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->maxTextSize:F

    float-to-int v1, v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->sizeTester:Lcom/tamsiree/rxui/view/RxTextAutoZoom$SizeTester;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->availableSpaceRect:Landroid/graphics/RectF;

    .line 258
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->efficientTextSizeSearch(IILcom/tamsiree/rxui/view/RxTextAutoZoom$SizeTester;Landroid/graphics/RectF;)I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x0

    .line 256
    invoke-super {p0, v1, v0}, Landroid/widget/EditText;->setTextSize(IF)V

    return-void
.end method

.method private binarySearch(IILcom/tamsiree/rxui/view/RxTextAutoZoom$SizeTester;Landroid/graphics/RectF;)I
    .locals 3

    add-int/lit8 p2, p2, -0x1

    move v0, p2

    move p2, p1

    :goto_0
    if-gt p1, v0, :cond_1

    add-int p2, p1, v0

    ushr-int/lit8 p2, p2, 0x1

    .line 327
    invoke-interface {p3, p2, p4}, Lcom/tamsiree/rxui/view/RxTextAutoZoom$SizeTester;->onTestSize(ILandroid/graphics/RectF;)I

    move-result v1

    if-gez v1, :cond_0

    add-int/lit8 p2, p2, 0x1

    move v2, p2

    move p2, p1

    move p1, v2

    goto :goto_0

    :cond_0
    if-lez v1, :cond_1

    add-int/lit8 p2, p2, -0x1

    move v0, p2

    goto :goto_0

    :cond_1
    return p2
.end method

.method private efficientTextSizeSearch(IILcom/tamsiree/rxui/view/RxTextAutoZoom$SizeTester;Landroid/graphics/RectF;)I
    .locals 2

    .line 288
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->enableSizeCache:Z

    if-nez v0, :cond_0

    .line 289
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->binarySearch(IILcom/tamsiree/rxui/view/RxTextAutoZoom$SizeTester;Landroid/graphics/RectF;)I

    move-result p1

    return p1

    .line 291
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 292
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    .line 293
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->textCachedSizes:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->get(I)I

    move-result v1

    if-eqz v1, :cond_1

    return v1

    .line 297
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->binarySearch(IILcom/tamsiree/rxui/view/RxTextAutoZoom$SizeTester;Landroid/graphics/RectF;)I

    move-result p1

    .line 298
    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->textCachedSizes:Landroid/util/SparseIntArray;

    invoke-virtual {p2, v0, p1}, Landroid/util/SparseIntArray;->put(II)V

    return p1
.end method

.method public static hideSoftKeyboard(Landroid/app/Activity;)V
    .locals 2

    .line 96
    const-string v0, "input_method"

    .line 97
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 98
    invoke-virtual {p0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 99
    invoke-virtual {p0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 100
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    return-void
.end method

.method private initView()V
    .locals 3

    .line 185
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    const/high16 v2, 0x41400000    # 12.0f

    .line 184
    invoke-static {v1, v2, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->minTextSize:Ljava/lang/Float;

    .line 186
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getTextSize()F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->maxTextSize:F

    .line 187
    iget v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->maxLines:I

    if-nez v0, :cond_0

    const/4 v0, -0x1

    .line 189
    iput v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->maxLines:I

    .line 192
    :cond_0
    new-instance v0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;-><init>(Lcom/tamsiree/rxui/view/RxTextAutoZoom;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->sizeTester:Lcom/tamsiree/rxui/view/RxTextAutoZoom$SizeTester;

    const/4 v0, 0x1

    .line 231
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->initiallized:Z

    return-void
.end method

.method static synthetic lambda$setNormalization$0(Landroid/app/Activity;Lcom/tamsiree/rxui/view/RxTextAutoZoom;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 73
    invoke-static {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->hideSoftKeyboard(Landroid/app/Activity;)V

    .line 74
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getMinTextSize()Ljava/lang/Float;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getTextSize()F

    move-result p0

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getMinTextSize()Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    cmpg-float p0, p0, p2

    if-gez p0, :cond_0

    .line 78
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "\n"

    const-string p3, ""

    invoke-virtual {p0, p2, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private reAdjust()V
    .locals 0

    .line 239
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->adjustTextSize()V

    return-void
.end method

.method public static setNormalization(Landroid/app/Activity;Landroid/view/View;Lcom/tamsiree/rxui/view/RxTextAutoZoom;)V
    .locals 3

    .line 70
    instance-of v0, p1, Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    if-nez v0, :cond_0

    .line 72
    new-instance v0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/tamsiree/rxui/view/RxTextAutoZoom$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Lcom/tamsiree/rxui/view/RxTextAutoZoom;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 87
    :cond_0
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 88
    :goto_0
    move-object v1, p1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 89
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 90
    invoke-static {p0, v1, p2}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->setNormalization(Landroid/app/Activity;Landroid/view/View;Lcom/tamsiree/rxui/view/RxTextAutoZoom;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public getMaxLines()I
    .locals 1

    .line 129
    iget v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->maxLines:I

    return v0
.end method

.method public getMinTextSize()Ljava/lang/Float;
    .locals 1

    .line 235
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->minTextSize:Ljava/lang/Float;

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 345
    invoke-super {p0, p1}, Landroid/widget/EditText;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 350
    invoke-super/range {p0 .. p5}, Landroid/widget/EditText;->onLayout(ZIIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 355
    invoke-super {p0, p1, p2}, Landroid/widget/EditText;->onMeasure(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 1

    .line 312
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->textCachedSizes:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    .line 313
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/EditText;->onSizeChanged(IIII)V

    if-ne p1, p3, :cond_1

    if-eq p2, p4, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 315
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->reAdjust()V

    return-void
.end method

.method protected onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 305
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/EditText;->onTextChanged(Ljava/lang/CharSequence;III)V

    .line 306
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->reAdjust()V

    return-void
.end method

.method public setEnableSizeCache(Z)V
    .locals 0

    .line 271
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->enableSizeCache:Z

    .line 272
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->textCachedSizes:Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Landroid/util/SparseIntArray;->clear()V

    .line 273
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->adjustTextSize()V

    return-void
.end method

.method public setLineSpacing(FF)V
    .locals 0

    .line 174
    invoke-super {p0, p1, p2}, Landroid/widget/EditText;->setLineSpacing(FF)V

    .line 175
    iput p2, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->spacingMult:F

    .line 176
    iput p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->spacingAdd:F

    return-void
.end method

.method public setLines(I)V
    .locals 0

    .line 152
    invoke-super {p0, p1}, Landroid/widget/EditText;->setLines(I)V

    .line 153
    iput p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->maxLines:I

    .line 154
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->reAdjust()V

    return-void
.end method

.method public setMaxLines(I)V
    .locals 0

    .line 122
    invoke-super {p0, p1}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 123
    iput p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->maxLines:I

    .line 124
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->reAdjust()V

    return-void
.end method

.method public setMinTextSize(Ljava/lang/Float;)V
    .locals 0

    .line 282
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->minTextSize:Ljava/lang/Float;

    .line 283
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->reAdjust()V

    return-void
.end method

.method public setSingleLine()V
    .locals 1

    .line 134
    invoke-super {p0}, Landroid/widget/EditText;->setSingleLine()V

    const/4 v0, 0x1

    .line 135
    iput v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->maxLines:I

    .line 136
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->reAdjust()V

    return-void
.end method

.method public setSingleLine(Z)V
    .locals 0

    .line 141
    invoke-super {p0, p1}, Landroid/widget/EditText;->setSingleLine(Z)V

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 143
    iput p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->maxLines:I

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    .line 145
    iput p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->maxLines:I

    .line 147
    :goto_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->reAdjust()V

    return-void
.end method

.method public setTextSize(F)V
    .locals 0

    .line 115
    iput p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->maxTextSize:F

    .line 116
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->textCachedSizes:Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Landroid/util/SparseIntArray;->clear()V

    .line 117
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->adjustTextSize()V

    return-void
.end method

.method public setTextSize(IF)V
    .locals 1

    .line 159
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    .line 162
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    goto :goto_0

    .line 164
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 167
    :goto_0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 166
    invoke-static {p1, p2, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->maxTextSize:F

    .line 168
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->textCachedSizes:Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Landroid/util/SparseIntArray;->clear()V

    .line 169
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->adjustTextSize()V

    return-void
.end method

.method public setTypeface(Landroid/graphics/Typeface;)V
    .locals 2

    .line 106
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->paint:Landroid/text/TextPaint;

    if-nez v0, :cond_0

    .line 107
    new-instance v0, Landroid/text/TextPaint;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getPaint()Landroid/text/TextPaint;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->paint:Landroid/text/TextPaint;

    .line 109
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->paint:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 110
    invoke-super {p0, p1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method
