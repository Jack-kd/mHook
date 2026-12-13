.class public final Lcom/tamsiree/rxkit/photomagic/RxMagic;
.super Ljava/lang/Object;
.source "RxMagic.kt"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;,
        Lcom/tamsiree/rxkit/photomagic/RxMagic$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000V\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010!\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u0018\u0000  2\u00020\u0001:\u0002\u001f B\u000f\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0017\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u00102\u0006\u0010\u0012\u001a\u00020\u0013H\u0083\u0002J\u0019\u0010\u000f\u001a\u00020\u00112\u0006\u0010\u0014\u001a\u00020\r2\u0006\u0010\u0012\u001a\u00020\u0013H\u0083\u0002J\u0012\u0010\u0015\u001a\u0004\u0018\u00010\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0002J\u001a\u0010\u0015\u001a\u0004\u0018\u00010\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\rH\u0002J\u0018\u0010\u0017\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0018\u001a\u00020\rH\u0002J\u0010\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001cH\u0016J\u0010\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u0012\u001a\u00020\u0013H\u0003R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\r\u0018\u00010\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006!"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/photomagic/RxMagic;",
        "Landroid/os/Handler$Callback;",
        "builder",
        "Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;",
        "(Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;)V",
        "mCompressListener",
        "Lcom/tamsiree/rxkit/photomagic/OnCompressListener;",
        "mHandler",
        "Landroid/os/Handler;",
        "mLeastCompressSize",
        "",
        "mPaths",
        "",
        "",
        "mTargetDir",
        "get",
        "",
        "Ljava/io/File;",
        "context",
        "Landroid/content/Context;",
        "path",
        "getImageCacheDir",
        "cacheName",
        "getImageCacheFile",
        "suffix",
        "handleMessage",
        "",
        "msg",
        "Landroid/os/Message;",
        "launch",
        "",
        "Builder",
        "Companion",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final Companion:Lcom/tamsiree/rxkit/photomagic/RxMagic$Companion;

.field private static final DEFAULT_DISK_CACHE_DIR:Ljava/lang/String; = "rxmagic_disk_cache"

.field private static final MSG_COMPRESS_ERROR:I = 0x2

.field private static final MSG_COMPRESS_START:I = 0x1

.field private static final MSG_COMPRESS_SUCCESS:I = 0x0

.field private static final TAG:Ljava/lang/String; = "RxMagic"


# instance fields
.field private final mCompressListener:Lcom/tamsiree/rxkit/photomagic/OnCompressListener;

.field private final mHandler:Landroid/os/Handler;

.field private final mLeastCompressSize:I

.field private final mPaths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mTargetDir:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/tamsiree/rxkit/photomagic/RxMagic$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->Companion:Lcom/tamsiree/rxkit/photomagic/RxMagic$Companion;

    return-void
.end method

