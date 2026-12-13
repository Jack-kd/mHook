.class Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;
.super Ljava/lang/Object;
.source "RxTextAutoZoom.java"

# interfaces
.implements Lcom/tamsiree/rxui/view/RxTextAutoZoom$SizeTester;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/RxTextAutoZoom;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final textRect:Landroid/graphics/RectF;

.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxTextAutoZoom;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxTextAutoZoom;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->this$0:Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 193
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->textRect:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method public onTestSize(ILandroid/graphics/RectF;)I
    .locals 10

    .line 199
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->this$0:Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->access$000(Lcom/tamsiree/rxui/view/RxTextAutoZoom;)Landroid/text/TextPaint;

    move-result-object v0

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 200
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->this$0:Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 201
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->this$0:Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getMaxLines()I

    move-result p1

    const/4 v8, -0x1

    const/4 v9, 0x1

    if-ne p1, v9, :cond_0

    .line 203
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->textRect:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->this$0:Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->access$000(Lcom/tamsiree/rxui/view/RxTextAutoZoom;)Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontSpacing()F

    move-result v0

    iput v0, p1, Landroid/graphics/RectF;->bottom:F

    .line 204
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->textRect:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->this$0:Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->access$000(Lcom/tamsiree/rxui/view/RxTextAutoZoom;)Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    iput v0, p1, Landroid/graphics/RectF;->right:F

    goto :goto_1

    .line 206
    :cond_0
    new-instance v0, Landroid/text/StaticLayout;

    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->this$0:Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->access$000(Lcom/tamsiree/rxui/view/RxTextAutoZoom;)Landroid/text/TextPaint;

    move-result-object v2

    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->this$0:Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    .line 207
    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->access$100(Lcom/tamsiree/rxui/view/RxTextAutoZoom;)I

    move-result v3

    sget-object v4, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->this$0:Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->access$200(Lcom/tamsiree/rxui/view/RxTextAutoZoom;)F

    move-result v5

    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->this$0:Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    .line 208
    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->access$300(Lcom/tamsiree/rxui/view/RxTextAutoZoom;)F

    move-result v6

    const/4 v7, 0x1

    invoke-direct/range {v0 .. v7}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    .line 209
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->this$0:Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getMaxLines()I

    move-result p1

    if-eq p1, v8, :cond_1

    .line 210
    invoke-virtual {v0}, Landroid/text/StaticLayout;->getLineCount()I

    move-result p1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->this$0:Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->getMaxLines()I

    move-result v1

    if-le p1, v1, :cond_1

    return v9

    .line 213
    :cond_1
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->textRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/text/StaticLayout;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iput v1, p1, Landroid/graphics/RectF;->bottom:F

    const/4 p1, 0x0

    move v1, v8

    .line 215
    :goto_0
    invoke-virtual {v0}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v2

    if-ge p1, v2, :cond_3

    int-to-float v2, v1

    .line 216
    invoke-virtual {v0, p1}, Landroid/text/StaticLayout;->getLineWidth(I)F

    move-result v3

    cmpg-float v2, v2, v3

    if-gez v2, :cond_2

    .line 217
    invoke-virtual {v0, p1}, Landroid/text/StaticLayout;->getLineWidth(I)F

    move-result v1

    float-to-int v1, v1

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 220
    :cond_3
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->textRect:Landroid/graphics/RectF;

    int-to-float v0, v1

    iput v0, p1, Landroid/graphics/RectF;->right:F

    .line 222
    :goto_1
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->textRect:Landroid/graphics/RectF;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Landroid/graphics/RectF;->offsetTo(FF)V

    .line 223
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextAutoZoom$1;->textRect:Landroid/graphics/RectF;

    invoke-virtual {p2, p1}, Landroid/graphics/RectF;->contains(Landroid/graphics/RectF;)Z

    move-result p1

    if-eqz p1, :cond_4

    return v8

    :cond_4
    return v9
.end method
