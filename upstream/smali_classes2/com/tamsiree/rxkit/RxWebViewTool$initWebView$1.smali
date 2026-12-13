.class public final Lcom/tamsiree/rxkit/RxWebViewTool$initWebView$1;
.super Landroid/webkit/WebChromeClient;
.source "RxWebViewTool.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxkit/RxWebViewTool;->initWebView(Landroid/app/Activity;Landroid/webkit/WebView;Lcom/tamsiree/rxkit/interfaces/OnWebViewLoad;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0018\u0010\u0008\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\nH\u0016\u00a8\u0006\u000b"
    }
    d2 = {
        "com/tamsiree/rxkit/RxWebViewTool$initWebView$1",
        "Landroid/webkit/WebChromeClient;",
        "onProgressChanged",
        "",
        "view",
        "Landroid/webkit/WebView;",
        "newProgress",
        "",
        "onReceivedTitle",
        "title",
        "",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic $onWebViewLoad:Lcom/tamsiree/rxkit/interfaces/OnWebViewLoad;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxkit/interfaces/OnWebViewLoad;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxWebViewTool$initWebView$1;->$onWebViewLoad:Lcom/tamsiree/rxkit/interfaces/OnWebViewLoad;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onProgressChanged(Landroid/webkit/WebView;I)V

    .line 84
    iget-object p1, p0, Lcom/tamsiree/rxkit/RxWebViewTool$initWebView$1;->$onWebViewLoad:Lcom/tamsiree/rxkit/interfaces/OnWebViewLoad;

    invoke-interface {p1, p2}, Lcom/tamsiree/rxkit/interfaces/OnWebViewLoad;->onProgressChanged(I)V

    return-void
.end method

.method public onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "title"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 78
    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 79
    iget-object p1, p0, Lcom/tamsiree/rxkit/RxWebViewTool$initWebView$1;->$onWebViewLoad:Lcom/tamsiree/rxkit/interfaces/OnWebViewLoad;

    invoke-interface {p1, p2}, Lcom/tamsiree/rxkit/interfaces/OnWebViewLoad;->onReceivedTitle(Ljava/lang/String;)V

    return-void
.end method
