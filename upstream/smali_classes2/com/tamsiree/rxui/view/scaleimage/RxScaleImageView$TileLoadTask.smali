.class Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;
.super Landroid/os/AsyncTask;
.source "RxScaleImageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TileLoadTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field private final decoderRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;",
            ">;"
        }
    .end annotation
.end field

.field private exception:Ljava/lang/Exception;

.field private final tileRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;",
            ">;"
        }
    .end annotation
.end field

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
.method constructor <init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)V
    .locals 1

    .line 2715
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 2716
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;->viewRef:Ljava/lang/ref/WeakReference;

    .line 2717
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;->decoderRef:Ljava/lang/ref/WeakReference;

    .line 2718
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;->tileRef:Ljava/lang/ref/WeakReference;

    const/4 p1, 0x1

    .line 2719
    invoke-static {p3, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4002(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;Z)Z

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;
    .locals 5

    .line 2725
    :try_start_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;->viewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    .line 2726
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;->decoderRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;

    .line 2727
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;->tileRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    if-eqz p1, :cond_1

    .line 2728
    invoke-interface {v0}, Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;->isReady()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2729
    const-string v2, "TileLoadTask.doInBackground, tile.sRect=%s, tile.sampleSize=%d"

    invoke-static {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4100(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v3

    invoke-static {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {p1, v2, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2730
    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 2732
    :try_start_1
    invoke-static {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4100(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v3

    invoke-static {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$5000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v4

    invoke-static {p1, v3, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5900(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 2733
    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/Rect;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 2734
    invoke-static {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$5000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object v3

    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->left:I

    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/Rect;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {v3, v4, p1}, Landroid/graphics/Rect;->offset(II)V

    .line 2736
    :cond_0
    invoke-static {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$5000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)Landroid/graphics/Rect;

    move-result-object p1

    invoke-static {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;)I

    move-result v1

    invoke-interface {v0, p1, v1}, Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageRegionDecoder;->decodeRegion(Landroid/graphics/Rect;I)Landroid/graphics/Bitmap;

    move-result-object p1

    monitor-exit v2

    return-object p1

    :catchall_0
    move-exception p1

    .line 2737
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1

    :cond_1
    if-eqz v1, :cond_2

    const/4 p1, 0x0

    .line 2739
    invoke-static {v1, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4002(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;Z)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2745
    invoke-static {}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5500()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Failed to decode tile - OutOfMemoryError"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2746
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;->exception:Ljava/lang/Exception;

    goto :goto_0

    :catch_1
    move-exception p1

    .line 2742
    invoke-static {}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5500()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Failed to decode tile"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2743
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;->exception:Ljava/lang/Exception;

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2709
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;->doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 2753
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;->viewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    .line 2754
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;->tileRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    if-eqz p1, :cond_0

    .line 2757
    invoke-static {v1, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$502(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    const/4 p1, 0x0

    .line 2758
    invoke-static {v1, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;->access$4002(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Tile;Z)Z

    .line 2759
    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)V

    return-void

    .line 2760
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;->exception:Ljava/lang/Exception;

    if-eqz p1, :cond_1

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 2761
    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;

    move-result-object p1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;->exception:Ljava/lang/Exception;

    invoke-interface {p1, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;->onTileLoadError(Ljava/lang/Exception;)V

    :cond_1
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 2709
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$TileLoadTask;->onPostExecute(Landroid/graphics/Bitmap;)V

    return-void
.end method
