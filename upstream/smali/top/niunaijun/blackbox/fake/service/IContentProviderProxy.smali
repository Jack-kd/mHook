.class public Ltop/niunaijun/blackbox/fake/service/IContentProviderProxy;
.super Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/fake/service/IContentProviderProxy$GetStringForUser;,
        Ltop/niunaijun/blackbox/fake/service/IContentProviderProxy$GetString;,
        Ltop/niunaijun/blackbox/fake/service/IContentProviderProxy$Call;,
        Ltop/niunaijun/blackbox/fake/service/IContentProviderProxy$Delete;,
        Ltop/niunaijun/blackbox/fake/service/IContentProviderProxy$Update;,
        Ltop/niunaijun/blackbox/fake/service/IContentProviderProxy$Insert;,
        Ltop/niunaijun/blackbox/fake/service/IContentProviderProxy$Query;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "IContentProviderProxy"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;-><init>()V

    return-void
.end method


# virtual methods
.method public getWho()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public inject(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    const-string p1, "IContentProviderProxy"

    const-string p2, "IContentProvider proxy initialized for UID mismatch prevention"

    invoke-static {p1, p2}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public isBadEnv()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
