.class public final Lcom/tamsiree/rxkit/service/RxServiceLocation;
.super Landroid/app/Service;
.source "RxServiceLocation.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;,
        Lcom/tamsiree/rxkit/service/RxServiceLocation$LocationBinder;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0006\u0018\u00002\u00020\u0001:\u0002\u001a\u001bB\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0016J\u0008\u0010\u0015\u001a\u00020\u0016H\u0016J\u0008\u0010\u0017\u001a\u00020\u0016H\u0016J\u0010\u0010\u0018\u001a\u00020\u00162\u0008\u0010\u0019\u001a\u0004\u0018\u00010\rR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/service/RxServiceLocation;",
        "Landroid/app/Service;",
        "()V",
        "country",
        "",
        "isSuccess",
        "",
        "lastLatitude",
        "lastLongitude",
        "latitude",
        "locality",
        "longitude",
        "mOnGetLocationListener",
        "Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;",
        "mOnLocationChangeListener",
        "Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;",
        "street",
        "onBind",
        "Landroid/os/IBinder;",
        "intent",
        "Landroid/content/Intent;",
        "onCreate",
        "",
        "onDestroy",
        "setOnGetLocationListener",
        "onGetLocationListener",
        "LocationBinder",
        "OnGetLocationListener",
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
.field private country:Ljava/lang/String;

.field private isSuccess:Z

.field private lastLatitude:Ljava/lang/String;

.field private lastLongitude:Ljava/lang/String;

.field private latitude:Ljava/lang/String;

.field private locality:Ljava/lang/String;

.field private longitude:Ljava/lang/String;

.field private mOnGetLocationListener:Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;

.field private final mOnLocationChangeListener:Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;

.field private street:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 20
    const-string v0, "loading..."

    iput-object v0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->lastLatitude:Ljava/lang/String;

    .line 21
    iput-object v0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->lastLongitude:Ljava/lang/String;

    .line 22
    iput-object v0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->latitude:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->longitude:Ljava/lang/String;

    .line 24
    iput-object v0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->country:Ljava/lang/String;

    .line 25
    iput-object v0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->locality:Ljava/lang/String;

    .line 26
    iput-object v0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->street:Ljava/lang/String;

    .line 28
    new-instance v0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;-><init>(Lcom/tamsiree/rxkit/service/RxServiceLocation;)V

    check-cast v0, Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;

    iput-object v0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->mOnLocationChangeListener:Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;

    return-void
.end method

.method public static final synthetic access$getCountry$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->country:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getLastLatitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->lastLatitude:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getLastLongitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->lastLongitude:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getLatitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->latitude:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getLocality$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->locality:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getLongitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->longitude:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getMOnGetLocationListener$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->mOnGetLocationListener:Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;

    return-object p0
.end method

.method public static final synthetic access$getMOnLocationChangeListener$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->mOnLocationChangeListener:Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;

    return-object p0
.end method

.method public static final synthetic access$getStreet$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->street:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$isSuccess$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Z
    .locals 0

    .line 18
    iget-boolean p0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->isSuccess:Z

    return p0
.end method

.method public static final synthetic access$setCountry$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;Ljava/lang/String;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->country:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setLastLatitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;Ljava/lang/String;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->lastLatitude:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setLastLongitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;Ljava/lang/String;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->lastLongitude:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setLatitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;Ljava/lang/String;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->latitude:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setLocality$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;Ljava/lang/String;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->locality:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setLongitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;Ljava/lang/String;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->longitude:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setMOnGetLocationListener$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->mOnGetLocationListener:Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;

    return-void
.end method

.method public static final synthetic access$setStreet$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;Ljava/lang/String;)V
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->street:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setSuccess$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;Z)V
    .locals 0

    .line 18
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->isSuccess:Z

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    const-string v0, "intent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    new-instance p1, Lcom/tamsiree/rxkit/service/RxServiceLocation$LocationBinder;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxkit/service/RxServiceLocation$LocationBinder;-><init>(Lcom/tamsiree/rxkit/service/RxServiceLocation;)V

    check-cast p1, Landroid/os/IBinder;

    return-object p1
.end method

.method public onCreate()V
    .locals 2

    .line 59
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 60
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/tamsiree/rxkit/service/RxServiceLocation$onCreate$1;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxkit/service/RxServiceLocation$onCreate$1;-><init>(Lcom/tamsiree/rxkit/service/RxServiceLocation;)V

    check-cast v1, Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 65
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 73
    invoke-static {}, Lcom/tamsiree/rxkit/RxLocationTool;->unRegisterLocation()V

    const/4 v0, 0x0

    .line 75
    move-object v1, v0

    check-cast v1, Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;

    iput-object v0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->mOnGetLocationListener:Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;

    .line 76
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public final setOnGetLocationListener(Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation;->mOnGetLocationListener:Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;

    return-void
.end method
