.class public Ltop/niunaijun/blackbox/fake/service/WebViewFactoryProxy;
.super Ltop/niunaijun/blackbox/fake/hook/ClassInvocationStub;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/fake/service/WebViewFactoryProxy$GetWebViewProviderClassLoaderWithPackage;,
        Ltop/niunaijun/blackbox/fake/service/WebViewFactoryProxy$GetWebViewProviderClassWithPackage;,
        Ltop/niunaijun/blackbox/fake/service/WebViewFactoryProxy$GetWebViewProviderPackageInfo;,
        Ltop/niunaijun/blackbox/fake/service/WebViewFactoryProxy$GetWebViewProviderClassLoader;,
        Ltop/niunaijun/blackbox/fake/service/WebViewFactoryProxy$GetWebViewPackage;,
        Ltop/niunaijun/blackbox/fake/service/WebViewFactoryProxy$IsWebViewSupported;,
        Ltop/niunaijun/blackbox/fake/service/WebViewFactoryProxy$GetWebViewProviderInfo;,
        Ltop/niunaijun/blackbox/fake/service/WebViewFactoryProxy$GetWebViewProviderPackage;,
        Ltop/niunaijun/blackbox/fake/service/WebViewFactoryProxy$GetWebViewProviderClass;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "WebViewFactoryProxy"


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

    return-void
.end method

.method public isBadEnv()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
