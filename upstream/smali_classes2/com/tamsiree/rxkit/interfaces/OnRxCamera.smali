.class public interface abstract Lcom/tamsiree/rxkit/interfaces/OnRxCamera;
.super Ljava/lang/Object;
.source "OnRxCamera.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008f\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H&J\u0012\u0010\u0004\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H&J\u0012\u0010\u0007\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H&\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/interfaces/OnRxCamera;",
        "",
        "onBefore",
        "",
        "onSuccessCompress",
        "filePhoto",
        "Ljava/io/File;",
        "onSuccessExif",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# virtual methods
.method public abstract onBefore()V
.end method

.method public abstract onSuccessCompress(Ljava/io/File;)V
.end method

.method public abstract onSuccessExif(Ljava/io/File;)V
.end method