.method private constructor <init>(Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;)V
    .locals 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 231
    invoke-virtual {p1}, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->getMPaths$RxKit_release()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mPaths:Ljava/util/List;

    .line 232
    invoke-virtual {p1}, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->getMTargetDir$RxKit_release()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mTargetDir:Ljava/lang/String;

    .line 233
    invoke-virtual {p1}, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->getMCompressListener$RxKit_release()Lcom/tamsiree/rxkit/photomagic/OnCompressListener;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mCompressListener:Lcom/tamsiree/rxkit/photomagic/OnCompressListener;

    .line 234
    invoke-virtual {p1}, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->getMLeastCompressSize$RxKit_release()I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mLeastCompressSize:I

    .line 235
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Landroid/os/Handler$Callback;

    invoke-direct {p1, v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object p1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/tamsiree/rxkit/photomagic/RxMagic;-><init>(Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;)V

    return-void
.end method

.method public static final synthetic access$get(Lcom/tamsiree/rxkit/photomagic/RxMagic;Ljava/lang/String;Landroid/content/Context;)Ljava/io/File;
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->get(Ljava/lang/String;Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$get(Lcom/tamsiree/rxkit/photomagic/RxMagic;Landroid/content/Context;)Ljava/util/List;
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->get(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getImageCacheFile(Lcom/tamsiree/rxkit/photomagic/RxMagic;Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->getImageCacheFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getMHandler$p(Lcom/tamsiree/rxkit/photomagic/RxMagic;)Landroid/os/Handler;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public static final synthetic access$getMLeastCompressSize$p(Lcom/tamsiree/rxkit/photomagic/RxMagic;)I
    .locals 0

    .line 19
    iget p0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mLeastCompressSize:I

    return p0
.end method

.method public static final synthetic access$launch(Lcom/tamsiree/rxkit/photomagic/RxMagic;Landroid/content/Context;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->launch(Landroid/content/Context;)V

    return-void
.end method

.method public static final createBuilder(Landroid/content/Context;)Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->Companion:Lcom/tamsiree/rxkit/photomagic/RxMagic$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/photomagic/RxMagic$Companion;->createBuilder(Landroid/content/Context;)Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;

    move-result-object p0

    return-object p0
.end method

.method private final get(Ljava/lang/String;Landroid/content/Context;)Ljava/io/File;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    new-instance v0, Lcom/tamsiree/rxkit/photomagic/Engine;

    invoke-static {p1}, Lcom/tamsiree/rxkit/photomagic/Checker;->checkSuffix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p2, v1}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->getImageCacheFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    invoke-direct {v0, p1, p2}, Lcom/tamsiree/rxkit/photomagic/Engine;-><init>(Ljava/lang/String;Ljava/io/File;)V

    invoke-virtual {v0}, Lcom/tamsiree/rxkit/photomagic/Engine;->compress()Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method private final get(Landroid/content/Context;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 117
    iget-object v1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mPaths:Ljava/util/List;

    if-nez v1, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 118
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 119
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 120
    invoke-static {v2}, Lcom/tamsiree/rxkit/photomagic/Checker;->isImage(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 121
    new-instance v3, Lcom/tamsiree/rxkit/photomagic/Engine;

    invoke-static {v2}, Lcom/tamsiree/rxkit/photomagic/Checker;->checkSuffix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, p1, v4}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->getImageCacheFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Lcom/tamsiree/rxkit/photomagic/Engine;-><init>(Ljava/lang/String;Ljava/io/File;)V

    invoke-virtual {v3}, Lcom/tamsiree/rxkit/photomagic/Engine;->compress()Ljava/io/File;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 123
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private final getImageCacheDir(Landroid/content/Context;)Ljava/io/File;
    .locals 1

    .line 50
    const-string v0, "rxmagic_disk_cache"

    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->getImageCacheDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method private final getImageCacheDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .locals 2

    .line 62
    invoke-virtual {p1}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 64
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 65
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    return-object v0

    :cond_1
    return-object v1

    :cond_2
    const/4 p1, 0x6

    .line 70
    const-string p2, "RxMagic"

    invoke-static {p2, p1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 71
    const-string p1, "default disk cache dir is null"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-object v0
.end method

.method private final getImageCacheFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .locals 4

    .line 32
    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mTargetDir:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 33
    invoke-direct {p0, p1}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->getImageCacheDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mTargetDir:Ljava/lang/String;

    .line 35
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mTargetDir:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 36
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 37
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const/16 v2, 0x3e8

    int-to-double v2, v2

    mul-double/2addr v0, v2

    double-to-int v0, v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 38
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p2, ".jpg"

    :cond_2
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 39
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object p2
.end method

.method private final launch(Landroid/content/Context;)V
    .locals 6

    .line 81
    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mPaths:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mCompressListener:Lcom/tamsiree/rxkit/photomagic/OnCompressListener;

    if-eqz v0, :cond_2

    .line 82
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mCompressListener:Lcom/tamsiree/rxkit/photomagic/OnCompressListener;

    if-nez v0, :cond_1

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_1
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "image file cannot be null"

    invoke-direct {v1, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Throwable;

    invoke-interface {v0, v1}, Lcom/tamsiree/rxkit/photomagic/OnCompressListener;->onError(Ljava/lang/Throwable;)V

    .line 84
    :cond_2
    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mPaths:Ljava/util/List;

    if-nez v0, :cond_3

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_3
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 85
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 86
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 87
    invoke-static {v1}, Lcom/tamsiree/rxkit/photomagic/Checker;->isImage(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 88
    sget-object v2, Landroid/os/AsyncTask;->SERIAL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-instance v3, Lcom/tamsiree/rxkit/photomagic/RxMagic$launch$1;

    invoke-direct {v3, p0, v1, p1}, Lcom/tamsiree/rxkit/photomagic/RxMagic$launch$1;-><init>(Lcom/tamsiree/rxkit/photomagic/RxMagic;Ljava/lang/String;Landroid/content/Context;)V

    check-cast v3, Ljava/lang/Runnable;

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 98
    :cond_4
    iget-object v2, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mCompressListener:Lcom/tamsiree/rxkit/photomagic/OnCompressListener;

    if-nez v2, :cond_5

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_5
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "can not read the path : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Throwable;

    invoke-interface {v2, v3}, Lcom/tamsiree/rxkit/photomagic/OnCompressListener;->onError(Ljava/lang/Throwable;)V

    .line 100
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_6
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 3

    const-string v0, "msg"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mCompressListener:Lcom/tamsiree/rxkit/photomagic/OnCompressListener;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 132
    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_4

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    goto :goto_0

    .line 135
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mCompressListener:Lcom/tamsiree/rxkit/photomagic/OnCompressListener;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz p1, :cond_2

    check-cast p1, Ljava/lang/Throwable;

    invoke-interface {v0, p1}, Lcom/tamsiree/rxkit/photomagic/OnCompressListener;->onError(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_2
    new-instance p1, Lkotlin/TypeCastException;

    const-string v0, "null cannot be cast to non-null type kotlin.Throwable"

    invoke-direct {p1, v0}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 133
    :cond_3
    iget-object p1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mCompressListener:Lcom/tamsiree/rxkit/photomagic/OnCompressListener;

    invoke-interface {p1}, Lcom/tamsiree/rxkit/photomagic/OnCompressListener;->onStart()V

    goto :goto_0

    .line 134
    :cond_4
    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic;->mCompressListener:Lcom/tamsiree/rxkit/photomagic/OnCompressListener;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz p1, :cond_5

    check-cast p1, Ljava/io/File;

    invoke-interface {v0, p1}, Lcom/tamsiree/rxkit/photomagic/OnCompressListener;->onSuccess(Ljava/io/File;)V

    :goto_0
    return v1

    :cond_5
    new-instance p1, Lkotlin/TypeCastException;

    const-string v0, "null cannot be cast to non-null type java.io.File"

    invoke-direct {p1, v0}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
