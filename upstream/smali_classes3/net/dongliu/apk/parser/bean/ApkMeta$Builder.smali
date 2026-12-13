.class public final Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
.super Ljava/lang/Object;
.source "ApkMeta.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/bean/ApkMeta;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private anyDensity:Z

.field private compileSdkVersion:Ljava/lang/String;

.field private compileSdkVersionCodename:Ljava/lang/String;

.field private configForSplit:Ljava/lang/String;

.field private glEsVersion:Lnet/dongliu/apk/parser/bean/GlEsVersion;

.field private icon:Ljava/lang/String;

.field private installLocation:Ljava/lang/String;

.field private isFeatureSplit:Z

.field private isSplitRequired:Z

.field private isolatedSplits:Z

.field private label:Ljava/lang/String;

.field private largeScreens:Z

.field private maxSdkVersion:Ljava/lang/String;

.field private minSdkVersion:Ljava/lang/String;

.field private normalScreens:Z

.field private packageName:Ljava/lang/String;

.field private permissions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/Permission;",
            ">;"
        }
    .end annotation
.end field

.field private platformBuildVersionCode:Ljava/lang/String;

.field private platformBuildVersionName:Ljava/lang/String;

.field private revisionCode:Ljava/lang/Long;

.field private sharedUserId:Ljava/lang/String;

.field private sharedUserLabel:Ljava/lang/String;

.field private smallScreens:Z

.field private split:Ljava/lang/String;

.field private targetSdkVersion:Ljava/lang/String;

.field private usesFeatures:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/UseFeature;",
            ">;"
        }
    .end annotation
.end field

.field private usesPermissions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private versionCode:Ljava/lang/Long;

