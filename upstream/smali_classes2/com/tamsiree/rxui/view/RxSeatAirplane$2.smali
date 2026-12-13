.class Lcom/tamsiree/rxui/view/RxSeatAirplane$2;
.super Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;
.source "RxSeatAirplane.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/RxSeatAirplane;->initPaint()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxSeatAirplane;Landroid/app/Activity;)V
    .locals 0

    .line 198
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;-><init>(Lcom/tamsiree/rxui/view/RxSeatAirplane;Landroid/app/Activity;)V

    return-void
.end method


# virtual methods
.method public Touch(FF)V
    .locals 9

    .line 234
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$100(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 235
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-virtual {p1, v1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->startAnim(Z)V

    return-void

    .line 239
    :cond_0
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 242
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$400(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 243
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 244
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/RectF;

    .line 248
    invoke-virtual {v3, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 250
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v5}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$500(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Ljava/util/HashMap;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 252
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$500(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Ljava/util/HashMap;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    sget-object v5, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;->Selected:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    if-eq v3, v5, :cond_1

    .line 253
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$500(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Ljava/util/HashMap;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 254
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$600(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Ljava/util/HashMap;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-virtual {v3}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->invalidate()V

    goto :goto_0

    .line 260
    :cond_2
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v5}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$500(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Ljava/util/HashMap;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/HashMap;->size()I

    move-result v5

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    .line 261
    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$700(Lcom/tamsiree/rxui/view/RxSeatAirplane;)I

    move-result v6

    if-lt v5, v6, :cond_3

    .line 262
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Choose a maximum of "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    .line 263
    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$700(Lcom/tamsiree/rxui/view/RxSeatAirplane;)I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 262
    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 264
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 268
    :cond_3
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v5}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$800(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Ljava/util/HashMap;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 269
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v5}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$500(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Ljava/util/HashMap;

    move-result-object v5

    sget-object v6, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;->Selecting:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    invoke-virtual {v5, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    iget v5, v3, Landroid/graphics/RectF;->top:F

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$900(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result v6

    div-float/2addr v5, v6

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    .line 273
    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$300(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Landroid/graphics/RectF;

    move-result-object v6

    iget v6, v6, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v6

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$300(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Landroid/graphics/RectF;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    const v7, 0x3f4ccccd    # 0.8f

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    .line 274
    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$200(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result v6

    iget-object v8, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v8}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$900(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result v8

    div-float/2addr v6, v8

    add-float/2addr v5, v6

    iput v5, v0, Landroid/graphics/RectF;->top:F

    .line 275
    iget v5, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$900(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result v6

    div-float/2addr v5, v6

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    .line 276
    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$300(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Landroid/graphics/RectF;

    move-result-object v6

    iget v6, v6, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v6

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$300(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Landroid/graphics/RectF;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    .line 277
    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$200(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result v6

    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v7}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$900(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result v7

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    iput v5, v0, Landroid/graphics/RectF;->bottom:F

    .line 278
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$900(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result v6

    div-float/2addr v5, v6

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v6

    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v7}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$900(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result v7

    div-float/2addr v6, v7

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    sub-float/2addr v5, v6

    .line 279
    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v6

    iget-object v8, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v8}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$900(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result v8

    div-float/2addr v6, v8

    div-float/2addr v6, v7

    sub-float/2addr v5, v6

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    .line 280
    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$300(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Landroid/graphics/RectF;

    move-result-object v6

    iget v6, v6, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v6

    iput v5, v0, Landroid/graphics/RectF;->left:F

    .line 281
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$900(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result v6

    div-float/2addr v5, v6

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v6

    iget-object v8, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v8}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$900(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result v8

    div-float/2addr v6, v8

    div-float/2addr v6, v7

    add-float/2addr v5, v6

    .line 282
    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$900(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result v6

    div-float/2addr v3, v6

    div-float/2addr v3, v7

    sub-float/2addr v5, v3

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    .line 283
    invoke-static {v3}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$300(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Landroid/graphics/RectF;

    move-result-object v3

    iget v3, v3, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v3

    iput v5, v0, Landroid/graphics/RectF;->right:F

    .line 286
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$600(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Ljava/util/HashMap;

    move-result-object v3

    invoke-virtual {v3, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-virtual {v3}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->invalidate()V

    goto/16 :goto_0

    :cond_4
    return-void
.end method

.method public moveDirection(Landroid/view/View;IFF)V
    .locals 0

    return-void
.end method

.method public moveOver()V
    .locals 0

    return-void
.end method

.method public moveUpAndDownDistance(Landroid/view/MotionEvent;II)V
    .locals 3

    .line 209
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$100(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result p1

    const/4 p2, 0x0

    cmpl-float p1, p1, p2

    if-lez p1, :cond_2

    .line 211
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$200(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result p1

    cmpl-float p1, p1, p2

    const/high16 v0, 0x40200000    # 2.5f

    if-ltz p1, :cond_0

    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$200(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result p1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$300(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$300(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    cmpg-float p1, p1, v1

    if-gtz p1, :cond_0

    .line 212
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$200(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result v1

    int-to-float p3, p3

    add-float/2addr v1, p3

    invoke-static {p1, v1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$202(Lcom/tamsiree/rxui/view/RxSeatAirplane;F)F

    .line 213
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->invalidate()V

    .line 215
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$200(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result p1

    cmpg-float p1, p1, p2

    if-gez p1, :cond_1

    .line 216
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {p1, p2}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$202(Lcom/tamsiree/rxui/view/RxSeatAirplane;F)F

    .line 218
    :cond_1
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$200(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F

    move-result p1

    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {p2}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$300(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Landroid/graphics/RectF;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p2

    iget-object p3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {p3}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$300(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Landroid/graphics/RectF;

    move-result-object p3

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p3

    mul-float/2addr p3, v0

    sub-float/2addr p2, p3

    cmpl-float p1, p1, p2

    if-lez p1, :cond_2

    .line 219
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$300(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Landroid/graphics/RectF;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p2

    iget-object p3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    invoke-static {p3}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$300(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Landroid/graphics/RectF;

    move-result-object p3

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p3

    mul-float/2addr p3, v0

    sub-float/2addr p2, p3

    invoke-static {p1, p2}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->access$202(Lcom/tamsiree/rxui/view/RxSeatAirplane;F)F

    :cond_2
    return-void
.end method
