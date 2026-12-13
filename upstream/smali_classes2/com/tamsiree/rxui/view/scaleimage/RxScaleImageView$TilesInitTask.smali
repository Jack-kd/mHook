.class Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;
.super Landroid/os/AsyncTask;
.source "RxScaleImageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TilesInitTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "[I>;"
    }
.end annotation


# instance fields
.field private final contextRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private decoder:Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;

.field private final decoderFactoryRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory<",
            "+",
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;",
            ">;>;"
        }
    .end annotation
.end field

.field private exception:Ljava/lang/Exception;

.field private final source:Landroid/net/Uri;

.field private final viewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/content/Context;Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;Landroid/net/Uri;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;",
            "Landroid/content/Context;",
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory<",
            "+",
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;",
            ">;",
            "Landroid/net/Uri;",
            ")V"
        }
    .end annotation

    .line 2659
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 2660
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;->viewRef:Ljava/lang/ref/WeakReference;

    .line 2661
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;->contextRef:Ljava/lang/ref/WeakReference;

    .line 2662
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;->decoderFactoryRef:Ljava/lang/ref/WeakReference;

    .line 2663
    iput-object p4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;->source:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2651
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;->doInBackground([Ljava/lang/Void;)[I

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)[I
    .locals 5

    .line 2669
    :try_start_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;->source:Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2670
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;->contextRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    .line 2671
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;->decoderFactoryRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;

    .line 2672
    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;->viewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    if-eqz v2, :cond_1

    .line 2674
    const-string v3, "TilesInitTask.doInBackground"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2675
    invoke-interface {v1}, Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;->make()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;

    iput-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;->decoder:Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;

    .line 2676
    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;->source:Landroid/net/Uri;

    invoke-interface {v1, v0, v3}, Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;->init(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Point;

    move-result-object v1

    .line 2677
    iget v3, v1, Landroid/graphics/Point;->x:I

    .line 2678
    iget v1, v1, Landroid/graphics/Point;->y:I

    .line 2679
    invoke-static {v2, v0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    .line 2680
    invoke-static {v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/Rect;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2681
    invoke-static {v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    .line 2682
    invoke-static {v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    .line 2684
    :cond_0
    filled-new-array {v3, v1, p1}, [I

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 2687
    invoke-static {}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5500()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Failed to initialise bitmap decoder"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2688
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;->exception:Ljava/lang/Exception;

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 2651
    check-cast p1, [I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;->onPostExecute([I)V

    return-void
.end method

.method protected onPostExecute([I)V
    .locals 5

    .line 2695
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;->viewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    if-eqz v0, :cond_1

    .line 2697
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;->decoder:Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;

    if-eqz v1, :cond_0

    if-eqz p1, :cond_0

    array-length v2, p1

    const/4 v3, 0x3

    if-ne v2, v3, :cond_0

    const/4 v2, 0x0

    .line 2698
    aget v2, p1, v2

    const/4 v3, 0x1

    aget v3, p1, v3

    const/4 v4, 0x2

    aget p1, p1, v4

    invoke-static {v0, v1, v2, v3, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5600(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;III)V

    return-void

    .line 2699
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;->exception:Ljava/lang/Exception;

    if-eqz p1, :cond_1

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 2700
    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;

    move-result-object p1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TilesInitTask;->exception:Ljava/lang/Exception;

    invoke-interface {p1, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;->onImageLoadError(Ljava/lang/Exception;)V

    :cond_1
    return-void
.end method
