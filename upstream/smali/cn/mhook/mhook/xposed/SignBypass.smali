.class public Lcn/mhook/mhook/xposed/SignBypass;
.super Ljava/lang/Object;
.source "SignBypass.java"


# static fields
.field private static final GET_SIGNATURES:I = 0x40

.field private static final GET_SIGNING_CERTIFICATES:J = 0x8000000L

.field private static volatile fakeSig:Landroid/content/pm/Signature;

.field private static volatile inited:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetfakeSig()Landroid/content/pm/Signature;
    .locals 1

    sget-object v0, Lcn/mhook/mhook/xposed/SignBypass;->fakeSig:Landroid/content/pm/Signature;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smargString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcn/mhook/mhook/xposed/SignBypass;->argString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smensureFakeSig()Landroid/content/pm/Signature;
    .locals 1

    invoke-static {}, Lcn/mhook/mhook/xposed/SignBypass;->ensureFakeSig()Landroid/content/pm/Signature;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smhasFlag(Ljava/lang/Object;J)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcn/mhook/mhook/xposed/SignBypass;->hasFlag(Ljava/lang/Object;J)Z

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static argString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 286
    :cond_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static buildFakeSig()Landroid/content/pm/Signature;
    .locals 6

    .line 207
    const-string v0, ""

    const-string/jumbo v1, "\u7b7e\u540d\u5f3a\u5ea6\u68c0\u6d4b"

    const-string/jumbo v2, "\u63d0\u53d6\u539fAPK\u7b7e\u540d\u5931\u8d25\uff1a"

    :try_start_0
    const-string/jumbo v3, "signBypassSig"

    invoke-static {v3, v0}, Lcn/mhook/mhook/xposed/Config;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 208
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 209
    invoke-static {v3}, Lcn/mhook/mhook/xposed/SignBypass;->decodeSig(Ljava/lang/String;)[B

    move-result-object v4

    if-eqz v4, :cond_0

    .line 210
    array-length v5, v4

    if-lez v5, :cond_0

    .line 211
    new-instance v2, Landroid/content/pm/Signature;

    invoke-direct {v2, v4}, Landroid/content/pm/Signature;-><init>([B)V

    .line 212
    const-string/jumbo v3, "\u4f7f\u7528\u914d\u7f6e\u7684\u6b63\u7248\u7b7e\u540d"

    invoke-static {v4}, Lcn/mhook/mhook/xposed/SignBypass;->hex([B)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lcn/mhook/mhook/xposed/SignBypass;->log(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2

    .line 215
    :cond_0
    const-string/jumbo v4, "\u6b63\u7248\u7b7e\u540d\u683c\u5f0f\u65e0\u6cd5\u89e3\u6790"

    invoke-static {v1, v4, v3}, Lcn/mhook/mhook/xposed/SignBypass;->log(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 218
    :cond_1
    const-string/jumbo v3, "signBypassApk"

    invoke-static {v3, v0}, Lcn/mhook/mhook/xposed/Config;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 219
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 220
    sget-object v4, Lcn/mhook/mhook/xposed/utils/H;->context:Landroid/content/Context;

    if-eqz v4, :cond_2

    sget-object v4, Lcn/mhook/mhook/xposed/utils/H;->context:Landroid/content/Context;

    goto :goto_0

    :cond_2
    sget-object v4, Lcn/mhook/mhook/xposed/utils/H;->aContext:Landroid/content/Context;

    :goto_0
    if-eqz v4, :cond_3

    .line 221
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v5, :cond_3

    .line 223
    :try_start_1
    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    const/16 v5, 0x40

    invoke-virtual {v4, v3, v5}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 224
    iget-object v4, v3, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    if-eqz v4, :cond_3

    iget-object v4, v3, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length v4, v4

    if-lez v4, :cond_3

    .line 225
    iget-object v3, v3, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    .line 226
    const-string/jumbo v4, "\u5df2\u4ece\u539fAPK\u63d0\u53d6\u7b7e\u540d"

    invoke-virtual {v3}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v5

    invoke-static {v5}, Lcn/mhook/mhook/xposed/SignBypass;->hex([B)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v4, v5}, Lcn/mhook/mhook/xposed/SignBypass;->log(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v3

    :catchall_0
    move-exception v3

    .line 230
    :try_start_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcn/mhook/mhook/xposed/SignBypass;->log(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 234
    :cond_3
    const-string/jumbo v2, "\u672a\u914d\u7f6e\u6b63\u7248\u7b7e\u540d(signBypassSig/signBypassApk)\uff0c\u7b7e\u540d\u5f3a\u5ea6\u68c0\u6d4b\u65e0\u6548"

    invoke-static {v1, v2, v0}, Lcn/mhook/mhook/xposed/SignBypass;->log(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    .line 236
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u6784\u5efa\u7b7e\u540d\u5f02\u5e38\uff1a"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcn/mhook/mhook/xposed/SignBypass;->log(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private static decodeSig(Ljava/lang/String;)[B
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 244
    :try_start_0
    const-string v2, "(?i)[0-9a-f]{2,}"

    invoke-virtual {p0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 245
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    .line 246
    div-int/lit8 v3, v2, 0x2

    new-array v1, v3, [B

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_0

    .line 248
    div-int/lit8 v4, v3, 0x2

    add-int/lit8 v5, v3, 0x2

    invoke-virtual {p0, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v6, 0x10

    invoke-static {v3, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v1, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v3, v5

    goto :goto_0

    :cond_0
    return-object v1

    .line 255
    :catchall_0
    :cond_1
    :try_start_1
    invoke-static {p0, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    :catchall_1
    return-object v1
.end method

.method private static ensureFakeSig()Landroid/content/pm/Signature;
    .locals 2

    .line 196
    sget-object v0, Lcn/mhook/mhook/xposed/SignBypass;->fakeSig:Landroid/content/pm/Signature;

    if-eqz v0, :cond_0

    sget-object v0, Lcn/mhook/mhook/xposed/SignBypass;->fakeSig:Landroid/content/pm/Signature;

    return-object v0

    .line 197
    :cond_0
    const-class v0, Lcn/mhook/mhook/xposed/SignBypass;

    monitor-enter v0

    .line 198
    :try_start_0
    sget-object v1, Lcn/mhook/mhook/xposed/SignBypass;->fakeSig:Landroid/content/pm/Signature;

    if-eqz v1, :cond_1

    sget-object v1, Lcn/mhook/mhook/xposed/SignBypass;->fakeSig:Landroid/content/pm/Signature;

    monitor-exit v0

    return-object v1

    .line 199
    :cond_1
    invoke-static {}, Lcn/mhook/mhook/xposed/SignBypass;->buildFakeSig()Landroid/content/pm/Signature;

    move-result-object v1

    sput-object v1, Lcn/mhook/mhook/xposed/SignBypass;->fakeSig:Landroid/content/pm/Signature;

    .line 200
    sget-object v1, Lcn/mhook/mhook/xposed/SignBypass;->fakeSig:Landroid/content/pm/Signature;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 201
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static hasFlag(Ljava/lang/Object;J)Z
    .locals 10

    const/4 v0, 0x0

    .line 265
    :try_start_0
    instance-of v1, p0, Ljava/lang/Integer;

    const-wide/16 v2, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    .line 266
    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->longValue()J

    move-result-wide v5

    and-long p0, v5, p1

    cmp-long p0, p0, v2

    if-eqz p0, :cond_0

    return v4

    :cond_0
    return v0

    .line 268
    :cond_1
    instance-of v1, p0, Ljava/lang/Long;

    if-eqz v1, :cond_3

    .line 269
    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    and-long p0, v5, p1

    cmp-long p0, p0, v2

    if-eqz p0, :cond_2

    return v4

    :cond_2
    return v0

    .line 272
    :cond_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v5, v1

    move v6, v0

    :goto_0
    if-ge v6, v5, :cond_8

    aget-object v7, v1, v6

    .line 273
    const-string/jumbo v8, "value"

    invoke-virtual {v7}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 274
    invoke-virtual {v7, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 275
    invoke-virtual {v7, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 276
    instance-of v8, v7, Ljava/lang/Long;

    if-eqz v8, :cond_5

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    and-long p0, v5, p1

    cmp-long p0, p0, v2

    if-eqz p0, :cond_4

    return v4

    :cond_4
    return v0

    .line 277
    :cond_5
    instance-of v8, v7, Ljava/lang/Integer;

    if-eqz v8, :cond_7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->longValue()J

    move-result-wide v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-long p0, v5, p1

    cmp-long p0, p0, v2

    if-eqz p0, :cond_6

    return v4

    :cond_6
    return v0

    :cond_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :catchall_0
    :cond_8
    return v0
.end method

.method private static hex([B)Ljava/lang/String;
    .locals 6

    if-nez p0, :cond_0

    .line 290
    const-string p0, ""

    return-object p0

    .line 291
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 292
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-byte v4, p0, v3

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "%02X"

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 293
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    const/16 v1, 0x40

    if-le p0, v1, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2, v1}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string/jumbo v0, "\u2026"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static hookGetPackageArchiveInfo()V
    .locals 3

    .line 107
    new-instance v0, Lcn/mhook/mhook/xposed/SignBypass$2;

    invoke-direct {v0}, Lcn/mhook/mhook/xposed/SignBypass$2;-><init>()V

    .line 130
    :try_start_0
    const-string v1, "android.app.ApplicationPackageManager"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 131
    const-string v2, "getPackageArchiveInfo"

    invoke-static {v1, v2, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static hookGetPackageInfo(I)V
    .locals 3

    .line 76
    const-string v0, "getPackageInfo"

    sget-object v1, Lcn/mhook/mhook/xposed/utils/H;->pkg:Ljava/lang/String;

    .line 77
    new-instance v2, Lcn/mhook/mhook/xposed/SignBypass$1;

    invoke-direct {v2, p0, v1}, Lcn/mhook/mhook/xposed/SignBypass$1;-><init>(ILjava/lang/String;)V

    .line 95
    :try_start_0
    const-string p0, "android.app.ApplicationPackageManager"

    const/4 v1, 0x0

    invoke-static {p0, v1}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 96
    invoke-static {p0, v0, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 101
    :catchall_0
    :try_start_1
    const-class p0, Landroid/content/pm/PackageManager;

    invoke-static {p0, v0, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method

.method private static hookInstaller()V
    .locals 3

    .line 156
    new-instance v0, Lcn/mhook/mhook/xposed/SignBypass$4;

    invoke-direct {v0}, Lcn/mhook/mhook/xposed/SignBypass$4;-><init>()V

    .line 167
    :try_start_0
    const-string v1, "android.app.ApplicationPackageManager"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 168
    const-string v2, "getInstallerPackageName"

    invoke-static {v1, v2, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static hookSignatureConsistency()V
    .locals 3

    .line 175
    new-instance v0, Lcn/mhook/mhook/xposed/SignBypass$5;

    invoke-direct {v0}, Lcn/mhook/mhook/xposed/SignBypass$5;-><init>()V

    .line 188
    :try_start_0
    const-class v1, Landroid/content/pm/Signature;

    const-string v2, "equals"

    invoke-static {v1, v2, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static hookSigningInfo()V
    .locals 3

    .line 137
    new-instance v0, Lcn/mhook/mhook/xposed/SignBypass$3;

    invoke-direct {v0}, Lcn/mhook/mhook/xposed/SignBypass$3;-><init>()V

    .line 149
    :try_start_0
    const-class v1, Landroid/content/pm/SigningInfo;

    const-string v2, "getApkContentsSigners"

    invoke-static {v1, v2, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 150
    const-class v1, Landroid/content/pm/SigningInfo;

    const-string v2, "getSigningCertificateHistory"

    invoke-static {v1, v2, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static init()V
    .locals 6

    .line 44
    const-string v0, ""

    const-string/jumbo v1, "\u7b7e\u540d\u5f3a\u5ea6\u68c0\u6d4b"

    const-string/jumbo v2, "\u5df2\u542f\u7528\uff0c\u7ea7\u522b Lv."

    sget-boolean v3, Lcn/mhook/mhook/xposed/SignBypass;->inited:Z

    if-eqz v3, :cond_0

    return-void

    :cond_0
    const/4 v3, 0x1

    .line 45
    sput-boolean v3, Lcn/mhook/mhook/xposed/SignBypass;->inited:Z

    .line 47
    :try_start_0
    const-string/jumbo v4, "signBypassLevel"

    const/4 v5, 0x3

    invoke-static {v4, v5}, Lcn/mhook/mhook/xposed/Config;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-ge v4, v3, :cond_1

    goto :goto_0

    :cond_1
    move v3, v4

    :goto_0
    const/4 v4, 0x4

    if-le v3, v4, :cond_2

    move v3, v4

    .line 50
    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcn/mhook/mhook/xposed/SignBypass;->log(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 51
    invoke-static {v3}, Lcn/mhook/mhook/xposed/SignBypass;->installHooks(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v2

    .line 53
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u521d\u59cb\u5316\u5931\u8d25\uff1a"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcn/mhook/mhook/xposed/SignBypass;->log(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method private static installHooks(I)V
    .locals 1

    .line 59
    invoke-static {p0}, Lcn/mhook/mhook/xposed/SignBypass;->hookGetPackageInfo(I)V

    const/4 v0, 0x2

    if-lt p0, v0, :cond_0

    .line 62
    invoke-static {}, Lcn/mhook/mhook/xposed/SignBypass;->hookGetPackageArchiveInfo()V

    :cond_0
    const/4 v0, 0x3

    if-lt p0, v0, :cond_1

    .line 66
    invoke-static {}, Lcn/mhook/mhook/xposed/SignBypass;->hookSigningInfo()V

    .line 67
    invoke-static {}, Lcn/mhook/mhook/xposed/SignBypass;->hookInstaller()V

    :cond_1
    const/4 v0, 0x4

    if-lt p0, v0, :cond_2

    .line 71
    invoke-static {}, Lcn/mhook/mhook/xposed/SignBypass;->hookSignatureConsistency()V

    :cond_2
    return-void
.end method

.method private static log(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 298
    :try_start_0
    invoke-static {p0, p1, p2}, Lcn/mhook/mhook/xposed/utils/H;->msg(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/mhook/xposed/utils/H;->p(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
