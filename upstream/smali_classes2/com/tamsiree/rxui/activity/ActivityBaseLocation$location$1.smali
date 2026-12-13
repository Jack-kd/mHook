.class public final Lcom/tamsiree/rxui/activity/ActivityBaseLocation$location$1;
.super Ljava/lang/Object;
.source "ActivityBaseLocation.kt"

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->getLocation()Lkotlin/Unit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000-\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0017J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H\u0016J\u0010\u0010\t\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H\u0016J \u0010\n\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eH\u0016\u00a8\u0006\u000f"
    }
    d2 = {
        "com/tamsiree/rxui/activity/ActivityBaseLocation$location$1",
        "Landroid/location/LocationListener;",
        "onLocationChanged",
        "",
        "location",
        "Landroid/location/Location;",
        "onProviderDisabled",
        "provider",
        "",
        "onProviderEnabled",
        "onStatusChanged",
        "status",
        "",
        "extras",
        "Landroid/os/Bundle;",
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
.field final synthetic this$0:Lcom/tamsiree/rxui/activity/ActivityBaseLocation;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/activity/ActivityBaseLocation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 67
    iput-object p1, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation$location$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityBaseLocation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationChanged(Landroid/location/Location;)V
    .locals 6

    const-string v0, "location"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation$location$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityBaseLocation;

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->setMLongitude(D)V

    .line 71
    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation$location$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityBaseLocation;

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->setMLatitude(D)V

    .line 72
    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation$location$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityBaseLocation;

    new-instance v1, Lcom/tamsiree/rxkit/model/Gps;

    iget-object v2, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation$location$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityBaseLocation;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->getMLongitude()D

    move-result-wide v2

    iget-object v4, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation$location$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityBaseLocation;

    invoke-virtual {v4}, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->getMLatitude()D

    move-result-wide v4

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/tamsiree/rxkit/model/Gps;-><init>(DD)V

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->setMGps(Lcom/tamsiree/rxkit/model/Gps;)V

    .line 73
    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation$location$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityBaseLocation;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->setGpsInfo(Landroid/location/Location;)V

    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .locals 1

    const-string v0, "provider"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 96
    const-string p1, "\u5f53\u524dGPS\u8bbe\u5907\u5df2\u5173\u95ed"

    invoke-static {p1}, Lcom/tamsiree/rxkit/view/RxToast;->normal(Ljava/lang/String;)V

    .line 97
    iget-object p1, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation$location$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityBaseLocation;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->getMContext()Lcom/tamsiree/rxui/activity/ActivityBase;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    const/16 v0, 0x320

    invoke-static {p1, v0}, Lcom/tamsiree/rxkit/RxVibrateTool;->vibrateOnce(Landroid/content/Context;I)V

    .line 98
    iget-object p1, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation$location$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityBaseLocation;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->gpsCheck()V

    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .locals 1

    const-string v0, "provider"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    const-string p1, "\u5f53\u524dGPS\u8bbe\u5907\u5df2\u6253\u5f00"

    invoke-static {p1}, Lcom/tamsiree/rxkit/view/RxToast;->normal(Ljava/lang/String;)V

    .line 92
    iget-object p1, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation$location$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityBaseLocation;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->getMContext()Lcom/tamsiree/rxui/activity/ActivityBase;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    const/16 v0, 0x320

    invoke-static {p1, v0}, Lcom/tamsiree/rxkit/RxVibrateTool;->vibrateOnce(Landroid/content/Context;I)V

    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 1

    const-string v0, "provider"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "extras"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_1

    const/4 p1, 0x1

    if-eq p2, p1, :cond_0

    return-void

    .line 84
    :cond_0
    const-string p1, "\u5f53\u524dGPS\u5df2\u6682\u505c\u670d\u52a1"

    invoke-static {p1}, Lcom/tamsiree/rxkit/view/RxToast;->normal(Ljava/lang/String;)V

    return-void

    .line 81
    :cond_1
    const-string p1, "\u5f53\u524dGPS\u4fe1\u53f7\u5f31"

    invoke-static {p1}, Lcom/tamsiree/rxkit/view/RxToast;->normal(Ljava/lang/String;)V

    .line 82
    iget-object p1, p0, Lcom/tamsiree/rxui/activity/ActivityBaseLocation$location$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityBaseLocation;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/activity/ActivityBaseLocation;->getMContext()Lcom/tamsiree/rxui/activity/ActivityBase;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    const/16 p2, 0xbb8

    invoke-static {p1, p2}, Lcom/tamsiree/rxkit/RxVibrateTool;->vibrateOnce(Landroid/content/Context;I)V

    return-void
.end method
