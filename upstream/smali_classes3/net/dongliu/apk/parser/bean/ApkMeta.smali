.class public Lnet/dongliu/apk/parser/bean/ApkMeta;
.super Ljava/lang/Object;
.source "ApkMeta.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    }
.end annotation


# instance fields
.field private final anyDensity:Z

.field private final compileSdkVersion:Ljava/lang/String;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final compileSdkVersionCodename:Ljava/lang/String;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final configForSplit:Ljava/lang/String;

.field private final glEsVersion:Lnet/dongliu/apk/parser/bean/GlEsVersion;

.field private final icon:Ljava/lang/String;

.field private final installLocation:Ljava/lang/String;

.field private final isFeatureSplit:Z

.field private final isSplitRequired:Z

.field private final isolatedSplits:Z

.field private final label:Ljava/lang/String;

.field private final largeScreens:Z

.field private final maxSdkVersion:Ljava/lang/String;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final minSdkVersion:Ljava/lang/String;

.field private final normalScreens:Z

.field private final packageName:Ljava/lang/String;

.field private final permissions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/Permission;",
            ">;"
        }
    .end annotation
.end field

.field private final platformBuildVersionCode:Ljava/lang/String;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final platformBuildVersionName:Ljava/lang/String;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final revisionCode:Ljava/lang/Long;

.field private sharedUserId:Ljava/lang/String;

.field private sharedUserLabel:Ljava/lang/String;

.field private final smallScreens:Z

.field private final split:Ljava/lang/String;

.field private final targetSdkVersion:Ljava/lang/String;

.field private final usesFeatures:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/UseFeature;",
            ">;"
        }
    .end annotation
.end field

.field private final usesPermissions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final versionCode:Ljava/lang/Long;

