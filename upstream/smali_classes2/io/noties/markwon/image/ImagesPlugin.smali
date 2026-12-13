.class public Lio/noties/markwon/image/ImagesPlugin;
.super Lio/noties/markwon/AbstractMarkwonPlugin;
.source "ImagesPlugin.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/noties/markwon/image/ImagesPlugin$ErrorHandler;,
        Lio/noties/markwon/image/ImagesPlugin$PlaceholderProvider;,
        Lio/noties/markwon/image/ImagesPlugin$ImagesConfigure;
    }
.end annotation


# instance fields
.field private final builder:Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 79
    new-instance v0, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;

    invoke-direct {v0}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;-><init>()V

    invoke-direct {p0, v0}, Lio/noties/markwon/image/ImagesPlugin;-><init>(Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;)V

    return-void
.end method

.method constructor <init>(Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;)V
    .locals 0

    .line 84
    invoke-direct {p0}, Lio/noties/markwon/AbstractMarkwonPlugin;-><init>()V

    .line 85
    iput-object p1, p0, Lio/noties/markwon/image/ImagesPlugin;->builder:Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;

    return-void
.end method

.method public static create()Lio/noties/markwon/image/ImagesPlugin;
    .locals 1

    .line 65
    new-instance v0, Lio/noties/markwon/image/ImagesPlugin;

    invoke-direct {v0}, Lio/noties/markwon/image/ImagesPlugin;-><init>()V

    return-object v0
.end method

.method public static create(Lio/noties/markwon/image/ImagesPlugin$ImagesConfigure;)Lio/noties/markwon/image/ImagesPlugin;
    .locals 1

    .line 70
    new-instance v0, Lio/noties/markwon/image/ImagesPlugin;

    invoke-direct {v0}, Lio/noties/markwon/image/ImagesPlugin;-><init>()V

    .line 71
    invoke-interface {p0, v0}, Lio/noties/markwon/image/ImagesPlugin$ImagesConfigure;->configureImages(Lio/noties/markwon/image/ImagesPlugin;)V

    return-object v0
.end method


# virtual methods
.method public addMediaDecoder(Lio/noties/markwon/image/MediaDecoder;)Lio/noties/markwon/image/ImagesPlugin;
    .locals 1

    .line 121
    iget-object v0, p0, Lio/noties/markwon/image/ImagesPlugin;->builder:Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;

    invoke-virtual {v0, p1}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->addMediaDecoder(Lio/noties/markwon/image/MediaDecoder;)V

    return-object p0
.end method

.method public addSchemeHandler(Lio/noties/markwon/image/SchemeHandler;)Lio/noties/markwon/image/ImagesPlugin;
    .locals 1

    .line 109
    iget-object v0, p0, Lio/noties/markwon/image/ImagesPlugin;->builder:Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;

    invoke-virtual {v0, p1}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->addSchemeHandler(Lio/noties/markwon/image/SchemeHandler;)V

    return-object p0
.end method

.method public afterSetText(Landroid/widget/TextView;)V
    .locals 0

    .line 192
    invoke-static {p1}, Lio/noties/markwon/image/AsyncDrawableScheduler;->schedule(Landroid/widget/TextView;)V

    return-void
.end method

.method public beforeSetText(Landroid/widget/TextView;Landroid/text/Spanned;)V
    .locals 0

    .line 187
    invoke-static {p1}, Lio/noties/markwon/image/AsyncDrawableScheduler;->unschedule(Landroid/widget/TextView;)V

    return-void
.end method

.method public configureConfiguration(Lio/noties/markwon/MarkwonConfiguration$Builder;)V
    .locals 1

    .line 177
    iget-object v0, p0, Lio/noties/markwon/image/ImagesPlugin;->builder:Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;

    invoke-virtual {v0}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->build()Lio/noties/markwon/image/AsyncDrawableLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/noties/markwon/MarkwonConfiguration$Builder;->asyncDrawableLoader(Lio/noties/markwon/image/AsyncDrawableLoader;)Lio/noties/markwon/MarkwonConfiguration$Builder;

    return-void
.end method

.method public configureSpansFactory(Lio/noties/markwon/MarkwonSpansFactory$Builder;)V
    .locals 2

    .line 182
    const-class v0, Lorg/commonmark/node/Image;

    new-instance v1, Lio/noties/markwon/image/ImageSpanFactory;

    invoke-direct {v1}, Lio/noties/markwon/image/ImageSpanFactory;-><init>()V

    invoke-interface {p1, v0, v1}, Lio/noties/markwon/MarkwonSpansFactory$Builder;->setFactory(Ljava/lang/Class;Lio/noties/markwon/SpanFactory;)Lio/noties/markwon/MarkwonSpansFactory$Builder;

    return-void
.end method

.method public defaultMediaDecoder(Lio/noties/markwon/image/MediaDecoder;)Lio/noties/markwon/image/ImagesPlugin;
    .locals 1

    .line 134
    iget-object v0, p0, Lio/noties/markwon/image/ImagesPlugin;->builder:Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;

    invoke-virtual {v0, p1}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->defaultMediaDecoder(Lio/noties/markwon/image/MediaDecoder;)V

    return-object p0
.end method

.method public errorHandler(Lio/noties/markwon/image/ImagesPlugin$ErrorHandler;)Lio/noties/markwon/image/ImagesPlugin;
    .locals 1

    .line 171
    iget-object v0, p0, Lio/noties/markwon/image/ImagesPlugin;->builder:Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;

    invoke-virtual {v0, p1}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->errorHandler(Lio/noties/markwon/image/ImagesPlugin$ErrorHandler;)V

    return-object p0
.end method

.method public executorService(Ljava/util/concurrent/ExecutorService;)Lio/noties/markwon/image/ImagesPlugin;
    .locals 1

    .line 95
    iget-object v0, p0, Lio/noties/markwon/image/ImagesPlugin;->builder:Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;

    invoke-virtual {v0, p1}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->executorService(Ljava/util/concurrent/ExecutorService;)V

    return-object p0
.end method

.method public placeholderProvider(Lio/noties/markwon/image/ImagesPlugin$PlaceholderProvider;)Lio/noties/markwon/image/ImagesPlugin;
    .locals 1

    .line 161
    iget-object v0, p0, Lio/noties/markwon/image/ImagesPlugin;->builder:Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;

    invoke-virtual {v0, p1}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->placeholderProvider(Lio/noties/markwon/image/ImagesPlugin$PlaceholderProvider;)V

    return-object p0
.end method

.method public removeMediaDecoder(Ljava/lang/String;)Lio/noties/markwon/image/ImagesPlugin;
    .locals 1

    .line 152
    iget-object v0, p0, Lio/noties/markwon/image/ImagesPlugin;->builder:Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;

    invoke-virtual {v0, p1}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->removeMediaDecoder(Ljava/lang/String;)V

    return-object p0
.end method

.method public removeSchemeHandler(Ljava/lang/String;)Lio/noties/markwon/image/ImagesPlugin;
    .locals 1

    .line 143
    iget-object v0, p0, Lio/noties/markwon/image/ImagesPlugin;->builder:Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;

    invoke-virtual {v0, p1}, Lio/noties/markwon/image/AsyncDrawableLoaderBuilder;->removeSchemeHandler(Ljava/lang/String;)V

    return-object p0
.end method
