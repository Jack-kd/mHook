.class public final Lcom/tamsiree/rxkit/RxTextTool$Builder;
.super Ljava/lang/Object;
.source "RxTextTool.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxkit/RxTextTool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000p\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\r\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u001b\u0018\u00002\u00020\u0001B\u000f\u0008\u0000\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u000e\u00104\u001a\u00020\u00002\u0006\u0010\u0002\u001a\u00020\u0003J\u0006\u00105\u001a\u00020\'J\u0010\u00106\u001a\u0002072\u0008\u00108\u001a\u0004\u0018\u000109J\u0010\u0010:\u001a\u00020\u00002\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006J\u0010\u0010;\u001a\u00020\u00002\u0008\u0008\u0001\u0010<\u001a\u00020\u0008J\u000e\u0010=\u001a\u00020\u00002\u0006\u0010\t\u001a\u00020\nJ\u0018\u0010>\u001a\u00020\u00002\u0006\u0010+\u001a\u00020)2\u0008\u0010.\u001a\u0004\u0018\u00010/J\u0006\u0010?\u001a\u00020\u0000J\u0006\u0010@\u001a\u00020\u0000J\u0016\u0010A\u001a\u00020\u00002\u0006\u0010\u0016\u001a\u00020\u00082\u0006\u0010<\u001a\u00020\u0008J\u000e\u0010B\u001a\u00020\u00002\u0006\u0010\u000c\u001a\u00020\rJ\u000e\u0010C\u001a\u00020\u00002\u0006\u0010\u000f\u001a\u00020\u0010J\u000e\u0010D\u001a\u00020\u00002\u0006\u0010\u0012\u001a\u00020\u0008J\u0010\u0010E\u001a\u00020\u00002\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0014J\u0010\u0010F\u001a\u00020\u00002\u0008\u0008\u0001\u0010<\u001a\u00020\u0008J\u0006\u0010G\u001a\u00020\u0000J\u0016\u0010H\u001a\u00020\u00002\u0006\u0010\u0011\u001a\u00020\u00082\u0006\u0010-\u001a\u00020\u0008J\u000e\u0010I\u001a\u00020\u00002\u0006\u0010(\u001a\u00020)J\u0010\u0010J\u001a\u00020\u00002\u0008\u0008\u0001\u0010<\u001a\u00020\u0008J\u0010\u0010K\u001a\u00020\u00002\u0008\u0008\u0001\u0010,\u001a\u00020\u0008J\u0008\u0010L\u001a\u000207H\u0002J\u0006\u0010M\u001a\u00020\u0000J\u0006\u0010N\u001a\u00020\u0000J\u0006\u0010O\u001a\u00020\u0000J\u0006\u0010P\u001a\u00020\u0000J\u000e\u0010Q\u001a\u00020\u00002\u0006\u00100\u001a\u000201J\u000e\u0010R\u001a\u00020\u00002\u0006\u00102\u001a\u00020\u0014J\u000e\u0010S\u001a\u00020\u00002\u0006\u0010(\u001a\u00020)R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0007\u001a\u00020\u00088\u0002@\u0002X\u0083\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0008X\u0082D\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0015\u001a\u00020\u00088\u0002@\u0002X\u0083\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020)X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010*\u001a\u00020\u00088\u0002@\u0002X\u0083\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020)X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010,\u001a\u00020\u00088\u0002@\u0002X\u0083\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010.\u001a\u0004\u0018\u00010/X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00100\u001a\u0004\u0018\u000101X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00102\u001a\u0004\u0018\u00010\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00103\u001a\u00020)X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006T"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/RxTextTool$Builder;",
        "",
        "text",
        "",
        "(Ljava/lang/CharSequence;)V",
        "align",
        "Landroid/text/Layout$Alignment;",
        "backgroundColor",
        "",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "bulletColor",
        "clickSpan",
        "Landroid/text/style/ClickableSpan;",
        "defaultValue",
        "drawable",
        "Landroid/graphics/drawable/Drawable;",
        "first",
        "flag",
        "fontFamily",
        "",
        "foregroundColor",
        "gapWidth",
        "imageIsBitmap",
        "",
        "imageIsDrawable",
        "imageIsResourceId",
        "imageIsUri",
        "isBlur",
        "isBold",
        "isBoldItalic",
        "isBullet",
        "isItalic",
        "isLeadingMargin",
        "isStrikethrough",
        "isSubscript",
        "isSuperscript",
        "isUnderline",
        "mBuilder",
        "Landroid/text/SpannableStringBuilder;",
        "proportion",
        "",
        "quoteColor",
        "radius",
        "resourceId",
        "rest",
        "style",
        "Landroid/graphics/BlurMaskFilter$Blur;",
        "uri",
        "Landroid/net/Uri;",
        "url",
        "xProportion",
        "append",
        "create",
        "into",
        "",
        "textView",
        "Landroid/widget/TextView;",
        "setAlign",
        "setBackgroundColor",
        "color",
        "setBitmap",
        "setBlur",
        "setBold",
        "setBoldItalic",
        "setBullet",
        "setClickSpan",
        "setDrawable",
        "setFlag",
        "setFontFamily",
        "setForegroundColor",
        "setItalic",
        "setLeadingMargin",
        "setProportion",
        "setQuoteColor",
        "setResourceId",
        "setSpan",
        "setStrikethrough",
        "setSubscript",
        "setSuperscript",
        "setUnderline",
        "setUri",
        "setUrl",
        "setXProportion",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private align:Landroid/text/Layout$Alignment;

