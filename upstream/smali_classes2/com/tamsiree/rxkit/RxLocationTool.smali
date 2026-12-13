.class public final Lcom/tamsiree/rxkit/RxLocationTool;
.super Ljava/lang/Object;
.source "RxLocationTool.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;,
        Lcom/tamsiree/rxkit/RxLocationTool$MyLocationListener;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRxLocationTool.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RxLocationTool.kt\ncom/tamsiree/rxkit/RxLocationTool\n*L\n1#1,523:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000l\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0006\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u000b\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0002@AB\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u0004H\u0007J\u0018\u0010\u0015\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u0004H\u0007J\u0018\u0010\u0016\u001a\u00020\u00122\u0006\u0010\u0017\u001a\u00020\u00042\u0006\u0010\u0018\u001a\u00020\u0004H\u0007J\u0018\u0010\u0019\u001a\u00020\u00122\u0006\u0010\u001a\u001a\u00020\u00042\u0006\u0010\u001b\u001a\u00020\u0004H\u0007J\u0018\u0010\u001c\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u00020\u00042\u0006\u0010\u001e\u001a\u00020\u0004H\u0007J\u001a\u0010\u001f\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u001a\u001a\u00020\u00042\u0006\u0010\u001b\u001a\u00020\u0004H\u0007J$\u0010 \u001a\u0004\u0018\u00010!2\u0008\u0010\"\u001a\u0004\u0018\u00010#2\u0006\u0010$\u001a\u00020\u00042\u0006\u0010%\u001a\u00020\u0004H\u0007J\"\u0010&\u001a\u00020\'2\u0008\u0010\"\u001a\u0004\u0018\u00010#2\u0006\u0010$\u001a\u00020\u00042\u0006\u0010%\u001a\u00020\u0004H\u0007J\"\u0010(\u001a\u00020\'2\u0008\u0010\"\u001a\u0004\u0018\u00010#2\u0006\u0010$\u001a\u00020\u00042\u0006\u0010%\u001a\u00020\u0004H\u0007J\"\u0010)\u001a\u00020\'2\u0008\u0010\"\u001a\u0004\u0018\u00010#2\u0006\u0010$\u001a\u00020\u00042\u0006\u0010%\u001a\u00020\u0004H\u0007J\u0010\u0010*\u001a\u00020\'2\u0006\u0010+\u001a\u00020\u0004H\u0007J\u0010\u0010,\u001a\u00020-2\u0006\u0010\"\u001a\u00020#H\u0007J\u0010\u0010.\u001a\u00020-2\u0006\u0010\"\u001a\u00020#H\u0007J\u001a\u0010/\u001a\u00020-2\u0006\u0010+\u001a\u0002002\u0008\u00101\u001a\u0004\u0018\u000100H\u0007J\u0010\u00102\u001a\u0002032\u0006\u0010\"\u001a\u00020#H\u0007J\u0018\u00104\u001a\u00020-2\u0006\u0010\u001a\u001a\u00020\u00042\u0006\u0010\u001b\u001a\u00020\u0004H\u0007J*\u00105\u001a\u00020-2\u0006\u0010\"\u001a\u00020#2\u0006\u00106\u001a\u0002072\u0006\u00108\u001a\u0002072\u0008\u00109\u001a\u0004\u0018\u00010\u000bH\u0007J\u0018\u0010:\u001a\u00020\u00122\u0006\u0010\u001a\u001a\u00020\u00042\u0006\u0010\u001b\u001a\u00020\u0004H\u0002J\u0018\u0010;\u001a\u00020\u00042\u0006\u0010<\u001a\u00020\u00042\u0006\u0010=\u001a\u00020\u0004H\u0002J\u0018\u0010>\u001a\u00020\u00042\u0006\u0010<\u001a\u00020\u00042\u0006\u0010=\u001a\u00020\u0004H\u0002J\u0008\u0010?\u001a\u000203H\u0007R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0005\u001a\u00020\u00068BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0007\u0010\u0008R\u000e\u0010\t\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006B"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/RxLocationTool;",
        "",
        "()V",
        "a",
        "",
        "criteria",
        "Landroid/location/Criteria;",
        "getCriteria",
        "()Landroid/location/Criteria;",
        "ee",
        "mListener",
        "Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;",
        "mLocationManager",
        "Landroid/location/LocationManager;",
        "myLocationListener",
        "Lcom/tamsiree/rxkit/RxLocationTool$MyLocationListener;",
        "pi",
        "BD09ToGCJ02",
        "Lcom/tamsiree/rxkit/model/Gps;",
        "bdLon",
        "bdLat",
        "BD09ToGPS84",
        "GCJ02ToBD09",
        "ggLon",
        "ggLat",
        "GCJ02ToGPS84",
        "lon",
        "lat",
        "GPS84ToBD09",
        "gpsLon",
        "gpsLat",
        "GPS84ToGCJ02",
        "getAddress",
        "Landroid/location/Address;",
        "context",
        "Landroid/content/Context;",
        "latitude",
        "longitude",
        "getCountryName",
        "",
        "getLocality",
        "getStreet",
        "gpsToDegree",
        "location",
        "isGpsEnabled",
        "",
        "isLocationEnabled",
        "isMove",
        "Landroid/location/Location;",
        "preLocation",
        "openGpsSettings",
        "",
        "outOfChina",
        "registerLocation",
        "minTime",
        "",
        "minDistance",
        "listener",
        "transform",
        "transformLat",
        "x",
        "y",
        "transformLon",
        "unRegisterLocation",
        "MyLocationListener",
        "OnLocationChangeListener",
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
.field public static final INSTANCE:Lcom/tamsiree/rxkit/RxLocationTool;