.field private versionName:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 282
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 278
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->usesPermissions:Ljava/util/List;

    .line 279
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->usesFeatures:Ljava/util/List;

    .line 280
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->permissions:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lnet/dongliu/apk/parser/bean/ApkMeta$1;)V
    .locals 0

    .line 251
    invoke-direct {p0}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->label:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1000(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Z
    .locals 0

    .line 251
    iget-boolean p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->isFeatureSplit:Z

    return p0
.end method

.method static synthetic access$1100(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Z
    .locals 0

    .line 251
    iget-boolean p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->isSplitRequired:Z

    return p0
.end method

.method static synthetic access$1200(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Z
    .locals 0

    .line 251
    iget-boolean p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->isolatedSplits:Z

    return p0
.end method

.method static synthetic access$1300(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->installLocation:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1400(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->minSdkVersion:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1500(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->targetSdkVersion:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1600(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->maxSdkVersion:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1700(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->compileSdkVersion:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1800(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->compileSdkVersionCodename:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1900(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->platformBuildVersionCode:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->icon:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2000(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->platformBuildVersionName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2100(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Lnet/dongliu/apk/parser/bean/GlEsVersion;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->glEsVersion:Lnet/dongliu/apk/parser/bean/GlEsVersion;

    return-object p0
.end method

.method static synthetic access$2200(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Z
    .locals 0

    .line 251
    iget-boolean p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->anyDensity:Z

    return p0
.end method

.method static synthetic access$2300(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Z
    .locals 0

    .line 251
    iget-boolean p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->smallScreens:Z

    return p0
.end method

.method static synthetic access$2400(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Z
    .locals 0

    .line 251
    iget-boolean p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->normalScreens:Z

    return p0
.end method

.method static synthetic access$2500(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Z
    .locals 0

    .line 251
    iget-boolean p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->largeScreens:Z

    return p0
.end method

.method static synthetic access$2600(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/util/List;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->usesPermissions:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2700(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/util/List;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->usesFeatures:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2800(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/util/List;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->permissions:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$300(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->versionName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/Long;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->versionCode:Ljava/lang/Long;

    return-object p0
.end method

.method static synthetic access$500(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/Long;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->revisionCode:Ljava/lang/Long;

    return-object p0
.end method

.method static synthetic access$600(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->sharedUserId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$700(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->sharedUserLabel:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$800(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->split:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$900(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;
    .locals 0

    .line 251
    iget-object p0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->configForSplit:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public addPermissions(Lnet/dongliu/apk/parser/bean/Permission;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 1

    .line 426
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->permissions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addUsesFeature(Lnet/dongliu/apk/parser/bean/UseFeature;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 1

    .line 421
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->usesFeatures:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addUsesPermission(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 1

    .line 416
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->usesPermissions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public build()Lnet/dongliu/apk/parser/bean/ApkMeta;
    .locals 2

    .line 431
    new-instance v0, Lnet/dongliu/apk/parser/bean/ApkMeta;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lnet/dongliu/apk/parser/bean/ApkMeta;-><init>(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;Lnet/dongliu/apk/parser/bean/ApkMeta$1;)V

    return-object v0
.end method

.method public setAnyDensity(Z)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 396
    iput-boolean p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->anyDensity:Z

    return-object p0
.end method

.method public setCompileSdkVersion(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 371
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->compileSdkVersion:Ljava/lang/String;

    return-object p0
.end method

.method public setCompileSdkVersionCodename(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 376
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->compileSdkVersionCodename:Ljava/lang/String;

    return-object p0
.end method

.method public setConfigForSplit(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 331
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->configForSplit:Ljava/lang/String;

    return-object p0
.end method

.method public setGlEsVersion(Lnet/dongliu/apk/parser/bean/GlEsVersion;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 391
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->glEsVersion:Lnet/dongliu/apk/parser/bean/GlEsVersion;

    return-object p0
.end method

.method public setIcon(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 296
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->icon:Ljava/lang/String;

    return-object p0
.end method

.method public setInstallLocation(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 351
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->installLocation:Ljava/lang/String;

    return-object p0
.end method

.method public setIsFeatureSplit(Z)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 336
    iput-boolean p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->isFeatureSplit:Z

    return-object p0
.end method

.method public setIsSplitRequired(Z)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 341
    iput-boolean p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->isSplitRequired:Z

    return-object p0
.end method

.method public setIsolatedSplits(Z)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 346
    iput-boolean p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->isolatedSplits:Z

    return-object p0
.end method

.method public setLabel(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 291
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->label:Ljava/lang/String;

    return-object p0
.end method

.method public setLargeScreens(Z)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 411
    iput-boolean p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->largeScreens:Z

    return-object p0
.end method

.method public setMaxSdkVersion(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 366
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->maxSdkVersion:Ljava/lang/String;

    return-object p0
.end method

.method public setMinSdkVersion(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 356
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->minSdkVersion:Ljava/lang/String;

    return-object p0
.end method

.method public setNormalScreens(Z)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 406
    iput-boolean p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->normalScreens:Z

    return-object p0
.end method

.method public setPackageName(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 286
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public setPlatformBuildVersionCode(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 381
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->platformBuildVersionCode:Ljava/lang/String;

    return-object p0
.end method

.method public setPlatformBuildVersionName(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 386
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->platformBuildVersionName:Ljava/lang/String;

    return-object p0
.end method

.method public setRevisionCode(Ljava/lang/Long;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 311
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->revisionCode:Ljava/lang/Long;

    return-object p0
.end method

.method public setSharedUserId(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 316
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->sharedUserId:Ljava/lang/String;

    return-object p0
.end method

.method public setSharedUserLabel(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 321
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->sharedUserLabel:Ljava/lang/String;

    return-object p0
.end method

.method public setSmallScreens(Z)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 401
    iput-boolean p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->smallScreens:Z

    return-object p0
.end method

.method public setSplit(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 326
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->split:Ljava/lang/String;

    return-object p0
.end method

.method public setTargetSdkVersion(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 361
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->targetSdkVersion:Ljava/lang/String;

    return-object p0
.end method

.method public setVersionCode(Ljava/lang/Long;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 306
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->versionCode:Ljava/lang/Long;

    return-object p0
.end method

.method public setVersionName(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 0

    .line 301
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->versionName:Ljava/lang/String;

    return-object p0
.end method
