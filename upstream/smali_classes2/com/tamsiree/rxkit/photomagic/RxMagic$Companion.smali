.class public final Lcom/tamsiree/rxkit/photomagic/RxMagic$Companion;
.super Ljava/lang/Object;
.source "RxMagic.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxkit/photomagic/RxMagic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0007R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0006X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/photomagic/RxMagic$Companion;",
        "",
        "()V",
        "DEFAULT_DISK_CACHE_DIR",
        "",
        "MSG_COMPRESS_ERROR",
        "",
        "MSG_COMPRESS_START",
        "MSG_COMPRESS_SUCCESS",
        "TAG",
        "createBuilder",
        "Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;",
        "context",
        "Landroid/content/Context;",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 217
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 217
    invoke-direct {p0}, Lcom/tamsiree/rxkit/photomagic/RxMagic$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final createBuilder(Landroid/content/Context;)Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 226
    new-instance v0, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;

    invoke-direct {v0, p1}, Lcom/tamsiree/rxkit/photomagic/RxMagic$Builder;-><init>(Landroid/content/Context;)V

    return-object v0
.end method