.field private final versionName:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$000(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->packageName:Ljava/lang/String;

    .line 54
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$100(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->label:Ljava/lang/String;

    .line 55
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$200(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->icon:Ljava/lang/String;

    .line 56
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$300(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->versionName:Ljava/lang/String;

    .line 57
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$400(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->versionCode:Ljava/lang/Long;

    .line 58
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$500(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->revisionCode:Ljava/lang/Long;

    .line 59
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$600(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->sharedUserId:Ljava/lang/String;

    .line 60
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$700(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->sharedUserLabel:Ljava/lang/String;

    .line 61
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$800(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->split:Ljava/lang/String;

    .line 62
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$900(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->configForSplit:Ljava/lang/String;

    .line 63
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$1000(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->isFeatureSplit:Z

    .line 64
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$1100(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->isSplitRequired:Z

    .line 65
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$1200(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->isolatedSplits:Z

    .line 66
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$1300(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->installLocation:Ljava/lang/String;

    .line 67
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$1400(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->minSdkVersion:Ljava/lang/String;

    .line 68
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$1500(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->targetSdkVersion:Ljava/lang/String;

    .line 69
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$1600(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->maxSdkVersion:Ljava/lang/String;

    .line 70
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$1700(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->compileSdkVersion:Ljava/lang/String;

    .line 71
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$1800(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->compileSdkVersionCodename:Ljava/lang/String;

    .line 72
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$1900(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->platformBuildVersionCode:Ljava/lang/String;

    .line 73
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$2000(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->platformBuildVersionName:Ljava/lang/String;

    .line 74
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$2100(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Lnet/dongliu/apk/parser/bean/GlEsVersion;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->glEsVersion:Lnet/dongliu/apk/parser/bean/GlEsVersion;

    .line 75
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$2200(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->anyDensity:Z

    .line 76
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$2300(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->smallScreens:Z

    .line 77
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$2400(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->normalScreens:Z

    .line 78
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$2500(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->largeScreens:Z

    .line 79
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$2600(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->usesPermissions:Ljava/util/List;

    .line 80
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$2700(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->usesFeatures:Ljava/util/List;

    .line 81
    invoke-static {p1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->access$2800(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->permissions:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;Lnet/dongliu/apk/parser/bean/ApkMeta$1;)V
    .locals 0

    .line 14
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/bean/ApkMeta;-><init>(Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;)V

    return-void
.end method

.method public static newBuilder()Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;
    .locals 2

    .line 85
    new-instance v0, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;-><init>(Lnet/dongliu/apk/parser/bean/ApkMeta$1;)V

    return-object v0
.end method


# virtual methods
.method public addPermission(Lnet/dongliu/apk/parser/bean/Permission;)V
    .locals 1

    .line 231
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->permissions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addUseFeatures(Lnet/dongliu/apk/parser/bean/UseFeature;)V
    .locals 1

    .line 223
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->usesFeatures:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addUsesPermission(Ljava/lang/String;)V
    .locals 1

    .line 170
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->usesPermissions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getCompileSdkVersion()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 147
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->compileSdkVersion:Ljava/lang/String;

    return-object v0
.end method

.method public getCompileSdkVersionCodename()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 152
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->compileSdkVersionCodename:Ljava/lang/String;

    return-object v0
.end method

.method public getConfigForSplit()Ljava/lang/String;
    .locals 1

    .line 117
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->configForSplit:Ljava/lang/String;

    return-object v0
.end method

.method public getGlEsVersion()Lnet/dongliu/apk/parser/bean/GlEsVersion;
    .locals 1

    .line 215
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->glEsVersion:Lnet/dongliu/apk/parser/bean/GlEsVersion;

    return-object v0
.end method

.method public getIcon()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 181
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->icon:Ljava/lang/String;

    return-object v0
.end method

.method public getInstallLocation()Ljava/lang/String;
    .locals 1

    .line 227
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->installLocation:Ljava/lang/String;

    return-object v0
.end method

.method public getLabel()Ljava/lang/String;
    .locals 1

    .line 195
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->label:Ljava/lang/String;

    return-object v0
.end method

.method public getMaxSdkVersion()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 142
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->maxSdkVersion:Ljava/lang/String;

    return-object v0
.end method

.method public getMinSdkVersion()Ljava/lang/String;
    .locals 1

    .line 133
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->minSdkVersion:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 188
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->label:Ljava/lang/String;

    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public getPermissions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/Permission;",
            ">;"
        }
    .end annotation

    .line 235
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->permissions:Ljava/util/List;

    return-object v0
.end method

.method public getPlatformBuildVersionCode()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 157
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->platformBuildVersionCode:Ljava/lang/String;

    return-object v0
.end method

.method public getPlatformBuildVersionName()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 162
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->platformBuildVersionName:Ljava/lang/String;

    return-object v0
.end method

.method public getRevisionCode()Ljava/lang/Long;
    .locals 1

    .line 101
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->revisionCode:Ljava/lang/Long;

    return-object v0
.end method

.method public getSharedUserId()Ljava/lang/String;
    .locals 1

    .line 105
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->sharedUserId:Ljava/lang/String;

    return-object v0
.end method

.method public getSharedUserLabel()Ljava/lang/String;
    .locals 1

    .line 109
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->sharedUserLabel:Ljava/lang/String;

    return-object v0
.end method

.method public getSplit()Ljava/lang/String;
    .locals 1

    .line 113
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->split:Ljava/lang/String;

    return-object v0
.end method

.method public getTargetSdkVersion()Ljava/lang/String;
    .locals 1

    .line 137
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->targetSdkVersion:Ljava/lang/String;

    return-object v0
.end method

.method public getUsesFeatures()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/UseFeature;",
            ">;"
        }
    .end annotation

    .line 219
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->usesFeatures:Ljava/util/List;

    return-object v0
.end method

.method public getUsesPermissions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 166
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->usesPermissions:Ljava/util/List;

    return-object v0
.end method

.method public getVersionCode()Ljava/lang/Long;
    .locals 1

    .line 97
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->versionCode:Ljava/lang/Long;

    return-object v0
.end method

.method public getVersionName()Ljava/lang/String;
    .locals 1

    .line 93
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->versionName:Ljava/lang/String;

    return-object v0
.end method

.method public isAnyDensity()Z
    .locals 1

    .line 199
    iget-boolean v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->anyDensity:Z

    return v0
.end method

.method public isFeatureSplit()Z
    .locals 1

    .line 121
    iget-boolean v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->isFeatureSplit:Z

    return v0
.end method

.method public isIsolatedSplits()Z
    .locals 1

    .line 129
    iget-boolean v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->isolatedSplits:Z

    return v0
.end method

.method public isLargeScreens()Z
    .locals 1

    .line 211
    iget-boolean v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->largeScreens:Z

    return v0
.end method

.method public isNormalScreens()Z
    .locals 1

    .line 207
    iget-boolean v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->normalScreens:Z

    return v0
.end method

.method public isSmallScreens()Z
    .locals 1

    .line 203
    iget-boolean v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->smallScreens:Z

    return v0
.end method

.method public isSplitRequired()Z
    .locals 1

    .line 125
    iget-boolean v0, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->isSplitRequired:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 241
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "packageName: \t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nlabel: \t"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nicon: \t"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->icon:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nversionName: \t"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nversionCode: \t"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->versionCode:Ljava/lang/Long;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nminSdkVersion: \t"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->minSdkVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\ntargetSdkVersion: \t"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->targetSdkVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nmaxSdkVersion: \t"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/ApkMeta;->maxSdkVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