.field public static final a:D = 6378245.0

.field public static final ee:D = 0.006693421622965943

.field private static mListener:Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener; = null

.field private static mLocationManager:Landroid/location/LocationManager; = null

.field private static myLocationListener:Lcom/tamsiree/rxkit/RxLocationTool$MyLocationListener; = null

.field public static final pi:D = 3.141592653589793


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    new-instance v0, Lcom/tamsiree/rxkit/RxLocationTool;

    invoke-direct {v0}, Lcom/tamsiree/rxkit/RxLocationTool;-><init>()V

    sput-object v0, Lcom/tamsiree/rxkit/RxLocationTool;->INSTANCE:Lcom/tamsiree/rxkit/RxLocationTool;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final BD09ToGCJ02(DD)Lcom/tamsiree/rxkit/model/Gps;
    .locals 8
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-wide v0, 0x3f7a9fbe76c8b439L    # 0.0065

    sub-double/2addr p0, v0

    const-wide v0, 0x3f789374bc6a7efaL    # 0.006

    sub-double/2addr p2, v0

    mul-double v0, p0, p0

    mul-double v2, p2, p2

    add-double/2addr v0, v2

    .line 320
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double v4, p2, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    const-wide v6, 0x3ef4f8b588e368f1L    # 2.0E-5

    mul-double/2addr v4, v6

    sub-double/2addr v0, v4

    .line 321
    invoke-static {p2, p3, p0, p1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p2

    mul-double/2addr p0, v2

    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide p0

    const-wide v2, 0x3ec92a737110e454L    # 3.0E-6

    mul-double/2addr p0, v2

    sub-double/2addr p2, p0

    .line 322
    invoke-static {p2, p3}, Ljava/lang/Math;->cos(D)D

    move-result-wide p0

    mul-double/2addr p0, v0

    .line 323
    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p2

    mul-double/2addr v0, p2

    .line 324
    new-instance p2, Lcom/tamsiree/rxkit/model/Gps;

    invoke-direct {p2, p0, p1, v0, v1}, Lcom/tamsiree/rxkit/model/Gps;-><init>(DD)V

    return-object p2
.end method

.method public static final BD09ToGPS84(DD)Lcom/tamsiree/rxkit/model/Gps;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 338
    invoke-static {p0, p1, p2, p3}, Lcom/tamsiree/rxkit/RxLocationTool;->BD09ToGCJ02(DD)Lcom/tamsiree/rxkit/model/Gps;

    move-result-object p0

    .line 339
    invoke-virtual {p0}, Lcom/tamsiree/rxkit/model/Gps;->getLongitude()D

    move-result-wide p1

    invoke-virtual {p0}, Lcom/tamsiree/rxkit/model/Gps;->getLatitude()D

    move-result-wide v0

    invoke-static {p1, p2, v0, v1}, Lcom/tamsiree/rxkit/RxLocationTool;->GCJ02ToGPS84(DD)Lcom/tamsiree/rxkit/model/Gps;

    move-result-object p0

    return-object p0
.end method

.method public static final GCJ02ToBD09(DD)Lcom/tamsiree/rxkit/model/Gps;
    .locals 8
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    mul-double v0, p0, p0

    mul-double v2, p2, p2

    add-double/2addr v0, v2

    .line 300
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double v4, p2, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    const-wide v6, 0x3ef4f8b588e368f1L    # 2.0E-5

    mul-double/2addr v4, v6

    add-double/2addr v0, v4

    .line 301
    invoke-static {p2, p3, p0, p1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p2

    mul-double/2addr p0, v2

    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide p0

    const-wide v2, 0x3ec92a737110e454L    # 3.0E-6

    mul-double/2addr p0, v2

    add-double/2addr p2, p0

    .line 302
    invoke-static {p2, p3}, Ljava/lang/Math;->cos(D)D

    move-result-wide p0

    mul-double/2addr p0, v0

    const-wide v2, 0x3f7a9fbe76c8b439L    # 0.0065

    add-double/2addr p0, v2

    .line 303
    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p2

    mul-double/2addr v0, p2

    const-wide p2, 0x3f789374bc6a7efaL    # 0.006

    add-double/2addr v0, p2

    .line 304
    new-instance p2, Lcom/tamsiree/rxkit/model/Gps;

    invoke-direct {p2, p0, p1, v0, v1}, Lcom/tamsiree/rxkit/model/Gps;-><init>(DD)V

    return-object p2
.end method

.method public static final GCJ02ToGPS84(DD)Lcom/tamsiree/rxkit/model/Gps;
    .locals 5
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 284
    sget-object v0, Lcom/tamsiree/rxkit/RxLocationTool;->INSTANCE:Lcom/tamsiree/rxkit/RxLocationTool;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/tamsiree/rxkit/RxLocationTool;->transform(DD)Lcom/tamsiree/rxkit/model/Gps;

    move-result-object v0

    const/4 v1, 0x2

    int-to-double v1, v1

    mul-double/2addr p0, v1

    .line 285
    invoke-virtual {v0}, Lcom/tamsiree/rxkit/model/Gps;->getLongitude()D

    move-result-wide v3

    sub-double/2addr p0, v3

    mul-double/2addr p2, v1

    .line 286
    invoke-virtual {v0}, Lcom/tamsiree/rxkit/model/Gps;->getLatitude()D

    move-result-wide v0

    sub-double/2addr p2, v0

    .line 287
    new-instance v0, Lcom/tamsiree/rxkit/model/Gps;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/tamsiree/rxkit/model/Gps;-><init>(DD)V

    return-object v0
.end method

.method public static final GPS84ToBD09(DD)Lcom/tamsiree/rxkit/model/Gps;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 353
    invoke-static {p0, p1, p2, p3}, Lcom/tamsiree/rxkit/RxLocationTool;->GPS84ToGCJ02(DD)Lcom/tamsiree/rxkit/model/Gps;

    move-result-object p0

    if-nez p0, :cond_0

    .line 354
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxkit/model/Gps;->getLongitude()D

    move-result-wide p1

    invoke-virtual {p0}, Lcom/tamsiree/rxkit/model/Gps;->getLatitude()D

    move-result-wide v0

    invoke-static {p1, p2, v0, v1}, Lcom/tamsiree/rxkit/RxLocationTool;->GCJ02ToBD09(DD)Lcom/tamsiree/rxkit/model/Gps;

    move-result-object p0

    return-object p0
.end method

.method public static final GPS84ToGCJ02(DD)Lcom/tamsiree/rxkit/model/Gps;
    .locals 17
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 258
    invoke-static/range {p0 .. p3}, Lcom/tamsiree/rxkit/RxLocationTool;->outOfChina(DD)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 261
    :cond_0
    sget-object v0, Lcom/tamsiree/rxkit/RxLocationTool;->INSTANCE:Lcom/tamsiree/rxkit/RxLocationTool;

    const-wide v1, 0x405a400000000000L    # 105.0

    sub-double v1, p0, v1

    const-wide v3, 0x4041800000000000L    # 35.0

    sub-double v3, p2, v3

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/tamsiree/rxkit/RxLocationTool;->transformLat(DD)D

    move-result-wide v5

    .line 262
    invoke-direct {v0, v1, v2, v3, v4}, Lcom/tamsiree/rxkit/RxLocationTool;->transformLon(DD)D

    move-result-wide v0

    const-wide v2, 0x4066800000000000L    # 180.0

    div-double v7, p2, v2

    const-wide v9, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v7, v9

    .line 264
    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    const/4 v4, 0x1

    int-to-double v13, v4

    const-wide v15, 0x3f7b6a8faf80ef0bL    # 0.006693421622965943

    mul-double/2addr v15, v11

    mul-double/2addr v15, v11

    sub-double/2addr v13, v15

    .line 266
    invoke-static {v13, v14}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v11

    mul-double/2addr v5, v2

    const-wide v15, 0x41582b102de355c1L    # 6335552.717000426

    mul-double/2addr v13, v11

    div-double/2addr v15, v13

    mul-double/2addr v15, v9

    div-double/2addr v5, v15

    mul-double/2addr v0, v2

    const-wide v2, 0x415854c140000000L    # 6378245.0

    div-double/2addr v2, v11

    .line 268
    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    mul-double/2addr v2, v7

    mul-double/2addr v2, v9

    div-double/2addr v0, v2

    add-double v2, p2, v5

    add-double v0, p0, v0

    .line 271
    new-instance v4, Lcom/tamsiree/rxkit/model/Gps;

    invoke-direct {v4, v0, v1, v2, v3}, Lcom/tamsiree/rxkit/model/Gps;-><init>(DD)V

    return-object v4
.end method

.method public static final synthetic access$getMListener$p(Lcom/tamsiree/rxkit/RxLocationTool;)Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;
    .locals 0

    .line 26
    sget-object p0, Lcom/tamsiree/rxkit/RxLocationTool;->mListener:Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;

    return-object p0
.end method

.method public static final synthetic access$setMListener$p(Lcom/tamsiree/rxkit/RxLocationTool;Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;)V
    .locals 0

    .line 26
    sput-object p1, Lcom/tamsiree/rxkit/RxLocationTool;->mListener:Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;

    return-void
.end method

.method public static final getAddress(Landroid/content/Context;DD)Landroid/location/Address;
    .locals 6
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 173
    new-instance v0, Landroid/location/Geocoder;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/location/Geocoder;-><init>(Landroid/content/Context;Ljava/util/Locale;)V

    const/4 v5, 0x1

    move-wide v1, p1

    move-wide v3, p3

    .line 175
    :try_start_0
    invoke-virtual/range {v0 .. v5}, Landroid/location/Geocoder;->getFromLocation(DDI)Ljava/util/List;

    move-result-object p0

    .line 176
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_0

    const/4 p1, 0x0

    .line 177
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/location/Address;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 180
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static final getCountryName(Landroid/content/Context;DD)Ljava/lang/String;
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 195
    invoke-static {p0, p1, p2, p3, p4}, Lcom/tamsiree/rxkit/RxLocationTool;->getAddress(Landroid/content/Context;DD)Landroid/location/Address;

    move-result-object p0

    if-nez p0, :cond_0

    .line 196
    const-string p0, "unknown"

    return-object p0

    :cond_0
    invoke-virtual {p0}, Landroid/location/Address;->getCountryName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "address.countryName"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final getCriteria()Landroid/location/Criteria;
    .locals 2

    .line 147
    new-instance v0, Landroid/location/Criteria;

    invoke-direct {v0}, Landroid/location/Criteria;-><init>()V

    const/4 v1, 0x1

    .line 149
    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setAccuracy(I)V

    .line 151
    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setSpeedRequired(Z)V

    .line 153
    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setCostAllowed(Z)V

    .line 155
    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setBearingRequired(Z)V

    .line 157
    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setAltitudeRequired(Z)V

    .line 159
    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setPowerRequirement(I)V

    return-object v0
.end method

.method public static final getLocality(Landroid/content/Context;DD)Ljava/lang/String;
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 209
    invoke-static {p0, p1, p2, p3, p4}, Lcom/tamsiree/rxkit/RxLocationTool;->getAddress(Landroid/content/Context;DD)Landroid/location/Address;

    move-result-object p0

    if-nez p0, :cond_0

    .line 210
    const-string p0, "unknown"

    return-object p0

    :cond_0
    invoke-virtual {p0}, Landroid/location/Address;->getLocality()Ljava/lang/String;

    move-result-object p0

    const-string p1, "address.locality"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static final getStreet(Landroid/content/Context;DD)Ljava/lang/String;
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 223
    invoke-static {p0, p1, p2, p3, p4}, Lcom/tamsiree/rxkit/RxLocationTool;->getAddress(Landroid/content/Context;DD)Landroid/location/Address;

    move-result-object p0

    if-nez p0, :cond_0

    .line 224
    const-string p0, "unknown"

    return-object p0

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/location/Address;->getAddressLine(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "address.getAddressLine(0)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static final gpsToDegree(D)Ljava/lang/String;
    .locals 8
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 236
    invoke-static {p0, p1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    sub-double/2addr p0, v0

    const/16 v2, 0x3c

    int-to-double v2, v2

    mul-double/2addr p0, v2

    .line 238
    invoke-static {p0, p1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    .line 240
    new-instance v6, Ljava/text/DecimalFormat;

    const-string v7, "#.##"

    invoke-direct {v6, v7}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    sub-double/2addr p0, v4

    mul-double/2addr p0, v2

    invoke-virtual {v6, p0, p1}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    .line 241
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    double-to-int v0, v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\u00b0"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    double-to-int v0, v4

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\u2032"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\u2033"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final isGpsEnabled(Landroid/content/Context;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    const-string v0, "location"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    check-cast p0, Landroid/location/LocationManager;

    .line 47
    const-string v0, "gps"

    invoke-virtual {p0, v0}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 46
    :cond_0
    new-instance p0, Lkotlin/TypeCastException;

    const-string v0, "null cannot be cast to non-null type android.location.LocationManager"

    invoke-direct {p0, v0}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final isLocationEnabled(Landroid/content/Context;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 57
    const-string v0, "location"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    check-cast p0, Landroid/location/LocationManager;

    .line 58
    const-string v0, "network"

    invoke-virtual {p0, v0}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "gps"

    invoke-virtual {p0, v0}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0

    .line 57
    :cond_2
    new-instance p0, Lkotlin/TypeCastException;

    const-string v0, "null cannot be cast to non-null type android.location.LocationManager"

    invoke-direct {p0, v0}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final isMove(Landroid/location/Location;Landroid/location/Location;)Z
    .locals 10
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "location"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    if-eqz p1, :cond_8

    .line 429
    invoke-virtual {p0}, Landroid/location/Location;->getSpeed()F

    move-result v1

    float-to-double v1, v1

    const-wide v3, 0x400ccccccccccccdL    # 3.6

    mul-double/2addr v1, v3

    .line 430
    invoke-virtual {p0, p1}, Landroid/location/Location;->distanceTo(Landroid/location/Location;)F

    move-result v3

    float-to-double v3, v3

    .line 431
    invoke-virtual {p1}, Landroid/location/Location;->getBearing()F

    move-result p1

    invoke-virtual {p0}, Landroid/location/Location;->getBearing()F

    move-result p0

    sub-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    float-to-double p0, p0

    const/16 v5, 0xb4

    int-to-double v5, v5

    cmpl-double v5, p0, v5

    if-lez v5, :cond_0

    const/16 v5, 0x168

    int-to-double v5, v5

    sub-double p0, v5, p0

    :cond_0
    const-wide/16 v5, 0x0

    cmpg-double v5, v1, v5

    const/4 v6, 0x0

    if-eqz v5, :cond_7

    const/16 v5, 0x23

    int-to-double v7, v5

    cmpg-double v5, v1, v7

    const/16 v7, 0xa

    if-gez v5, :cond_2

    const/4 v5, 0x3

    int-to-double v8, v5

    cmpl-double v5, v3, v8

    if-lez v5, :cond_2

    int-to-double v8, v7

    cmpg-double v5, v3, v8

    if-gez v5, :cond_2

    cmpl-double p0, p0, v8

    if-lez p0, :cond_1

    return v0

    :cond_1
    return v6

    :cond_2
    const/16 p0, 0x28

    int-to-double p0, p0

    cmpg-double p0, v1, p0

    const/16 p1, 0x64

    if-gez p0, :cond_3

    int-to-double v8, v7

    cmpl-double p0, v3, v8

    if-lez p0, :cond_3

    int-to-double v8, p1

    cmpg-double p0, v3, v8

    if-ltz p0, :cond_6

    :cond_3
    const/16 p0, 0x32

    int-to-double v8, p0

    cmpg-double p0, v1, v8

    if-gez p0, :cond_4

    int-to-double v8, v7

    cmpl-double p0, v3, v8

    if-lez p0, :cond_4

    int-to-double v8, p1

    cmpg-double p0, v3, v8

    if-ltz p0, :cond_6

    :cond_4
    const/16 p0, 0x3c

    int-to-double v8, p0

    cmpg-double p0, v1, v8

    if-gez p0, :cond_5

    int-to-double v7, v7

    cmpl-double p0, v3, v7

    if-lez p0, :cond_5

    int-to-double v7, p1

    cmpg-double p0, v3, v7

    if-ltz p0, :cond_6

    :cond_5
    const/16 p0, 0x270f

    int-to-double v7, p0

    cmpg-double p0, v1, v7

    if-gez p0, :cond_7

    int-to-double p0, p1

    cmpl-double p0, v3, p0

    if-lez p0, :cond_7

    :cond_6
    return v0

    :cond_7
    return v6

    :cond_8
    return v0
.end method

.method public static final openGpsSettings(Landroid/content/Context;)V
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.LOCATION_SOURCE_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    .line 67
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 68
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static final outOfChina(DD)Z
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-wide v0, 0x4052004189374bc7L    # 72.004

    cmpg-double v0, p0, v0

    if-ltz v0, :cond_1

    const-wide v0, 0x40613ab5dcc63f14L    # 137.8347

    cmpl-double p0, p0, v0

    if-gtz p0, :cond_1

    const-wide p0, 0x3fea89a027525461L    # 0.8293

    cmpg-double p0, p2, p0

    if-ltz p0, :cond_1

    const-wide p0, 0x404be9de69ad42c4L    # 55.8271

    cmpl-double p0, p2, p0

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static final registerLocation(Landroid/content/Context;JJLcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;)Z
    .locals 10
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-nez p5, :cond_0

    return v0

    .line 98
    :cond_0
    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    const-string v2, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-static {p0, v2}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    if-eqz v4, :cond_1

    .line 99
    check-cast p0, Landroid/app/Activity;

    new-array p1, v3, [Ljava/lang/String;

    aput-object v1, p1, v0

    invoke-static {p0, p1, v3}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    .line 100
    new-array p1, v3, [Ljava/lang/String;

    aput-object v2, p1, v0

    invoke-static {p0, p1, v3}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    return v0

    .line 103
    :cond_1
    const-string v1, "location"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_8

    check-cast v1, Landroid/location/LocationManager;

    sput-object v1, Lcom/tamsiree/rxkit/RxLocationTool;->mLocationManager:Landroid/location/LocationManager;

    .line 104
    sput-object p5, Lcom/tamsiree/rxkit/RxLocationTool;->mListener:Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;

    .line 105
    invoke-static {p0}, Lcom/tamsiree/rxkit/RxLocationTool;->isLocationEnabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 106
    const-string p1, "\u65e0\u6cd5\u5b9a\u4f4d\uff0c\u8bf7\u6253\u5f00\u5b9a\u4f4d\u670d\u52a1"

    const/16 p2, 0x1f4

    invoke-static {p0, p1, p2}, Lcom/tamsiree/rxkit/view/RxToast;->showToast(Landroid/content/Context;Ljava/lang/String;I)V

    return v0

    .line 109
    :cond_2
    sget-object p0, Lcom/tamsiree/rxkit/RxLocationTool;->mLocationManager:Landroid/location/LocationManager;

    if-nez p0, :cond_3

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_3
    sget-object v0, Lcom/tamsiree/rxkit/RxLocationTool;->INSTANCE:Lcom/tamsiree/rxkit/RxLocationTool;

    invoke-direct {v0}, Lcom/tamsiree/rxkit/RxLocationTool;->getCriteria()Landroid/location/Criteria;

    move-result-object v0

    invoke-virtual {p0, v0, v3}, Landroid/location/LocationManager;->getBestProvider(Landroid/location/Criteria;Z)Ljava/lang/String;

    move-result-object v5

    .line 110
    sget-object p0, Lcom/tamsiree/rxkit/RxLocationTool;->mLocationManager:Landroid/location/LocationManager;

    if-nez p0, :cond_4

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_4
    invoke-virtual {p0, v5}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 112
    invoke-interface {p5, p0}, Lcom/tamsiree/rxkit/RxLocationTool$OnLocationChangeListener;->getLastKnownLocation(Landroid/location/Location;)V

    .line 114
    :cond_5
    sget-object p0, Lcom/tamsiree/rxkit/RxLocationTool;->myLocationListener:Lcom/tamsiree/rxkit/RxLocationTool$MyLocationListener;

    if-nez p0, :cond_6

    .line 115
    new-instance p0, Lcom/tamsiree/rxkit/RxLocationTool$MyLocationListener;

    invoke-direct {p0}, Lcom/tamsiree/rxkit/RxLocationTool$MyLocationListener;-><init>()V

    sput-object p0, Lcom/tamsiree/rxkit/RxLocationTool;->myLocationListener:Lcom/tamsiree/rxkit/RxLocationTool$MyLocationListener;

    .line 117
    :cond_6
    sget-object v4, Lcom/tamsiree/rxkit/RxLocationTool;->mLocationManager:Landroid/location/LocationManager;

    if-nez v4, :cond_7

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_7
    long-to-float v8, p3

    sget-object p0, Lcom/tamsiree/rxkit/RxLocationTool;->myLocationListener:Lcom/tamsiree/rxkit/RxLocationTool$MyLocationListener;

    move-object v9, p0

    check-cast v9, Landroid/location/LocationListener;

    move-wide v6, p1

    invoke-virtual/range {v4 .. v9}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    return v3

    .line 103
    :cond_8
    new-instance p0, Lkotlin/TypeCastException;

    const-string p1, "null cannot be cast to non-null type android.location.LocationManager"

    invoke-direct {p0, p1}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final transform(DD)Lcom/tamsiree/rxkit/model/Gps;
    .locals 21

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    .line 377
    invoke-static/range {p1 .. p4}, Lcom/tamsiree/rxkit/RxLocationTool;->outOfChina(DD)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 378
    new-instance v5, Lcom/tamsiree/rxkit/model/Gps;

    invoke-direct {v5, v1, v2, v3, v4}, Lcom/tamsiree/rxkit/model/Gps;-><init>(DD)V

    return-object v5

    :cond_0
    const-wide v5, 0x405a400000000000L    # 105.0

    sub-double v5, v1, v5

    const-wide v7, 0x4041800000000000L    # 35.0

    sub-double v7, v3, v7

    .line 380
    invoke-direct {v0, v5, v6, v7, v8}, Lcom/tamsiree/rxkit/RxLocationTool;->transformLat(DD)D

    move-result-wide v9

    .line 381
    invoke-direct {v0, v5, v6, v7, v8}, Lcom/tamsiree/rxkit/RxLocationTool;->transformLon(DD)D

    move-result-wide v5

    const-wide v7, 0x4066800000000000L    # 180.0

    div-double v11, v3, v7

    const-wide v13, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v11, v13

    .line 383
    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v15

    move-wide/from16 v17, v7

    const/4 v7, 0x1

    int-to-double v7, v7

    const-wide v19, 0x3f7b6a8faf80ef0bL    # 0.006693421622965943

    mul-double v19, v19, v15

    mul-double v19, v19, v15

    sub-double v7, v7, v19

    .line 385
    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v15

    mul-double v9, v9, v17

    const-wide v19, 0x41582b102de355c1L    # 6335552.717000426

    mul-double/2addr v7, v15

    div-double v19, v19, v7

    mul-double v19, v19, v13

    div-double v9, v9, v19

    mul-double v5, v5, v17

    const-wide v7, 0x415854c140000000L    # 6378245.0

    div-double/2addr v7, v15

    .line 387
    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    mul-double/2addr v7, v11

    mul-double/2addr v7, v13

    div-double/2addr v5, v7

    add-double/2addr v3, v9

    add-double/2addr v1, v5

    .line 390
    new-instance v5, Lcom/tamsiree/rxkit/model/Gps;

    invoke-direct {v5, v1, v2, v3, v4}, Lcom/tamsiree/rxkit/model/Gps;-><init>(DD)V

    return-object v5
.end method

.method private final transformLat(DD)D
    .locals 16

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    mul-double v2, p1, v0

    const-wide/high16 v4, -0x3fa7000000000000L    # -100.0

    add-double/2addr v4, v2

    const-wide/high16 v6, 0x4008000000000000L    # 3.0

    mul-double v8, p3, v6

    add-double/2addr v4, v8

    const-wide v8, 0x3fc999999999999aL    # 0.2

    mul-double v10, p3, v8

    mul-double v10, v10, p3

    add-double/2addr v4, v10

    const-wide v10, 0x3fb999999999999aL    # 0.1

    mul-double v10, v10, p1

    mul-double v10, v10, p3

    add-double/2addr v4, v10

    .line 401
    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    mul-double/2addr v10, v8

    add-double/2addr v4, v10

    const-wide/high16 v8, 0x4018000000000000L    # 6.0

    mul-double v8, v8, p1

    const-wide v10, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v8, v10

    .line 402
    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    const-wide/high16 v12, 0x4034000000000000L    # 20.0

    mul-double/2addr v8, v12

    mul-double/2addr v2, v10

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double/2addr v2, v12

    add-double/2addr v8, v2

    mul-double/2addr v8, v0

    div-double/2addr v8, v6

    add-double/2addr v4, v8

    mul-double v2, p3, v10

    .line 403
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double/2addr v8, v12

    div-double v12, p3, v6

    mul-double/2addr v12, v10

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    const-wide/high16 v14, 0x4044000000000000L    # 40.0

    mul-double/2addr v12, v14

    add-double/2addr v8, v12

    mul-double/2addr v8, v0

    div-double/2addr v8, v6

    add-double/2addr v4, v8

    const-wide/high16 v8, 0x4028000000000000L    # 12.0

    div-double v8, p3, v8

    mul-double/2addr v8, v10

    .line 404
    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    const-wide/high16 v10, 0x4064000000000000L    # 160.0

    mul-double/2addr v8, v10

    const/16 v10, 0x140

    int-to-double v10, v10

    const-wide/high16 v12, 0x403e000000000000L    # 30.0

    div-double/2addr v2, v12

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double/2addr v10, v2

    add-double/2addr v8, v10

    mul-double/2addr v8, v0

    div-double/2addr v8, v6

    add-double/2addr v4, v8

    return-wide v4
.end method

.method private final transformLon(DD)D
    .locals 16

    const-wide v0, 0x4072c00000000000L    # 300.0

    add-double v2, p1, v0

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double v6, p3, v4

    add-double/2addr v2, v6

    const-wide v6, 0x3fb999999999999aL    # 0.1

    mul-double v8, p1, v6

    mul-double v10, v8, p1

    add-double/2addr v2, v10

    mul-double v8, v8, p3

    add-double/2addr v2, v8

    .line 417
    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    mul-double/2addr v8, v6

    add-double/2addr v2, v8

    const-wide/high16 v6, 0x4018000000000000L    # 6.0

    mul-double v6, v6, p1

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    .line 418
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    const-wide/high16 v10, 0x4034000000000000L    # 20.0

    mul-double/2addr v6, v10

    mul-double v12, p1, v4

    mul-double/2addr v12, v8

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    mul-double/2addr v12, v10

    add-double/2addr v6, v12

    mul-double/2addr v6, v4

    const-wide/high16 v12, 0x4008000000000000L    # 3.0

    div-double/2addr v6, v12

    add-double/2addr v2, v6

    mul-double v6, p1, v8

    .line 419
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    mul-double/2addr v6, v10

    div-double v10, p1, v12

    mul-double/2addr v10, v8

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    const-wide/high16 v14, 0x4044000000000000L    # 40.0

    mul-double/2addr v10, v14

    add-double/2addr v6, v10

    mul-double/2addr v6, v4

    div-double/2addr v6, v12

    add-double/2addr v2, v6

    const-wide/high16 v6, 0x4028000000000000L    # 12.0

    div-double v6, p1, v6

    mul-double/2addr v6, v8

    .line 420
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    const-wide v10, 0x4062c00000000000L    # 150.0

    mul-double/2addr v6, v10

    const-wide/high16 v10, 0x403e000000000000L    # 30.0

    div-double v10, p1, v10

    mul-double/2addr v10, v8

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double/2addr v8, v0

    add-double/2addr v6, v8

    mul-double/2addr v6, v4

    div-double/2addr v6, v12

    add-double/2addr v2, v6

    return-wide v2
.end method

.method public static final unRegisterLocation()V
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 126
    sget-object v0, Lcom/tamsiree/rxkit/RxLocationTool;->mLocationManager:Landroid/location/LocationManager;

    if-eqz v0, :cond_2

    .line 127
    sget-object v1, Lcom/tamsiree/rxkit/RxLocationTool;->myLocationListener:Lcom/tamsiree/rxkit/RxLocationTool$MyLocationListener;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    if-nez v0, :cond_0

    .line 128
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    sget-object v1, Lcom/tamsiree/rxkit/RxLocationTool;->myLocationListener:Lcom/tamsiree/rxkit/RxLocationTool$MyLocationListener;

    check-cast v1, Landroid/location/LocationListener;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    .line 129
    move-object v0, v2

    check-cast v0, Lcom/tamsiree/rxkit/RxLocationTool$MyLocationListener;

    sput-object v2, Lcom/tamsiree/rxkit/RxLocationTool;->myLocationListener:Lcom/tamsiree/rxkit/RxLocationTool$MyLocationListener;

    .line 131
    :cond_1
    move-object v0, v2

    check-cast v0, Landroid/location/LocationManager;

    sput-object v2, Lcom/tamsiree/rxkit/RxLocationTool;->mLocationManager:Landroid/location/LocationManager;

    :cond_2
    return-void
.end method