.field private backgroundColor:I

.field private bitmap:Landroid/graphics/Bitmap;

.field private bulletColor:I

.field private clickSpan:Landroid/text/style/ClickableSpan;

.field private final defaultValue:I

.field private drawable:Landroid/graphics/drawable/Drawable;

.field private first:I

.field private flag:I

.field private fontFamily:Ljava/lang/String;

.field private foregroundColor:I

.field private gapWidth:I

.field private imageIsBitmap:Z

.field private imageIsDrawable:Z

.field private imageIsResourceId:Z

.field private imageIsUri:Z

.field private isBlur:Z

.field private isBold:Z

.field private isBoldItalic:Z

.field private isBullet:Z

.field private isItalic:Z

.field private isLeadingMargin:Z

.field private isStrikethrough:Z

.field private isSubscript:Z

.field private isSuperscript:Z

.field private isUnderline:Z

.field private final mBuilder:Landroid/text/SpannableStringBuilder;

.field private proportion:F

.field private quoteColor:I

.field private radius:F

.field private resourceId:I

.field private rest:I

.field private style:Landroid/graphics/BlurMaskFilter$Blur;

.field private text:Ljava/lang/CharSequence;

.field private uri:Landroid/net/Uri;

.field private url:Ljava/lang/String;

.field private xProportion:F


# direct methods
.method public constructor <init>(Ljava/lang/CharSequence;)V
    .locals 1

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->text:Ljava/lang/CharSequence;

    const/high16 p1, 0x12000000

    .line 34
    iput p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->defaultValue:I

    const/16 v0, 0x21

    .line 512
    iput v0, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    .line 513
    iput p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->foregroundColor:I

    .line 514
    iput p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->backgroundColor:I

    .line 515
    iput p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->quoteColor:I

    const/high16 p1, -0x40800000    # -1.0f

    .line 516
    iput p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->proportion:F

    .line 517
    iput p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->xProportion:F

    .line 518
    new-instance p1, Landroid/text/SpannableStringBuilder;

    invoke-direct {p1}, Landroid/text/SpannableStringBuilder;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    return-void
.end method

