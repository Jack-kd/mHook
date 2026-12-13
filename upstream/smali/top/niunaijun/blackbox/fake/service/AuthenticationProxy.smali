.class public Ltop/niunaijun/blackbox/fake/service/AuthenticationProxy;
.super Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/fake/service/AuthenticationProxy$IsLoggedIn;,
        Ltop/niunaijun/blackbox/fake/service/AuthenticationProxy$Logout;,
        Ltop/niunaijun/blackbox/fake/service/AuthenticationProxy$Login;,
        Ltop/niunaijun/blackbox/fake/service/AuthenticationProxy$ValidateToken;,
        Ltop/niunaijun/blackbox/fake/service/AuthenticationProxy$RefreshToken;,
        Ltop/niunaijun/blackbox/fake/service/AuthenticationProxy$GetAccessToken;,
        Ltop/niunaijun/blackbox/fake/service/AuthenticationProxy$GetCurrentUser;,
        Ltop/niunaijun/blackbox/fake/service/AuthenticationProxy$IsSignedIn;,
        Ltop/niunaijun/blackbox/fake/service/AuthenticationProxy$SignOut;,
        Ltop/niunaijun/blackbox/fake/service/AuthenticationProxy$SignIn;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "AuthenticationProxy"


# direct methods
.method static bridge synthetic -$$Nest$smcreateMockLoginResult()Ljava/lang/Object;
    .locals 1

    invoke-static {}, Ltop/niunaijun/blackbox/fake/service/AuthenticationProxy;->createMockLoginResult()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smcreateMockSignInResult()Ljava/lang/Object;
    .locals 1

    invoke-static {}, Ltop/niunaijun/blackbox/fake/service/AuthenticationProxy;->createMockSignInResult()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smcreateMockUser()Ljava/lang/Object;
    .locals 1

    invoke-static {}, Ltop/niunaijun/blackbox/fake/service/AuthenticationProxy;->createMockUser()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;-><init>()V

    return-void
.end method

.method private static createMockLoginResult()Ljava/lang/Object;
    .locals 3

    .line 1
    :try_start_0
    const-string v0, "android.os.Bundle"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 4
    const-string v1, "AuthenticationProxy"

    const-string v2, "Failed to create mock login result"

    invoke-static {v1, v2, v0}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method private static createMockSignInResult()Ljava/lang/Object;
    .locals 3

    .line 1
    :try_start_0
    const-string v0, "android.os.Bundle"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 4
    const-string v1, "AuthenticationProxy"

    const-string v2, "Failed to create mock sign in result"

    invoke-static {v1, v2, v0}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method private static createMockUser()Ljava/lang/Object;
    .locals 3

    .line 1
    :try_start_0
    const-string v0, "android.os.Bundle"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 4
    const-string v1, "AuthenticationProxy"

    const-string v2, "Failed to create mock user"

    invoke-static {v1, v2, v0}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public getWho()Ljava/lang/Object;
    .locals 1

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
