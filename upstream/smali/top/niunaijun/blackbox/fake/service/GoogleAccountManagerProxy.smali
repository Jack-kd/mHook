.class public Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy;
.super Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy$GetUserDataByKey;,
        Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy$IsAccountPresent;,
        Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy$GetAuthenticatorTypes;,
        Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy$SetUserData;,
        Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy$SetPassword;,
        Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy$PeekAuthToken;,
        Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy$InvalidateAuthToken;,
        Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy$GetAuthToken;,
        Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy$HasFeatures;,
        Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy$RemoveAccount;,
        Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy$AddAccount;,
        Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy$GetUserData;,
        Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy$GetPassword;,
        Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy$GetAccountsByType;,
        Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy$GetAccounts;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "GoogleAccountManagerProxy"


# direct methods
.method static bridge synthetic -$$Nest$smcreateMockGoogleAccounts()[Landroid/accounts/Account;
    .locals 1

    invoke-static {}, Ltop/niunaijun/blackbox/fake/service/GoogleAccountManagerProxy;->createMockGoogleAccounts()[Landroid/accounts/Account;

    move-result-object v0

    return-object v0
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;-><init>()V

    return-void
.end method

.method private static createMockGoogleAccounts()[Landroid/accounts/Account;
    .locals 7

    .line 1
    const-string v0, "com.google"

    const-string v1, "GoogleAccountManagerProxy"

    const-string v2, "GoogleAccountManager: Created "

    const/4 v3, 0x0

    :try_start_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 4
    new-instance v5, Landroid/accounts/Account;

    const-string v6, "mock.user@gmail.com"

    invoke-direct {v5, v6, v0}, Landroid/accounts/Account;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 8
    new-instance v5, Landroid/accounts/Account;

    const-string/jumbo v6, "virtual.user@gmail.com"

    invoke-direct {v5, v6, v0}, Landroid/accounts/Account;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " mock Google accounts"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 12
    new-array v0, v3, [Landroid/accounts/Account;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/accounts/Account;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 15
    const-string v2, "GoogleAccountManager: Failed to create mock accounts"

    invoke-static {v1, v2, v0}, Ltop/niunaijun/blackbox/utils/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 16
    new-array v0, v3, [Landroid/accounts/Account;

    return-object v0
.end method

.method private static isGoogleApp()Z
    .locals 4

    const/4 v0, 0x0

    .line 1
    :try_start_0
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 3
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 4
    const-string v2, "com.google."

    .line 5
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "com.android."

    .line 6
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "gms"

    .line 7
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "google"

    .line 8
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    :cond_1
    return v0

    :catch_0
    move-exception v1

    .line 12
    const-string v2, "GoogleAccountManagerProxy"

    const-string v3, "Failed to check if current package is Google app"

    invoke-static {v2, v3, v1}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    return v0
.end method


# virtual methods
.method public getWho()Ljava/lang/Object;
    .locals 3

    .line 1
    :try_start_0
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3
    invoke-static {v0}, Landroid/accounts/AccountManager;->get(Landroid/content/Context;)Landroid/accounts/AccountManager;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 6
    const-string v1, "GoogleAccountManagerProxy"

    const-string v2, "Failed to get AccountManager instance"

    invoke-static {v1, v2, v0}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public inject(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public isBadEnv()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
