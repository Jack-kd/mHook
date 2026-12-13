.class Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;
.super Ljava/lang/Object;
.source "AsyncDrawableLoaderImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->execute(Lio/noties/markwon/image/AsyncDrawable;)Ljava/util/concurrent/Future;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/noties/markwon/image/AsyncDrawableLoaderImpl;

.field final synthetic val$asyncDrawable:Lio/noties/markwon/image/AsyncDrawable;


# direct methods
.method constructor <init>(Lio/noties/markwon/image/AsyncDrawableLoaderImpl;Lio/noties/markwon/image/AsyncDrawable;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;->this$0:Lio/noties/markwon/image/AsyncDrawableLoaderImpl;

    iput-object p2, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;->val$asyncDrawable:Lio/noties/markwon/image/AsyncDrawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 85
    const-string v0, "Error closing inputStream"

    const-string v1, "MARKWON-IMAGE"

    .line 0
    const-string v2, "No media-decoder is found: "

    const-string v3, "No scheme-handler is found: "

    const-string v4, "No scheme is found: "

    .line 85
    iget-object v5, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;->val$asyncDrawable:Lio/noties/markwon/image/AsyncDrawable;

    invoke-virtual {v5}, Lio/noties/markwon/image/AsyncDrawable;->getDestination()Ljava/lang/String;

    move-result-object v5

    .line 87
    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    const/4 v7, 0x0

    .line 93
    :try_start_0
    invoke-virtual {v6}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_4

    .line 95
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-eqz v9, :cond_4

    .line 100
    iget-object v4, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;->this$0:Lio/noties/markwon/image/AsyncDrawableLoaderImpl;

    invoke-static {v4}, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->access$000(Lio/noties/markwon/image/AsyncDrawableLoaderImpl;)Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/noties/markwon/image/SchemeHandler;

    if-eqz v4, :cond_3

    .line 104
    invoke-virtual {v4, v5, v6}, Lio/noties/markwon/image/SchemeHandler;->handle(Ljava/lang/String;Landroid/net/Uri;)Lio/noties/markwon/image/ImageItem;

    move-result-object v3

    .line 107
    invoke-virtual {v3}, Lio/noties/markwon/image/ImageItem;->hasDecodingNeeded()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 109
    invoke-virtual {v3}, Lio/noties/markwon/image/ImageItem;->getAsWithDecodingNeeded()Lio/noties/markwon/image/ImageItem$WithDecodingNeeded;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 113
    :try_start_1
    iget-object v4, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;->this$0:Lio/noties/markwon/image/AsyncDrawableLoaderImpl;

    invoke-static {v4}, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->access$100(Lio/noties/markwon/image/AsyncDrawableLoaderImpl;)Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v3}, Lio/noties/markwon/image/ImageItem$WithDecodingNeeded;->contentType()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/noties/markwon/image/MediaDecoder;

    if-nez v4, :cond_0

    .line 116
    iget-object v4, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;->this$0:Lio/noties/markwon/image/AsyncDrawableLoaderImpl;

    invoke-static {v4}, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->access$200(Lio/noties/markwon/image/AsyncDrawableLoaderImpl;)Lio/noties/markwon/image/MediaDecoder;

    move-result-object v4

    :cond_0
    if-eqz v4, :cond_1

    .line 120
    invoke-virtual {v3}, Lio/noties/markwon/image/ImageItem$WithDecodingNeeded;->contentType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3}, Lio/noties/markwon/image/ImageItem$WithDecodingNeeded;->inputStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-virtual {v4, v2, v6}, Lio/noties/markwon/image/MediaDecoder;->decode(Ljava/lang/String;Ljava/io/InputStream;)Landroid/graphics/drawable/Drawable;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 127
    :try_start_2
    invoke-virtual {v3}, Lio/noties/markwon/image/ImageItem$WithDecodingNeeded;->inputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto/16 :goto_1

    :catch_0
    move-exception v2

    .line 129
    :try_start_3
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto/16 :goto_1

    .line 123
    :cond_1
    :try_start_4
    new-instance v4, Ljava/lang/IllegalStateException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    move-exception v2

    .line 127
    :try_start_5
    invoke-virtual {v3}, Lio/noties/markwon/image/ImageItem$WithDecodingNeeded;->inputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catch_1
    move-exception v3

    .line 129
    :try_start_6
    invoke-static {v1, v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 131
    :goto_0
    throw v2

    .line 133
    :cond_2
    invoke-virtual {v3}, Lio/noties/markwon/image/ImageItem;->getAsWithResult()Lio/noties/markwon/image/ImageItem$WithResult;

    move-result-object v0

    invoke-virtual {v0}, Lio/noties/markwon/image/ImageItem$WithResult;->result()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    goto :goto_1

    .line 137
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 96
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception v0

    .line 141
    iget-object v2, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;->this$0:Lio/noties/markwon/image/AsyncDrawableLoaderImpl;

    invoke-static {v2}, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->access$300(Lio/noties/markwon/image/AsyncDrawableLoaderImpl;)Lio/noties/markwon/image/ImagesPlugin$ErrorHandler;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 142
    iget-object v1, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;->this$0:Lio/noties/markwon/image/AsyncDrawableLoaderImpl;

    invoke-static {v1}, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->access$300(Lio/noties/markwon/image/AsyncDrawableLoaderImpl;)Lio/noties/markwon/image/ImagesPlugin$ErrorHandler;

    move-result-object v1

    invoke-interface {v1, v5, v0}, Lio/noties/markwon/image/ImagesPlugin$ErrorHandler;->handleError(Ljava/lang/String;Ljava/lang/Throwable;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    goto :goto_1

    .line 145
    :cond_5
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error loading image: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    if-eqz v7, :cond_7

    .line 153
    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 156
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 157
    :cond_6
    invoke-static {v7}, Lio/noties/markwon/image/DrawableUtils;->applyIntrinsicBounds(Landroid/graphics/drawable/Drawable;)V

    .line 161
    :cond_7
    iget-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;->this$0:Lio/noties/markwon/image/AsyncDrawableLoaderImpl;

    invoke-static {v0}, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->access$500(Lio/noties/markwon/image/AsyncDrawableLoaderImpl;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1$1;

    invoke-direct {v1, p0, v7}, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1$1;-><init>(Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;->val$asyncDrawable:Lio/noties/markwon/image/AsyncDrawable;

    .line 175
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 161
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    return-void
.end method
