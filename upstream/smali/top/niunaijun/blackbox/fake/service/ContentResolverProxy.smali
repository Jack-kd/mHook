.class public Ltop/niunaijun/blackbox/fake/service/ContentResolverProxy;
.super Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/fake/service/ContentResolverProxy$Delete;,
        Ltop/niunaijun/blackbox/fake/service/ContentResolverProxy$Update;,
        Ltop/niunaijun/blackbox/fake/service/ContentResolverProxy$Insert;,
        Ltop/niunaijun/blackbox/fake/service/ContentResolverProxy$QueryWithProjection;,
        Ltop/niunaijun/blackbox/fake/service/ContentResolverProxy$Query;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "ContentResolverProxy"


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

    .line 1
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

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
