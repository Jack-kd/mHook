.class final Lcom/tamsiree/rxkit/RxLocationTool$MyLocationListener;
.super Ljava/lang/Object;
.source "RxLocationTool.kt"

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxkit/RxLocationTool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MyLocationListener"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0016J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0010\u0010\n\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J \u0010\u000b\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fH\u0016\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/RxLocationTool$MyLocationListener;",
        "Landroid/location/LocationListener;",
        "()V",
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
.method public constructor <init>()V
    .locals 0

    .line 481
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationChanged(Landroid/location/Location;)V
    .locals 1

    const-string v0, "location"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 488
    sget-object v0, Lcom/tamsiree/rxkit/RxLocationTool;->INSTANCE:Lcom/tamsiree/rxkit/RxLocationTool;

    invoke-static {v0}, Lcom/tamsiree/rxkit/RxLocationTool;->access$getMListener$p(Lcom/tamsiree/rxkit/RxLocationTool;)Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 489
    sget-object v0, Lcom/tamsiree/rxkit/RxLocationTool;->INSTANCE:Lcom/tamsiree/rxkit/RxLocationTool;

    invoke-static {v0}, Lcom/tamsiree/rxkit/RxLocationTool;->access$getMListener$p(Lcom/tamsiree/rxkit/RxLocationTool;)Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-interface {v0, p1}, Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;->onLocationChanged(Landroid/location/Location;)V

    :cond_1
    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .locals 1

    const-string v0, "provider"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .locals 1

    const-string v0, "provider"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 1

    const-string v0, "provider"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "extras"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 501
    sget-object v0, Lcom/tamsiree/rxkit/RxLocationTool;->INSTANCE:Lcom/tamsiree/rxkit/RxLocationTool;

    invoke-static {v0}, Lcom/tamsiree/rxkit/RxLocationTool;->access$getMListener$p(Lcom/tamsiree/rxkit/RxLocationTool;)Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 502
    sget-object v0, Lcom/tamsiree/rxkit/RxLocationTool;->INSTANCE:Lcom/tamsiree/rxkit/RxLocationTool;

    invoke-static {v0}, Lcom/tamsiree/rxkit/RxLocationTool;->access$getMListener$p(Lcom/tamsiree/rxkit/RxLocationTool;)Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-interface {v0, p1, p2, p3}, Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;->onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V

    .line 504
    :cond_1
    const-string p1, "onStatusChanged"

    if-eqz p2, :cond_4

    const/4 p3, 0x1

    if-eq p2, p3, :cond_3

    const/4 p3, 0x2

    if-eq p2, p3, :cond_2

    return-void

    .line 505
    :cond_2
    const-string p2, "\u5f53\u524dGPS\u72b6\u6001\u4e3a\u53ef\u89c1\u72b6\u6001"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 507
    :cond_3
    const-string p2, "\u5f53\u524dGPS\u72b6\u6001\u4e3a\u6682\u505c\u670d\u52a1\u72b6\u6001"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 506
    :cond_4
    const-string p2, "\u5f53\u524dGPS\u72b6\u6001\u4e3a\u670d\u52a1\u533a\u5916\u72b6\u6001"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
