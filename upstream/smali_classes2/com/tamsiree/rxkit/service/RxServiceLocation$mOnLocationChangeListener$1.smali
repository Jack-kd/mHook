.class public final Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;
.super Ljava/lang/Object;
.source "RxServiceLocation.kt"

# interfaces
.implements Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxkit/service/RxServiceLocation;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRxServiceLocation.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RxServiceLocation.kt\ncom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1\n*L\n1#1,94:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000+\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J$\u0010\u0007\u001a\u00020\u00032\u0008\u0010\u0008\u001a\u0004\u0018\u00010\t2\u0006\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0016\u00a8\u0006\u000e"
    }
    d2 = {
        "com/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1",
        "Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;",
        "getLastKnownLocation",
        "",
        "location",
        "Landroid/location/Location;",
        "onLocationChanged",
        "onStatusChanged",
        "provider",
        "",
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


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxkit/service/RxServiceLocation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 28
    iput-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getLastKnownLocation(Landroid/location/Location;)V
    .locals 8

    const-string v0, "location"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    iget-object v0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$setLastLatitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;Ljava/lang/String;)V

    .line 31
    iget-object v0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$setLastLongitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;Ljava/lang/String;)V

    .line 32
    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getMOnGetLocationListener$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 33
    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getMOnGetLocationListener$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLastLatitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLastLongitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLatitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v3

    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLongitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v4

    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getCountry$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v5

    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLocality$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v6

    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getStreet$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v7

    invoke-interface/range {v0 .. v7}, Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;->getLocation(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onLocationChanged(Landroid/location/Location;)V
    .locals 8

    const-string v0, "location"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    iget-object v0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$setLatitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;Ljava/lang/String;)V

    .line 39
    iget-object v0, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$setLongitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;Ljava/lang/String;)V

    .line 40
    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getMOnGetLocationListener$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 41
    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getMOnGetLocationListener$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLastLatitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLastLongitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLatitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v3

    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLongitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v4

    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getCountry$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v5

    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLocality$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v6

    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getStreet$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v7

    invoke-interface/range {v0 .. v7}, Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;->getLocation(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    :cond_1
    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-virtual {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {v1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLatitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    iget-object v3, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {v3}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLongitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    invoke-static {v0, v1, v2, v3, v4}, Lcom/tamsiree/rxkit/RxLocationTool;->getCountryName(Landroid/content/Context;DD)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$setCountry$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;Ljava/lang/String;)V

    .line 44
    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-virtual {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {v1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLatitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    iget-object v3, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {v3}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLongitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    invoke-static {v0, v1, v2, v3, v4}, Lcom/tamsiree/rxkit/RxLocationTool;->getLocality(Landroid/content/Context;DD)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$setLocality$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;Ljava/lang/String;)V

    .line 45
    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-virtual {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {v1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLatitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    iget-object v3, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {v3}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLongitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    invoke-static {v0, v1, v2, v3, v4}, Lcom/tamsiree/rxkit/RxLocationTool;->getStreet(Landroid/content/Context;DD)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$setStreet$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;Ljava/lang/String;)V

    .line 46
    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getMOnGetLocationListener$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 47
    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getMOnGetLocationListener$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_2
    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLastLatitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLastLongitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLatitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v3

    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLongitude$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v4

    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getCountry$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v5

    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getLocality$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v6

    iget-object p1, p0, Lcom/tamsiree/rxkit/service/RxServiceLocation$mOnLocationChangeListener$1;->this$0:Lcom/tamsiree/rxkit/service/RxServiceLocation;

    invoke-static {p1}, Lcom/tamsiree/rxkit/service/RxServiceLocation;->access$getStreet$p(Lcom/tamsiree/rxkit/service/RxServiceLocation;)Ljava/lang/String;

    move-result-object v7

    invoke-interface/range {v0 .. v7}, Lcom/tamsiree/rxkit/service/RxServiceLocation$OnGetLocationListener;->getLocation(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    return-void
.end method
