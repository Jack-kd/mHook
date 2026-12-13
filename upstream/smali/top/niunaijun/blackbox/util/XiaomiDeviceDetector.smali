.class public Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;
.super Ljava/lang/Object;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# static fields
.field private static final MIUI_VERSION_PATTERNS:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "XiaomiDeviceDetector"

.field private static final XIAOMI_MANUFACTURERS:[Ljava/lang/String;

.field private static final XIAOMI_MODELS:[Ljava/lang/String;

.field private static sAndroidVersion:I

.field private static sDeviceModel:Ljava/lang/String;

.field private static sIsXiaomiDevice:Z

.field private static sMiuiVersion:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v0, 0x5

    .line 1
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "Xiaomi"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "Redmi"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "POCO"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "Black Shark"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "Mi"

    const/4 v7, 0x4

    aput-object v2, v1, v7

    sput-object v1, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->XIAOMI_MANUFACTURERS:[Ljava/lang/String;

    .line 6
    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "MIUI"

    aput-object v2, v1, v3

    const-string v2, "HyperOS"

    aput-object v2, v1, v4

    const-string v2, "MIUI Global"

    aput-object v2, v1, v5

    const-string v2, "MIUI China"

    aput-object v2, v1, v6

    sput-object v1, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->MIUI_VERSION_PATTERNS:[Ljava/lang/String;

    .line 11
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Mi "

    aput-object v1, v0, v3

    const-string v1, "Redmi "

    aput-object v1, v0, v4

    const-string v1, "POCO "

    aput-object v1, v0, v5

    const-string v1, "Black Shark "

    aput-object v1, v0, v6

    const-string v1, "Xiaomi "

    aput-object v1, v0, v7

    sput-object v0, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->XIAOMI_MODELS:[Ljava/lang/String;

    .line 15
    sput-boolean v3, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sIsXiaomiDevice:Z

    const/4 v0, 0x0

    .line 16
    sput-object v0, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sMiuiVersion:Ljava/lang/String;

    .line 17
    sput-object v0, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sDeviceModel:Ljava/lang/String;

    .line 18
    sput v3, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sAndroidVersion:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static checkXiaomiSystemProperties()Z
    .locals 3

    .line 1
    :try_start_0
    const-string v0, "ro.miui.ui.version.name"

    invoke-static {v0}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->getSystemProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 6
    :cond_0
    const-string v0, "ro.miui.version.code"

    invoke-static {v0}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->getSystemProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 7
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 11
    :cond_1
    const-string v0, "ro.miui.build.version"

    invoke-static {v0}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->getSystemProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 12
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v0, :cond_2

    return v1

    :catch_0
    move-exception v0

    .line 17
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error checking Xiaomi system properties: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 18
    const-string v2, "XiaomiDeviceDetector"

    invoke-static {v0, v1, v2}, Ltop/niunaijun/blackbox/c;->a(Ljava/lang/Exception;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method private static containsMiuiVersion(Ljava/lang/String;)Z
    .locals 5

    .line 1
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 5
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 6
    sget-object v0, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->MIUI_VERSION_PATTERNS:[Ljava/lang/String;

    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 7
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method private static extractMiuiVersion(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 1
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 6
    :cond_0
    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 7
    :goto_0
    array-length v3, v1

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_3

    .line 8
    aget-object v3, v1, v2

    const-string v4, "MIUI"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    aget-object v3, v1, v2

    const-string v4, "HyperOS"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 9
    :cond_2
    :goto_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v3, v1, v2

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    add-int/lit8 v2, v2, 0x1

    aget-object v0, v1, v2

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_3
    return-object p0
.end method

.method private static extractVersionNumber(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 6
    :cond_0
    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 7
    array-length v0, p0

    const/4 v2, 0x1

    if-le v0, v2, :cond_1

    .line 8
    aget-object p0, p0, v2

    .line 9
    const-string v0, "\\."

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 10
    array-length v0, p0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    .line 11
    aget-object p0, p0, v0

    return-object p0

    :cond_1
    return-object v1
.end method

.method public static getAndroidVersion()I
    .locals 1

    .line 1
    sget v0, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sAndroidVersion:I

    if-lez v0, :cond_0

    return v0

    .line 5
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    sput v0, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sAndroidVersion:I

    return v0
.end method

.method public static getDeviceInfo()Ljava/lang/String;
    .locals 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Device: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2
    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\nAndroid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3
    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " (API "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")\nXiaomi Device: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4
    invoke-static {}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->isXiaomiDevice()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6
    invoke-static {}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->isXiaomiDevice()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 7
    const-string v1, "MIUI Version: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->getMiuiVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\nMIUI 12+: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8
    invoke-static {}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->isMiui12OrHigher()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\nMIUI 13+: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    invoke-static {}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->isMiui13OrHigher()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\nHyperOS: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 10
    invoke-static {}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->isHyperOS()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getDeviceModel()Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sDeviceModel:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    .line 5
    :cond_0
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    sput-object v0, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sDeviceModel:Ljava/lang/String;

    return-object v0
.end method

.method public static getMiuiVersion()Ljava/lang/String;
    .locals 5

    .line 1
    const-string v0, "XiaomiDeviceDetector"

    const-string v1, "Detected MIUI version from build: "

    const-string v2, "Detected MIUI version code: "

    const-string v3, "Detected MIUI version: "

    sget-object v4, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sMiuiVersion:Ljava/lang/String;

    if-eqz v4, :cond_0

    return-object v4

    .line 5
    :cond_0
    invoke-static {}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->isXiaomiDevice()Z

    move-result v4

    if-nez v4, :cond_1

    const/4 v0, 0x0

    return-object v0

    .line 11
    :cond_1
    :try_start_0
    const-string v4, "ro.miui.ui.version.name"

    invoke-static {v4}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->getSystemProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sput-object v4, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sMiuiVersion:Ljava/lang/String;

    .line 12
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 13
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sMiuiVersion:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    sget-object v0, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sMiuiVersion:Ljava/lang/String;

    return-object v0

    .line 18
    :cond_2
    const-string v3, "ro.miui.version.code"

    invoke-static {v3}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->getSystemProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sMiuiVersion:Ljava/lang/String;

    .line 19
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 20
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sMiuiVersion:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 21
    sget-object v0, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sMiuiVersion:Ljava/lang/String;

    return-object v0

    .line 25
    :cond_3
    sget-object v2, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    .line 26
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    invoke-static {v2}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->containsMiuiVersion(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 27
    invoke-static {v2}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->extractMiuiVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sMiuiVersion:Ljava/lang/String;

    .line 28
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sMiuiVersion:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    sget-object v0, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sMiuiVersion:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    .line 33
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error getting MIUI version: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 34
    invoke-static {v1, v2, v0}, Ltop/niunaijun/blackbox/c;->a(Ljava/lang/Exception;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 173
    :cond_4
    const-string v0, "Unknown"

    sput-object v0, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sMiuiVersion:Ljava/lang/String;

    return-object v0
.end method

.method private static getSystemProperty(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    .line 1
    :try_start_0
    const-string v1, "android.os.SystemProperties"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 2
    const-string v2, "get"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 3
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v1

    .line 4
    const-string v2, "Error getting system property "

    const-string v3, ": "

    invoke-static {v2, p0, v3}, Ltop/niunaijun/blackbox/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 5
    const-string v2, "XiaomiDeviceDetector"

    invoke-static {v1, p0, v2}, Ltop/niunaijun/blackbox/c;->a(Ljava/lang/Exception;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    return-object v0
.end method

.method public static isHyperOS()Z
    .locals 3

    .line 1
    invoke-static {}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->isXiaomiDevice()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 5
    :cond_0
    invoke-static {}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->getMiuiVersion()Ljava/lang/String;

    move-result-object v0

    .line 6
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "Unknown"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 10
    :cond_1
    const-string v2, "HyperOS"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "OS1."

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    return v1

    :cond_3
    :goto_0
    const/4 v0, 0x1

    return v0

    :cond_4
    :goto_1
    return v1
.end method

.method public static isMiui12OrHigher()Z
    .locals 4

    .line 1
    invoke-static {}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->isXiaomiDevice()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 5
    :cond_0
    invoke-static {}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->getMiuiVersion()Ljava/lang/String;

    move-result-object v0

    .line 6
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "Unknown"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 12
    :cond_1
    :try_start_0
    invoke-static {v0}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->extractVersionNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 13
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 14
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v2, 0xc

    if-lt v0, v2, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    return v1

    :catch_0
    move-exception v0

    .line 18
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error checking MIUI version: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 19
    const-string v3, "XiaomiDeviceDetector"

    invoke-static {v0, v2, v3}, Ltop/niunaijun/blackbox/c;->a(Ljava/lang/Exception;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return v1
.end method

.method public static isMiui13OrHigher()Z
    .locals 4

    .line 1
    invoke-static {}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->isXiaomiDevice()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 5
    :cond_0
    invoke-static {}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->getMiuiVersion()Ljava/lang/String;

    move-result-object v0

    .line 6
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "Unknown"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 12
    :cond_1
    :try_start_0
    invoke-static {v0}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->extractVersionNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 13
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 14
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v2, 0xd

    if-lt v0, v2, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    return v1

    :catch_0
    move-exception v0

    .line 18
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error checking MIUI version: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 19
    const-string v3, "XiaomiDeviceDetector"

    invoke-static {v0, v2, v3}, Ltop/niunaijun/blackbox/c;->a(Ljava/lang/Exception;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return v1
.end method

.method public static isXiaomiDevice()Z
    .locals 10

    .line 1
    const-string v0, "XiaomiDeviceDetector"

    const-string v1, "Detected Xiaomi device by fingerprint: "

    const-string v2, "Detected Xiaomi device by device: "

    const-string v3, "Detected Xiaomi device by product: "

    const-string v4, "Detected Xiaomi device by model: "

    const-string v5, "Detected Xiaomi device by brand: "

    const-string v6, "Detected Xiaomi device by manufacturer: "

    sget-boolean v7, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sIsXiaomiDevice:Z

    const/4 v8, 0x1

    if-eqz v7, :cond_0

    return v8

    .line 7
    :cond_0
    :try_start_0
    sget-object v7, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 8
    invoke-static {v7}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->isXiaomiManufacturer(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 9
    sput-boolean v8, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sIsXiaomiDevice:Z

    .line 10
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v8

    .line 15
    :cond_1
    sget-object v6, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 16
    invoke-static {v6}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->isXiaomiManufacturer(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 17
    sput-boolean v8, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sIsXiaomiDevice:Z

    .line 18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v8

    .line 23
    :cond_2
    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 24
    invoke-static {v5}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->isXiaomiModel(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 25
    sput-boolean v8, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sIsXiaomiDevice:Z

    .line 26
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v8

    .line 31
    :cond_3
    sget-object v4, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    .line 32
    invoke-static {v4}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->isXiaomiModel(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 33
    sput-boolean v8, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sIsXiaomiDevice:Z

    .line 34
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v8

    .line 39
    :cond_4
    sget-object v3, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    .line 40
    invoke-static {v3}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->isXiaomiModel(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 41
    sput-boolean v8, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sIsXiaomiDevice:Z

    .line 42
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v8

    .line 47
    :cond_5
    sget-object v2, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    .line 48
    invoke-static {v2}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->isXiaomiFingerprint(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 49
    sput-boolean v8, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sIsXiaomiDevice:Z

    .line 50
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v8

    .line 55
    :cond_6
    invoke-static {}, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->checkXiaomiSystemProperties()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 56
    sput-boolean v8, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sIsXiaomiDevice:Z

    .line 57
    const-string v1, "Detected Xiaomi device by system properties"

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v8

    :catch_0
    move-exception v1

    .line 62
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error detecting Xiaomi device: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 63
    invoke-static {v1, v2, v0}, Ltop/niunaijun/blackbox/c;->a(Ljava/lang/Exception;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    :cond_7
    const/4 v0, 0x0

    .line 161
    sput-boolean v0, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->sIsXiaomiDevice:Z

    return v0
.end method

.method private static isXiaomiFingerprint(Ljava/lang/String;)Z
    .locals 2

    .line 1
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 5
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 6
    const-string/jumbo v0, "xiaomi"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 7
    const-string v0, "redmi"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 8
    const-string v0, "poco"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 9
    const-string v0, "blackshark"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 10
    const-string v0, "mi "

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static isXiaomiManufacturer(Ljava/lang/String;)Z
    .locals 5

    .line 1
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 5
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 6
    sget-object v0, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->XIAOMI_MANUFACTURERS:[Ljava/lang/String;

    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 7
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method private static isXiaomiModel(Ljava/lang/String;)Z
    .locals 5

    .line 1
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 5
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 6
    sget-object v0, Ltop/niunaijun/blackbox/util/XiaomiDeviceDetector;->XIAOMI_MODELS:[Ljava/lang/String;

    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 7
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method
