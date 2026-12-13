.class Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;
.super Ljava/lang/Object;
.source "AsyncDrawableLoaderBuilder.java"


# instance fields
.field defaultMediaDecoder:Lio/noties/markwon/image/MediaDecoder;

.field errorHandler:Lio/noties/markwon/image/ImagesPlugin$ErrorHandler;

.field executorService:Ljava/util/concurrent/ExecutorService;

.field isBuilt:Z

.field final mediaDecoders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/noties/markwon/image/MediaDecoder;",
            ">;"
        }
    .end annotation
.end field

.field placeholderProvider:Lio/noties/markwon/image/ImagesPlugin$PlaceholderProvider;

.field final schemeHandlers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/noties/markwon/image/SchemeHandler;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->schemeHandlers:Ljava/util/Map;

    .line 22
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->mediaDecoders:Ljava/util/Map;

    .line 34
    invoke-static {}, Lio/noties/markwon/image/data/DataUriSchemeHandler;->create()Lio/noties/markwon/image/data/DataUriSchemeHandler;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->addSchemeHandler(Lio/noties/markwon/image/SchemeHandler;)V

    .line 35
    invoke-static {}, Lio/noties/markwon/image/network/NetworkSchemeHandler;->create()Lio/noties/markwon/image/network/NetworkSchemeHandler;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->addSchemeHandler(Lio/noties/markwon/image/SchemeHandler;)V

    .line 38
    invoke-static {}, Lio/noties/markwon/image/svg/SvgSupport;->hasSvgSupport()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 39
    invoke-static {}, Lio/noties/markwon/image/svg/SvgMediaDecoder;->create()Lio/noties/markwon/image/svg/SvgMediaDecoder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->addMediaDecoder(Lio/noties/markwon/image/MediaDecoder;)V

    .line 42
    :cond_0
    invoke-static {}, Lio/noties/markwon/image/gif/GifSupport;->hasGifSupport()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 43
    invoke-static {}, Lio/noties/markwon/image/gif/GifMediaDecoder;->create()Lio/noties/markwon/image/gif/GifMediaDecoder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->addMediaDecoder(Lio/noties/markwon/image/MediaDecoder;)V

    .line 46
    :cond_1
    invoke-static {}, Lio/noties/markwon/image/DefaultMediaDecoder;->create()Lio/noties/markwon/image/DefaultMediaDecoder;

    move-result-object v0

    iput-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->defaultMediaDecoder:Lio/noties/markwon/image/MediaDecoder;

    return-void
.end method

.method private checkState()V
    .locals 2

    .line 114
    iget-boolean v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->isBuilt:Z

    if-nez v0, :cond_0

    return-void

    .line 115
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "ImagesPlugin has already been configured and cannot be modified any further"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method addMediaDecoder(Lio/noties/markwon/image/MediaDecoder;)V
    .locals 3

    .line 62
    invoke-direct {p0}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->checkState()V

    .line 63
    invoke-virtual {p1}, Lio/noties/markwon/image/MediaDecoder;->supportedTypes()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 64
    iget-object v2, p0, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->mediaDecoders:Ljava/util/Map;

    invoke-interface {v2, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method addSchemeHandler(Lio/noties/markwon/image/SchemeHandler;)V
    .locals 3

    .line 55
    invoke-direct {p0}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->checkState()V

    .line 56
    invoke-virtual {p1}, Lio/noties/markwon/image/SchemeHandler;->supportedSchemes()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 57
    iget-object v2, p0, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->schemeHandlers:Ljava/util/Map;

    invoke-interface {v2, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method build()Lio/noties/markwon/image/AsyncDrawableLoader;
    .locals 1

    .line 102
    invoke-direct {p0}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->checkState()V

    const/4 v0, 0x1

    .line 104
    iput-boolean v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->isBuilt:Z

    .line 106
    iget-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->executorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_0

    .line 107
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->executorService:Ljava/util/concurrent/ExecutorService;

    .line 110
    :cond_0
    new-instance v0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;

    invoke-direct {v0, p0}, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;-><init>(Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;)V

    return-object v0
.end method

.method defaultMediaDecoder(Lio/noties/markwon/image/MediaDecoder;)V
    .locals 0

    .line 69
    invoke-direct {p0}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->checkState()V

    .line 70
    iput-object p1, p0, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->defaultMediaDecoder:Lio/noties/markwon/image/MediaDecoder;

    return-void
.end method

.method errorHandler(Lio/noties/markwon/image/ImagesPlugin$ErrorHandler;)V
    .locals 0

    .line 95
    invoke-direct {p0}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->checkState()V

    .line 96
    iput-object p1, p0, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->errorHandler:Lio/noties/markwon/image/ImagesPlugin$ErrorHandler;

    return-void
.end method

.method executorService(Ljava/util/concurrent/ExecutorService;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->checkState()V

    .line 51
    iput-object p1, p0, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->executorService:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method placeholderProvider(Lio/noties/markwon/image/ImagesPlugin$PlaceholderProvider;)V
    .locals 0

    .line 87
    invoke-direct {p0}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->checkState()V

    .line 88
    iput-object p1, p0, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->placeholderProvider:Lio/noties/markwon/image/ImagesPlugin$PlaceholderProvider;

    return-void
.end method

.method removeMediaDecoder(Ljava/lang/String;)V
    .locals 1

    .line 79
    invoke-direct {p0}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->checkState()V

    .line 80
    iget-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->mediaDecoders:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method removeSchemeHandler(Ljava/lang/String;)V
    .locals 1

    .line 74
    invoke-direct {p0}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->checkState()V

    .line 75
    iget-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->schemeHandlers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
