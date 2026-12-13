.class public Ltop/niunaijun/blackbox/fake/service/IXiaomiSettingsProxy;
.super Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/fake/service/IXiaomiSettingsProxy$GlobalGetString;,
        Ltop/niunaijun/blackbox/fake/service/IXiaomiSettingsProxy$GlobalGetStringForUser;,
        Ltop/niunaijun/blackbox/fake/service/IXiaomiSettingsProxy$GetInt;,
        Ltop/niunaijun/blackbox/fake/service/IXiaomiSettingsProxy$GetIntForUser;,
        Ltop/niunaijun/blackbox/fake/service/IXiaomiSettingsProxy$GetString;,
        Ltop/niunaijun/blackbox/fake/service/IXiaomiSettingsProxy$GetStringForUser;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "IXiaomiSettingsProxy"


# direct methods
.method static bridge synthetic -$$Nest$smgetSafeDefaultForXiaomiSettings()Ljava/lang/String;
    .locals 1

    invoke-static {}, Ltop/niunaijun/blackbox/fake/service/IXiaomiSettingsProxy;->getSafeDefaultForXiaomiSettings()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smgetSafeDefaultIntForXiaomiSettings()I
    .locals 1

    invoke-static {}, Ltop/niunaijun/blackbox/fake/service/IXiaomiSettingsProxy;->getSafeDefaultIntForXiaomiSettings()I

    move-result v0

    return v0
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;-><init>()V

    return-void
.end method

.method private static getSafeDefaultForXiaomiSettings()Ljava/lang/String;
    .locals 1

    .line 1
    const-string v0, ""

    return-object v0
.end method

.method private static getSafeDefaultIntForXiaomiSettings()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public getWho()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public inject(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    .line 1
    invoke-static {}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->isXiaomiDevice()Z

    move-result p1

    const-string p2, "IXiaomiSettingsProxy"

    if-eqz p1, :cond_0

    .line 2
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "IXiaomiSettings proxy initialized for MIUI Settings UID mismatch prevention on "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3
    invoke-static {}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->getDeviceModel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " (MIUI "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->getMiuiVersion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 4
    invoke-static {p2, p1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 7
    :cond_0
    const-string p1, "IXiaomiSettings proxy initialized for MIUI Settings UID mismatch prevention"

    invoke-static {p2, p1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public isBadEnv()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
