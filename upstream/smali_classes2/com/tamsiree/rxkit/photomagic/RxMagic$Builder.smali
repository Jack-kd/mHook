.class public final Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;
.super Ljava/lang/Object;
.source "RxMagic.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxkit/photomagic/RxMagic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010!\n\u0002\u0010\u000e\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u000b\u0018\u00002\u00020\u0001B\u000f\u0008\u0000\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010\u001b\u001a\u00020\u001cH\u0002J\u000c\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u001f0\u001eJ\u0011\u0010\u001d\u001a\u00020\u001f2\u0006\u0010 \u001a\u00020\u0013H\u0086\u0002J\u000e\u0010!\u001a\u00020\u00002\u0006\u0010\"\u001a\u00020\u000cJ\u0006\u0010#\u001a\u00020$J\u000e\u0010%\u001a\u00020\u00002\u0006\u0010&\u001a\u00020\u001fJ\u000e\u0010%\u001a\u00020\u00002\u0006\u0010\'\u001a\u00020\u0013J\u0016\u0010%\u001a\u00020\u00002\u000e\u0010(\u001a\n\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u001eJ\u000e\u0010)\u001a\u00020\u00002\u0006\u0010*\u001a\u00020\u000cJ\u0010\u0010+\u001a\u00020\u00002\u0008\u0010,\u001a\u0004\u0018\u00010\u0006J\u0010\u0010-\u001a\u00020\u00002\u0008\u0010.\u001a\u0004\u0018\u00010\u0013R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR\u001a\u0010\u000b\u001a\u00020\u000cX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010R\u001a\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00130\u0012X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u001c\u0010\u0016\u001a\u0004\u0018\u00010\u0013X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018\"\u0004\u0008\u0019\u0010\u001a\u00a8\u0006/"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;",
        "",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "mCompressListener",
        "Lcom/tamsiree/rxkit/photomagic/OnCompressListener;",
        "getMCompressListener$RxKit_release",
        "()Lcom/tamsiree/rxkit/photomagic/OnCompressListener;",
        "setMCompressListener$RxKit_release",
        "(Lcom/tamsiree/rxkit/photomagic/OnCompressListener;)V",
        "mLeastCompressSize",
        "",
        "getMLeastCompressSize$RxKit_release",
        "()I",
        "setMLeastCompressSize$RxKit_release",
        "(I)V",
        "mPaths",
        "",
        "",
        "getMPaths$RxKit_release",
        "()Ljava/util/List;",
        "mTargetDir",
        "getMTargetDir$RxKit_release",
        "()Ljava/lang/String;",
        "setMTargetDir$RxKit_release",
        "(Ljava/lang/String;)V",
        "build",
        "Lcom/tamsiree/rxkit/photomagic/RxMagic;",
        "get",
        "",
        "Ljava/io/File;",
        "path",
        "ignoreBy",
        "size",
        "launch",
        "",
        "load",
        "file",
        "string",
        "list",
        "putGear",
        "gear",
        "setCompressListener",
        "listener",
        "setTargetDir",
        "targetDir",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private mCompressListener:Lcom/tamsiree/rxkit/photomagic/OnCompressListener;

.field private mLeastCompressSize:I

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
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->context:Landroid/content/Context;

    const/16 p1, 0x64

    .line 145
    iput p1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->mLeastCompressSize:I

    .line 213
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    check-cast p1, Ljava/util/List;

    iput-object p1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->mPaths:Ljava/util/List;

    return-void
.end method

.method private final build()Lcom/tamsiree/rxkit/photomagic/RxMagic;
    .locals 2

    .line 148
    new-instance v0, Lcom/tamsiree/rxkit/photomagic/RxMagic;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/tamsiree/rxkit/photomagic/RxMagic;-><init>(Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method


# virtual methods
.method public final get(Ljava/lang/String;)Ljava/io/File;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 199
    invoke-direct {p0}, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->build()Lcom/tamsiree/rxkit/photomagic/RxMagic;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->context:Landroid/content/Context;

    invoke-static {v0, p1, v1}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->access$get(Lcom/tamsiree/rxkit/photomagic/RxMagic;Ljava/lang/String;Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method public final get()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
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

    .line 209
    invoke-direct {p0}, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->build()Lcom/tamsiree/rxkit/photomagic/RxMagic;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->context:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->access$get(Lcom/tamsiree/rxkit/photomagic/RxMagic;Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final getMCompressListener$RxKit_release()Lcom/tamsiree/rxkit/photomagic/OnCompressListener;
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->mCompressListener:Lcom/tamsiree/rxkit/photomagic/OnCompressListener;

    return-object v0
.end method

.method public final getMLeastCompressSize$RxKit_release()I
    .locals 1

    .line 145
    iget v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->mLeastCompressSize:I

    return v0
.end method

.method public final getMPaths$RxKit_release()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 144
    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->mPaths:Ljava/util/List;

    return-object v0
.end method

.method public final getMTargetDir$RxKit_release()Ljava/lang/String;
    .locals 1

    .line 143
    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->mTargetDir:Ljava/lang/String;

    return-object v0
.end method

.method public final ignoreBy(I)Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;
    .locals 0

    .line 186
    iput p1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->mLeastCompressSize:I

    return-object p0
.end method

.method public final launch()V
    .locals 2

    .line 194
    invoke-direct {p0}, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->build()Lcom/tamsiree/rxkit/photomagic/RxMagic;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->context:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/photomagic/RxMagic;->access$launch(Lcom/tamsiree/rxkit/photomagic/RxMagic;Landroid/content/Context;)V

    return-void
.end method

.method public final load(Ljava/io/File;)Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;
    .locals 2

    const-string v0, "file"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 152
    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->mPaths:Ljava/util/List;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const-string v1, "file.absolutePath"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public final load(Ljava/lang/String;)Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;
    .locals 1

    const-string v0, "string"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 157
    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->mPaths:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public final load(Ljava/util/List;)Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;"
        }
    .end annotation

    .line 162
    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->mPaths:Ljava/util/List;

    if-nez p1, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    check-cast p1, Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public final putGear(I)Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;
    .locals 0

    return-object p0
.end method

.method public final setCompressListener(Lcom/tamsiree/rxkit/photomagic/OnCompressListener;)Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;
    .locals 0

    .line 171
    iput-object p1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->mCompressListener:Lcom/tamsiree/rxkit/photomagic/OnCompressListener;

    return-object p0
.end method

.method public final setMCompressListener$RxKit_release(Lcom/tamsiree/rxkit/photomagic/OnCompressListener;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->mCompressListener:Lcom/tamsiree/rxkit/photomagic/OnCompressListener;

    return-void
.end method

.method public final setMLeastCompressSize$RxKit_release(I)V
    .locals 0

    .line 145
    iput p1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->mLeastCompressSize:I

    return-void
.end method

.method public final setMTargetDir$RxKit_release(Ljava/lang/String;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->mTargetDir:Ljava/lang/String;

    return-void
.end method

.method public final setTargetDir(Ljava/lang/String;)Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;
    .locals 0

    .line 176
    iput-object p1, p0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;->mTargetDir:Ljava/lang/String;

    return-object p0
.end method
