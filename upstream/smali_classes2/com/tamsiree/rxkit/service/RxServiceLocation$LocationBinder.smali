.class public final Lcom/tamsiree/rxkit/service/RxServiceLocation$LocationBinder;
.super Landroid/os/Binder;
.source "RxServiceLocation.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxkit/service/RxServiceLocation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "LocationBinder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002R\u0011\u0010\u0003\u001a\u00020\u00048F\u00a2\u0006\u0006\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/service/RxServiceLocation$LocationBinder;",
        "Landroid/os/Binder;",
        "(Lcom/tamsiree/rxkit/service/RxServiceLocation;)V",
        "service",
        "Lcom/tamsiree/rxkit/service/RxServiceLocation;",
        "getService",
        "()Lcom/tamsiree/rxkit/service/RxServiceLocation;",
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
.field final synthetic this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;


# direct methods
.method public constructor <init>(Lcom/tamsiree/rxkit/service/RxServiceLocation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 90
    iput-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$LocationBinder;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public final getService()Lcom/tamsiree/rxkit/service/RxServiceLocation;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$LocationBinder;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    return-object v0
.end method