.method private final setSpan()V
    .locals 8

    .line 410
    iget-object v0, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    .line 411
    iget-object v1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->text:Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 412
    iget-object v1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    .line 413
    iget v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->foregroundColor:I

    iget v3, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->defaultValue:I

    if-eq v2, v3, :cond_0

    .line 414
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    iget v4, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->foregroundColor:I

    invoke-direct {v3, v4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    iget v4, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v3, v0, v1, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 415
    iget v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->defaultValue:I

    iput v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->foregroundColor:I

    .line 417
    :cond_0
    iget v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->backgroundColor:I

    iget v3, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->defaultValue:I

    if-eq v2, v3, :cond_1

    .line 418
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v3, Landroid/text/style/BackgroundColorSpan;

    iget v4, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->backgroundColor:I

    invoke-direct {v3, v4}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    iget v4, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v3, v0, v1, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 419
    iget v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->defaultValue:I

    iput v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->backgroundColor:I

    .line 421
    :cond_1
    iget-boolean v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isLeadingMargin:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 422
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v4, Landroid/text/style/LeadingMarginSpan$Standard;

    iget v5, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->first:I

    iget v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->rest:I

    invoke-direct {v4, v5, v6}, Landroid/text/style/LeadingMarginSpan$Standard;-><init>(II)V

    iget v5, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v4, v0, v1, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 423
    iput-boolean v3, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isLeadingMargin:Z

    .line 425
    :cond_2
    iget v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->quoteColor:I

    iget v4, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->defaultValue:I

    if-eq v2, v4, :cond_3

    .line 426
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v4, Landroid/text/style/QuoteSpan;

    iget v5, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->quoteColor:I

    invoke-direct {v4, v5}, Landroid/text/style/QuoteSpan;-><init>(I)V

    invoke-virtual {v2, v4, v0, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 427
    iget v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->defaultValue:I

    iput v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->quoteColor:I

    .line 429
    :cond_3
    iget-boolean v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isBullet:Z

    if-eqz v2, :cond_4

    .line 430
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v4, Landroid/text/style/BulletSpan;

    iget v5, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->gapWidth:I

    iget v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->bulletColor:I

    invoke-direct {v4, v5, v6}, Landroid/text/style/BulletSpan;-><init>(II)V

    invoke-virtual {v2, v4, v0, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 431
    iput-boolean v3, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isBullet:Z

    .line 433
    :cond_4
    iget v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->proportion:F

    const/high16 v4, -0x40800000    # -1.0f

    cmpg-float v2, v2, v4

    if-eqz v2, :cond_5

    .line 434
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v5, Landroid/text/style/RelativeSizeSpan;

    iget v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->proportion:F

    invoke-direct {v5, v6}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    iget v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v5, v0, v1, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 435
    iput v4, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->proportion:F

    .line 437
    :cond_5
    iget v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->xProportion:F

    cmpg-float v2, v2, v4

    if-eqz v2, :cond_6

    .line 438
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v5, Landroid/text/style/ScaleXSpan;

    iget v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->xProportion:F

    invoke-direct {v5, v6}, Landroid/text/style/ScaleXSpan;-><init>(F)V

    iget v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v5, v0, v1, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 439
    iput v4, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->xProportion:F

    .line 441
    :cond_6
    iget-boolean v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isStrikethrough:Z

    if-eqz v2, :cond_7

    .line 442
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v4, Landroid/text/style/StrikethroughSpan;

    invoke-direct {v4}, Landroid/text/style/StrikethroughSpan;-><init>()V

    iget v5, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v4, v0, v1, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 443
    iput-boolean v3, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isStrikethrough:Z

    .line 445
    :cond_7
    iget-boolean v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isUnderline:Z

    if-eqz v2, :cond_8

    .line 446
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v4, Landroid/text/style/UnderlineSpan;

    invoke-direct {v4}, Landroid/text/style/UnderlineSpan;-><init>()V

    iget v5, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v4, v0, v1, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 447
    iput-boolean v3, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isUnderline:Z

    .line 449
    :cond_8
    iget-boolean v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isSuperscript:Z

    if-eqz v2, :cond_9

    .line 450
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v4, Landroid/text/style/SuperscriptSpan;

    invoke-direct {v4}, Landroid/text/style/SuperscriptSpan;-><init>()V

    iget v5, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v4, v0, v1, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 451
    iput-boolean v3, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isSuperscript:Z

    .line 453
    :cond_9
    iget-boolean v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isSubscript:Z

    if-eqz v2, :cond_a

    .line 454
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v4, Landroid/text/style/SubscriptSpan;

    invoke-direct {v4}, Landroid/text/style/SubscriptSpan;-><init>()V

    iget v5, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v4, v0, v1, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 455
    iput-boolean v3, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isSubscript:Z

    .line 457
    :cond_a
    iget-boolean v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isBold:Z

    if-eqz v2, :cond_b

    .line 458
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v4, Landroid/text/style/StyleSpan;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Landroid/text/style/StyleSpan;-><init>(I)V

    iget v5, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v4, v0, v1, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 459
    iput-boolean v3, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isBold:Z

    .line 461
    :cond_b
    iget-boolean v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isItalic:Z

    if-eqz v2, :cond_c

    .line 462
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v4, Landroid/text/style/StyleSpan;

    const/4 v5, 0x2

    invoke-direct {v4, v5}, Landroid/text/style/StyleSpan;-><init>(I)V

    iget v5, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v4, v0, v1, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 463
    iput-boolean v3, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isItalic:Z

    .line 465
    :cond_c
    iget-boolean v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isBoldItalic:Z

    if-eqz v2, :cond_d

    .line 466
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v4, Landroid/text/style/StyleSpan;

    const/4 v5, 0x3

    invoke-direct {v4, v5}, Landroid/text/style/StyleSpan;-><init>(I)V

    iget v5, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v4, v0, v1, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 467
    iput-boolean v3, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isBoldItalic:Z

    .line 469
    :cond_d
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->fontFamily:Ljava/lang/String;

    const/4 v4, 0x0

    if-eqz v2, :cond_e

    .line 470
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v5, Landroid/text/style/TypefaceSpan;

    iget-object v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->fontFamily:Ljava/lang/String;

    invoke-direct {v5, v6}, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V

    iget v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v5, v0, v1, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 471
    move-object v2, v4

    check-cast v2, Ljava/lang/String;

    iput-object v4, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->fontFamily:Ljava/lang/String;

    .line 473
    :cond_e
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->align:Landroid/text/Layout$Alignment;

    if-eqz v2, :cond_10

    .line 474
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v5, Landroid/text/style/AlignmentSpan$Standard;

    iget-object v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->align:Landroid/text/Layout$Alignment;

    if-nez v6, :cond_f

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_f
    invoke-direct {v5, v6}, Landroid/text/style/AlignmentSpan$Standard;-><init>(Landroid/text/Layout$Alignment;)V

    iget v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v5, v0, v1, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 475
    move-object v2, v4

    check-cast v2, Landroid/text/Layout$Alignment;

    iput-object v4, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->align:Landroid/text/Layout$Alignment;

    .line 477
    :cond_10
    iget-boolean v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->imageIsBitmap:Z

    if-nez v2, :cond_11

    iget-boolean v5, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->imageIsDrawable:Z

    if-nez v5, :cond_11

    iget-boolean v5, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->imageIsUri:Z

    if-nez v5, :cond_11

    iget-boolean v5, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->imageIsResourceId:Z

    if-eqz v5, :cond_18

    :cond_11
    if-eqz v2, :cond_13

    .line 479
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v5, Landroid/text/style/ImageSpan;

    invoke-static {}, Lcom/tamsiree/rxkit/RxTool;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v7, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->bitmap:Landroid/graphics/Bitmap;

    if-nez v7, :cond_12

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_12
    invoke-direct {v5, v6, v7}, Landroid/text/style/ImageSpan;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;)V

    iget v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v5, v0, v1, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 480
    move-object v2, v4

    check-cast v2, Landroid/graphics/Bitmap;

    iput-object v4, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->bitmap:Landroid/graphics/Bitmap;

    .line 481
    iput-boolean v3, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->imageIsBitmap:Z

    goto :goto_0

    .line 482
    :cond_13
    iget-boolean v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->imageIsDrawable:Z

    if-eqz v2, :cond_15

    .line 483
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v5, Landroid/text/style/ImageSpan;

    iget-object v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->drawable:Landroid/graphics/drawable/Drawable;

    if-nez v6, :cond_14

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_14
    invoke-direct {v5, v6}, Landroid/text/style/ImageSpan;-><init>(Landroid/graphics/drawable/Drawable;)V

    iget v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v5, v0, v1, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 484
    move-object v2, v4

    check-cast v2, Landroid/graphics/drawable/Drawable;

    iput-object v4, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->drawable:Landroid/graphics/drawable/Drawable;

    .line 485
    iput-boolean v3, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->imageIsDrawable:Z

    goto :goto_0

    .line 486
    :cond_15
    iget-boolean v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->imageIsUri:Z

    if-eqz v2, :cond_17

    .line 487
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v5, Landroid/text/style/ImageSpan;

    invoke-static {}, Lcom/tamsiree/rxkit/RxTool;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v7, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->uri:Landroid/net/Uri;

    if-nez v7, :cond_16

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_16
    invoke-direct {v5, v6, v7}, Landroid/text/style/ImageSpan;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    iget v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v5, v0, v1, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 488
    move-object v2, v4

    check-cast v2, Landroid/net/Uri;

    iput-object v4, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->uri:Landroid/net/Uri;

    .line 489
    iput-boolean v3, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->imageIsUri:Z

    goto :goto_0

    .line 491
    :cond_17
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v5, Landroid/text/style/ImageSpan;

    invoke-static {}, Lcom/tamsiree/rxkit/RxTool;->getContext()Landroid/content/Context;

    move-result-object v6

    iget v7, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->resourceId:I

    invoke-direct {v5, v6, v7}, Landroid/text/style/ImageSpan;-><init>(Landroid/content/Context;I)V

    iget v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v5, v0, v1, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 492
    iput v3, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->resourceId:I

    .line 493
    iput-boolean v3, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->imageIsResourceId:Z

    .line 496
    :cond_18
    :goto_0
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->clickSpan:Landroid/text/style/ClickableSpan;

    if-eqz v2, :cond_19

    .line 497
    iget-object v5, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    iget v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v5, v2, v0, v1, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 498
    move-object v2, v4

    check-cast v2, Landroid/text/style/ClickableSpan;

    iput-object v4, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->clickSpan:Landroid/text/style/ClickableSpan;

    .line 500
    :cond_19
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->url:Ljava/lang/String;

    if-eqz v2, :cond_1a

    .line 501
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v5, Landroid/text/style/URLSpan;

    iget-object v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->url:Ljava/lang/String;

    invoke-direct {v5, v6}, Landroid/text/style/URLSpan;-><init>(Ljava/lang/String;)V

    iget v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v5, v0, v1, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 502
    move-object v2, v4

    check-cast v2, Ljava/lang/String;

    iput-object v4, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->url:Ljava/lang/String;

    .line 504
    :cond_1a
    iget-boolean v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isBlur:Z

    if-eqz v2, :cond_1b

    .line 505
    iget-object v2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    new-instance v4, Landroid/text/style/MaskFilterSpan;

    new-instance v5, Landroid/graphics/BlurMaskFilter;

    iget v6, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->radius:F

    iget-object v7, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->style:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v5, v6, v7}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    check-cast v5, Landroid/graphics/MaskFilter;

    invoke-direct {v4, v5}, Landroid/text/style/MaskFilterSpan;-><init>(Landroid/graphics/MaskFilter;)V

    iget v5, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    invoke-virtual {v2, v4, v0, v1, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 506
    iput-boolean v3, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isBlur:Z

    :cond_1b
    const/16 v0, 0x21

    .line 508
    iput v0, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    return-void
.end method


# virtual methods
.method public final append(Ljava/lang/CharSequence;)Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 1

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 384
    invoke-direct {p0}, Lcom/tamsiree/rxkit/RxTextTool$Builder;->setSpan()V

    .line 385
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->text:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public final create()Landroid/text/SpannableStringBuilder;
    .locals 1

    .line 395
    invoke-direct {p0}, Lcom/tamsiree/rxkit/RxTextTool$Builder;->setSpan()V

    .line 396
    iget-object v0, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    return-object v0
.end method

.method public final into(Landroid/widget/TextView;)V
    .locals 1

    .line 400
    invoke-direct {p0}, Lcom/tamsiree/rxkit/RxTextTool$Builder;->setSpan()V

    if-eqz p1, :cond_0

    .line 402
    iget-object v0, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->mBuilder:Landroid/text/SpannableStringBuilder;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public final setAlign(Landroid/text/Layout$Alignment;)Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 0

    .line 276
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->align:Landroid/text/Layout$Alignment;

    return-object p0
.end method

.method public final setBackgroundColor(I)Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 0

    .line 113
    iput p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->backgroundColor:I

    return-object p0
.end method

.method public final setBitmap(Landroid/graphics/Bitmap;)Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 1

    const-string v0, "bitmap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 287
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->bitmap:Landroid/graphics/Bitmap;

    const/4 p1, 0x1

    .line 288
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->imageIsBitmap:Z

    return-object p0
.end method

.method public final setBlur(FLandroid/graphics/BlurMaskFilter$Blur;)Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 0

    .line 371
    iput p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->radius:F

    .line 372
    iput-object p2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->style:Landroid/graphics/BlurMaskFilter$Blur;

    const/4 p1, 0x1

    .line 373
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isBlur:Z

    return-object p0
.end method

.method public final setBold()Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 1

    const/4 v0, 0x1

    .line 224
    iput-boolean v0, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isBold:Z

    return-object p0
.end method

.method public final setBoldItalic()Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 1

    const/4 v0, 0x1

    .line 244
    iput-boolean v0, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isBoldItalic:Z

    return-object p0
.end method

.method public final setBullet(II)Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 0

    .line 150
    iput p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->gapWidth:I

    .line 151
    iput p2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->bulletColor:I

    const/4 p1, 0x1

    .line 152
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isBullet:Z

    return-object p0
.end method

.method public final setClickSpan(Landroid/text/style/ClickableSpan;)Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 1

    const-string v0, "clickSpan"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 337
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->clickSpan:Landroid/text/style/ClickableSpan;

    return-object p0
.end method

.method public final setDrawable(Landroid/graphics/drawable/Drawable;)Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 1

    const-string v0, "drawable"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 299
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->drawable:Landroid/graphics/drawable/Drawable;

    const/4 p1, 0x1

    .line 300
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->imageIsDrawable:Z

    return-object p0
.end method

.method public final setFlag(I)Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 0

    .line 91
    iput p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->flag:I

    return-object p0
.end method

.method public final setFontFamily(Ljava/lang/String;)Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 0

    .line 260
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->fontFamily:Ljava/lang/String;

    return-object p0
.end method

.method public final setForegroundColor(I)Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 0

    .line 102
    iput p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->foregroundColor:I

    return-object p0
.end method

.method public final setItalic()Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 1

    const/4 v0, 0x1

    .line 234
    iput-boolean v0, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isItalic:Z

    return-object p0
.end method

.method public final setLeadingMargin(II)Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 0

    .line 136
    iput p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->first:I

    .line 137
    iput p2, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->rest:I

    const/4 p1, 0x1

    .line 138
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isLeadingMargin:Z

    return-object p0
.end method

.method public final setProportion(F)Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 0

    .line 163
    iput p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->proportion:F

    return-object p0
.end method

.method public final setQuoteColor(I)Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 0

    .line 124
    iput p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->quoteColor:I

    return-object p0
.end method

.method public final setResourceId(I)Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 0

    .line 323
    iput p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->resourceId:I

    const/4 p1, 0x1

    .line 324
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->imageIsResourceId:Z

    return-object p0
.end method

.method public final setStrikethrough()Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 1

    const/4 v0, 0x1

    .line 184
    iput-boolean v0, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isStrikethrough:Z

    return-object p0
.end method

.method public final setSubscript()Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 1

    const/4 v0, 0x1

    .line 214
    iput-boolean v0, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isSubscript:Z

    return-object p0
.end method

.method public final setSuperscript()Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 1

    const/4 v0, 0x1

    .line 204
    iput-boolean v0, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isSuperscript:Z

    return-object p0
.end method

.method public final setUnderline()Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 1

    const/4 v0, 0x1

    .line 194
    iput-boolean v0, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->isUnderline:Z

    return-object p0
.end method

.method public final setUri(Landroid/net/Uri;)Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 1

    const-string v0, "uri"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 311
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->uri:Landroid/net/Uri;

    const/4 p1, 0x1

    .line 312
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->imageIsUri:Z

    return-object p0
.end method

.method public final setUrl(Ljava/lang/String;)Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 1

    const-string v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 350
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->url:Ljava/lang/String;

    return-object p0
.end method

.method public final setXProportion(F)Lcom/tamsiree/rxkit/RxTextTool$Builder;
    .locals 0

    .line 174
    iput p1, p0, Lcom/tamsiree/rxkit/RxTextTool$Builder;->xProportion:F

    return-object p0
.end method
