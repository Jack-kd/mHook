.class Lio/noties/markwon/image/AsyncDrawableLoaderImpl;
.super Lio/noties/markwon/image/AsyncDrawableLoader;
.source "AsyncDrawableLoaderImpl.java"


# instance fields
.field private final defaultMediaDecoder:Lio/noties/markwon/image/MediaDecoder;

.field private final errorHandler:Lio/noties/markwon/image/ImagesPlugin$ErrorHandler;

.field private final executorService:Ljava/util/concurrent/ExecutorService;

.field private final handler:Landroid/os/Handler;

.field private final mediaDecoders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/noties/markwon/image/MediaDecoder;",
            ">;"
        }
    .end annotation
.end field

.field private final placeholderProvider:Lio/noties/markwon/image/ImagesPlugin$PlaceholderProvider;

.field private final requests:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lio/noties/markwon/image/AsyncDrawable;",
            "Ljava/util/concurrent/Future<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final schemeHandlers:Ljava/util/Map;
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
.method constructor <init>(Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;)V
    .locals 2

    .line 37
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {p0, p1, v0}, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;-><init>(Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;Landroid/os/Handler;)V

    return-void
.end method

.method constructor <init>(Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;Landroid/os/Handler;)V
    .locals 2

    .line 42
    invoke-direct {p0}, Lio/noties/markwon/image/AsyncDrawableLoader;-><init>()V

    .line 34
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->requests:Ljava/util/Map;

    .line 43
    iget-object v0, p1, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->executorService:Ljava/util/concurrent/ExecutorService;

    iput-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->executorService:Ljava/util/concurrent/ExecutorService;

    .line 44
    iget-object v0, p1, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->schemeHandlers:Ljava/util/Map;

    iput-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->schemeHandlers:Ljava/util/Map;

    .line 45
    iget-object v0, p1, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->mediaDecoders:Ljava/util/Map;

    iput-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->mediaDecoders:Ljava/util/Map;

    .line 46
    iget-object v0, p1, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->defaultMediaDecoder:Lio/noties/markwon/image/MediaDecoder;

    iput-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->defaultMediaDecoder:Lio/noties/markwon/image/MediaDecoder;

    .line 47
    iget-object v0, p1, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->placeholderProvider:Lio/noties/markwon/image/ImagesPlugin$PlaceholderProvider;

    iput-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->placeholderProvider:Lio/noties/markwon/image/ImagesPlugin$PlaceholderProvider;

    .line 48
    iget-object p1, p1, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->errorHandler:Lio/noties/markwon/image/ImagesPlugin$ErrorHandler;

    iput-object p1, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->errorHandler:Lio/noties/markwon/image/ImagesPlugin$ErrorHandler;

    .line 49
    iput-object p2, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->handler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lio/noties/markwon/image/AsyncDrawableLoaderImpl;)Ljava/util/Map;
    .locals 0

    .line 21
    iget-object p0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->schemeHandlers:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$100(Lio/noties/markwon/image/AsyncDrawableLoaderImpl;)Ljava/util/Map;
    .locals 0

    .line 21
    iget-object p0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->mediaDecoders:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$200(Lio/noties/markwon/image/AsyncDrawableLoaderImpl;)Lio/noties/markwon/image/MediaDecoder;
    .locals 0

    .line 21
    iget-object p0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->defaultMediaDecoder:Lio/noties/markwon/image/MediaDecoder;

    return-object p0
.end method

.method static synthetic access$300(Lio/noties/markwon/image/AsyncDrawableLoaderImpl;)Lio/noties/markwon/image/ImagesPlugin$ErrorHandler;
    .locals 0

    .line 21
    iget-object p0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->errorHandler:Lio/noties/markwon/image/ImagesPlugin$ErrorHandler;

    return-object p0
.end method

.method static synthetic access$400(Lio/noties/markwon/image/AsyncDrawableLoaderImpl;)Ljava/util/Map;
    .locals 0

    .line 21
    iget-object p0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->requests:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$500(Lio/noties/markwon/image/AsyncDrawableLoaderImpl;)Landroid/os/Handler;
    .locals 0

    .line 21
    iget-object p0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method private execute(Lio/noties/markwon/image/AsyncDrawable;)Ljava/util/concurrent/Future;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/noties/markwon/image/AsyncDrawable;",
            ")",
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation

    .line 81
    iget-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->executorService:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;

    invoke-direct {v1, p0, p1}, Lio/noties/markwon/image/AsyncDrawableLoaderImpl$1;-><init>(Lio/noties/markwon/image/AsyncDrawableLoaderImpl;Lio/noties/markwon/image/AsyncDrawable;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public cancel(Lio/noties/markwon/image/AsyncDrawable;)V
    .locals 2

    .line 63
    iget-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->requests:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Future;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 65
    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 68
    :cond_0
    iget-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public load(Lio/noties/markwon/image/AsyncDrawable;)V
    .locals 2

    .line 54
    iget-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->requests:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Future;

    if-nez v0, :cond_0

    .line 56
    iget-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->requests:Ljava/util/Map;

    invoke-direct {p0, p1}, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->execute(Lio/noties/markwon/image/AsyncDrawable;)Ljava/util/concurrent/Future;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public placeholder(Lio/noties/markwon/image/AsyncDrawable;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 74
    iget-object v0, p0, Lio/noties/markwon/image/AsyncDrawableLoaderImpl;->placeholderProvider:Lio/noties/markwon/image/ImagesPlugin$PlaceholderProvider;

    if-eqz v0, :cond_0

    .line 75
    invoke-interface {v0, p1}, Lio/noties/markwon/image/ImagesPlugin$PlaceholderProvider;->providePlaceholder(Lio/noties/markwon/image/AsyncDrawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
