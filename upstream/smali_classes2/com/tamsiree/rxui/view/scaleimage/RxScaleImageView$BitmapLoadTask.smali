.class Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;
.super Landroid/os/AsyncTask;
.source "RxScaleImageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BitmapLoadTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field private bitmap:Landroid/graphics/Bitmap;

.field private final contextRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private final decoderFactoryRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory<",
            "+",
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageDecoder;",
            ">;>;"
        }
    .end annotation
.end field

.field private exception:Ljava/lang/Exception;

.field private final preview:Z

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
.method constructor <init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/content/Context;Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;Landroid/net/Uri;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;",
            "Landroid/content/Context;",
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory<",
            "+",
            "Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageDecoder;",
            ">;",
            "Landroid/net/Uri;",
            "Z)V"
        }
    .end annotation

    .line 2779
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 2780
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->viewRef:Ljava/lang/ref/WeakReference;

    .line 2781
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->contextRef:Ljava/lang/ref/WeakReference;

    .line 2782
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->decoderFactoryRef:Ljava/lang/ref/WeakReference;

    .line 2783
    iput-object p4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->source:Landroid/net/Uri;

    .line 2784
    iput-boolean p5, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->preview:Z

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Integer;
    .locals 5

    .line 2790
    :try_start_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->source:Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2791
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->contextRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    .line 2792
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->decoderFactoryRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;

    .line 2793
    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->viewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    if-eqz v2, :cond_0

    .line 2795
    const-string v3, "BitmapLoadTask.doInBackground"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2796
    invoke-interface {v1}, Lcom/tamsiree/rxui/view/scaleimage/decoder/DecoderFactory;->make()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageDecoder;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->source:Landroid/net/Uri;

    invoke-interface {v1, v0, v3}, Lcom/tamsiree/rxui/view/scaleimage/decoder/ImageDecoder;->decode(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->bitmap:Landroid/graphics/Bitmap;

    .line 2797
    invoke-static {v2, v0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 2803
    invoke-static {}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5500()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Failed to load bitmap - OutOfMemoryError"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2804
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->exception:Ljava/lang/Exception;

    goto :goto_0

    :catch_1
    move-exception p1

    .line 2800
    invoke-static {}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5500()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Failed to load bitmap"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2801
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->exception:Ljava/lang/Exception;

    :cond_0
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2770
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Ljava/lang/Integer;)V
    .locals 3

    .line 2811
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->viewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    if-eqz v0, :cond_3

    .line 2813
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    if-eqz p1, :cond_1

    .line 2814
    iget-boolean v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->preview:Z

    if-eqz v2, :cond_0

    .line 2815
    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6100(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/Bitmap;)V

    return-void

    .line 2817
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v2, 0x0

    invoke-static {v0, v1, p1, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/Bitmap;IZ)V

    return-void

    .line 2819
    :cond_1
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->exception:Ljava/lang/Exception;

    if-eqz p1, :cond_3

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 2820
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->preview:Z

    if-eqz p1, :cond_2

    .line 2821
    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;

    move-result-object p1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->exception:Ljava/lang/Exception;

    invoke-interface {p1, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;->onPreviewLoadError(Ljava/lang/Exception;)V

    return-void

    .line 2823
    :cond_2
    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;

    move-result-object p1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->exception:Ljava/lang/Exception;

    invoke-interface {p1, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnImageEventListener;->onImageLoadError(Ljava/lang/Exception;)V

    :cond_3
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 2770
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$BitmapLoadTask;->onPostExecute(Ljava/lang/Integer;)V

    return-void
.end method
