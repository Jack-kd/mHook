.class public abstract Lcom/tamsiree/rxui/activity/ActivityBaseLocation;
.super Lcom/tamsiree/rxui/activity/ActivityBase;
.source "ActivityBaseLocation.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0006\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0008&\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u001e\u001a\u00020\u0004H\u0004J\u0008\u0010\u001f\u001a\u00020\u0004H\u0002J\u0012\u0010 \u001a\u00020\u00042\u0008\u0010!\u001a\u0004\u0018\u00010\"H\u0014J\u0008\u0010#\u001a\u00020\u0004H\u0014J\u0012\u0010$\u001a\u00020\u00042\u0008\u0010\u0003\u001a\u0004\u0018\u00010%H&R\u0014\u0010\u0003\u001a\u00020\u00048CX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0005\u0010\u0006R\u001c\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\u001a\u0010\r\u001a\u00020\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0015\u001a\u0004\u0018\u00010\u0016X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018\"\u0004\u0008\u0019\u0010\u001aR\u001a\u0010\u001b\u001a\u00020\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001c\u0010\u0010\"\u0004\u0008\u001d\u0010\u0012\u00a8\u0006&"
    }
    d2 = {
        "Lcom/tamsiree/rxui/activity/ActivityBaseLocation;",
        "Lcom/tamsiree/rxui/activity/ActivityBase;",
        "()V",
        "location",
        "",
        "getLocation",
        "()Lkotlin/Unit;",
        "mGps",
        "Lcom/tamsiree/rxkit/model/Gps;",
        "getMGps",
        "()Lcom/tamsiree/rxkit/model/Gps;",
        "setMGps",
        "(Lcom/tamsiree/rxkit/model/Gps;)V",
        "mLatitude",
        "",
        "getMLatitude",
        "()D",
        "setMLatitude",
        "(D)V",
        "mLocationListener",
        "Landroid/location/LocationListener;",
        "mLocationManager",
        "Landroid/location/LocationManager;",
        "getMLocationManager",
        "()Landroid/location/LocationManager;",
        "setMLocationManager",
        "(Landroid/location/LocationManager;)V",
        "mLongitude",
        "getMLongitude",
        "setMLongitude",
        "gpsCheck",
        "initGPS",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onDestroy",
        "setGpsInfo",
        "Landroid/location/Location;",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private _$_findViewCache:Ljava/util/HashMap;

.field private mGps:Lcom/tamsiree/rxkit/model/Gps;

.field private mLatitude:D

.field private mLocationListener:Landroid/location/LocationListener;

.field private mLocationManager:Landroid/location/LocationManager;

.field private mLongitude:D


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/tamsiree/rxui/activity/ActivityBase;-><init>()V

    return-void
.end method

.method private final getLocation()Lkotlin/Unit;
    .locals 7

    .line 62
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {v0, v1}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-static {v0, v2}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 63
    invoke-virtual {p0}, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->getMContext()Lcom/tamsiree/rxui/activity/ActivityBase;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v2, v3, v1

    invoke-static {v0, v3, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    .line 64
    invoke-virtual {p0}, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->getMContext()Lcom/tamsiree/rxui/activity/ActivityBase;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    const-string v1, "\u8bf7\u5148\u6253\u5f00GPS\u5b9a\u4f4d\u6743\u9650"

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->initDialogSurePermission(Landroid/content/Context;Ljava/lang/String;)V

    .line 65
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 67
    :cond_0
    new-instance v0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation$location$1;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/activity/ActivityBaseLocation$location$1;-><init>(Lcom/tamsiree/rxui/activity/ActivityBaseLocation;)V

    check-cast v0, Landroid/location/LocationListener;

    iput-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->mLocationListener:Landroid/location/LocationListener;

    .line 101
    iget-object v1, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->mLocationManager:Landroid/location/LocationManager;

    if-nez v1, :cond_1

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_1
    const/4 v5, 0x0

    iget-object v6, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->mLocationListener:Landroid/location/LocationListener;

    const-string v2, "gps"

    const-wide/16 v3, 0x3e8

    invoke-virtual/range {v1 .. v6}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private final initGPS()V
    .locals 2

    .line 45
    invoke-virtual {p0}, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->getMContext()Lcom/tamsiree/rxui/activity/ActivityBase;

    move-result-object v0

    const-string v1, "location"

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/activity/ActivityBase;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->mLocationManager:Landroid/location/LocationManager;

    return-void

    :cond_0
    new-instance v0, Lkotlin/TypeCastException;

    const-string v1, "null cannot be cast to non-null type android.location.LocationManager"

    invoke-direct {v0, v1}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .locals 1

    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->_$_findViewCache:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_0
    return-void
.end method

.method public _$_findCachedViewById(I)Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->_$_findViewCache:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->_$_findViewCache:Ljava/util/HashMap;

    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method public final getMGps()Lcom/tamsiree/rxkit/model/Gps;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->mGps:Lcom/tamsiree/rxkit/model/Gps;

    return-object v0
.end method

.method public final getMLatitude()D
    .locals 2

    .line 28
    iget-wide v0, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->mLatitude:D

    return-wide v0
.end method

.method public final getMLocationManager()Landroid/location/LocationManager;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->mLocationManager:Landroid/location/LocationManager;

    return-object v0
.end method

.method public final getMLongitude()D
    .locals 2

    .line 25
    iget-wide v0, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->mLongitude:D

    return-wide v0
.end method

.method protected final gpsCheck()V
    .locals 2

    .line 50
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/tamsiree/rxkit/RxLocationTool;->isGpsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 51
    new-instance v0, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->getMContext()Lcom/tamsiree/rxui/activity/ActivityBase;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;-><init>(Landroid/app/Activity;)V

    .line 52
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->show()V

    return-void

    .line 54
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->getLocation()Lkotlin/Unit;

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 37
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/activity/ActivityBase;->onCreate(Landroid/os/Bundle;)V

    .line 39
    invoke-direct {p0}, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->initGPS()V

    .line 41
    invoke-virtual {p0}, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->gpsCheck()V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 105
    invoke-super {p0}, Lcom/tamsiree/rxui/activity/ActivityBase;->onDestroy()V

    .line 106
    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->mLocationListener:Landroid/location/LocationListener;

    if-eqz v0, :cond_1

    .line 107
    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->mLocationManager:Landroid/location/LocationManager;

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    iget-object v1, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->mLocationListener:Landroid/location/LocationListener;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    :cond_1
    return-void
.end method

.method public abstract setGpsInfo(Landroid/location/Location;)V
.end method

.method public final setMGps(Lcom/tamsiree/rxkit/model/Gps;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->mGps:Lcom/tamsiree/rxkit/model/Gps;

    return-void
.end method

.method public final setMLatitude(D)V
    .locals 0

    .line 28
    iput-wide p1, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->mLatitude:D

    return-void
.end method

.method public final setMLocationManager(Landroid/location/LocationManager;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->mLocationManager:Landroid/location/LocationManager;

    return-void
.end method

.method public final setMLongitude(D)V
    .locals 0

    .line 25
    iput-wide p1, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->mLongitude:D

    return-void
.end method
