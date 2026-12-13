.class public final Lcom/tamsiree/rxui/activity/ActivityWebView;
.super Lcom/tamsiree/rxui/activity/ActivityBase;
.source "ActivityWebView.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/activity/ActivityWebView$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0018\u0000 \u00152\u00020\u0001:\u0001\u0015B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0007\u001a\u00020\u0008H\u0015J\u0008\u0010\t\u001a\u00020\u0008H\u0014J\u0008\u0010\n\u001a\u00020\u0008H\u0016J\u0010\u0010\u000b\u001a\u00020\u00082\u0006\u0010\u000c\u001a\u00020\rH\u0016J\u0012\u0010\u000e\u001a\u00020\u00082\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0014J\u0010\u0010\u0011\u001a\u00020\u00082\u0006\u0010\u0012\u001a\u00020\u0010H\u0014J\u000e\u0010\u0013\u001a\u00020\u00082\u0006\u0010\u0014\u001a\u00020\u0006R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/tamsiree/rxui/activity/ActivityWebView;",
        "Lcom/tamsiree/rxui/activity/ActivityBase;",
        "()V",
        "mBackPressed",
        "",
        "webPath",
        "",
        "initData",
        "",
        "initView",
        "onBackPressed",
        "onConfigurationChanged",
        "newConfig",
        "Landroid/content/res/Configuration;",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onSaveInstanceState",
        "paramBundle",
        "setWebPath",
        "url",
        "Companion",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final Companion:Lcom/tamsiree/rxui/activity/ActivityWebView$Companion;

.field private static final TIME_INTERVAL:I = 0x7d0


# instance fields
.field private _$_findViewCache:Ljava/util/HashMap;

.field private mBackPressed:J

.field private webPath:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/tamsiree/rxui/activity/ActivityWebView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/tamsiree/rxui/activity/ActivityWebView$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/tamsiree/rxui/activity/ActivityWebView;->Companion:Lcom/tamsiree/rxui/activity/ActivityWebView$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Lcom/tamsiree/rxui/activity/ActivityBase;-><init>()V

    .line 23
    const-string v0, ""

    iput-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityWebView;->webPath:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .locals 1

    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findViewCache:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_0
    return-void
.end method

.method public _$_findCachedViewById(I)Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findViewCache:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findViewCache:Ljava/util/HashMap;

    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method protected initData()V
    .locals 3

    .line 49
    sget v0, Lcom/tamsiree/rxui/R$id;->pb_web_base:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findCachedViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    const-string v1, "pb_web_base"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 54
    const-string v0, "http://www.baidu.com/s?wd="

    iput-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityWebView;->webPath:Ljava/lang/String;

    .line 55
    const-string v1, ""

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 56
    const-string v0, "http://www.baidu.com"

    iput-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityWebView;->webPath:Ljava/lang/String;

    .line 58
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/activity/ActivityWebView;->getMContext()Lcom/tamsiree/rxui/activity/ActivityBase;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    sget v1, Lcom/tamsiree/rxui/R$id;->web_base:I

    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findCachedViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/webkit/WebView;

    const-string v2, "web_base"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/tamsiree/rxui/activity/ActivityWebView$initData$1;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/activity/ActivityWebView$initData$1;-><init>(Lcom/tamsiree/rxui/activity/ActivityWebView;)V

    check-cast v2, Lcom/tamsiree/rxkit/interfaces/OnWebViewLoad;

    invoke-static {v0, v1, v2}, Lcom/tamsiree/rxkit/RxWebViewTool;->initWebView(Landroid/app/Activity;Landroid/webkit/WebView;Lcom/tamsiree/rxkit/interfaces/OnWebViewLoad;)V

    .line 76
    sget v0, Lcom/tamsiree/rxui/R$id;->web_base:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findCachedViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/tamsiree/rxui/activity/ActivityWebView;->webPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 77
    const-string v0, "\u5e2e\u52a9\u7c7b\u5b8c\u6574\u8fde\u63a5"

    iget-object v1, p0, Lcom/tamsiree/rxui/activity/ActivityWebView;->webPath:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected initView()V
    .locals 2

    .line 36
    sget v0, Lcom/tamsiree/rxui/R$id;->web_rx_title:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findCachedViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/RxTitle;

    new-instance v1, Lcom/tamsiree/rxui/activity/ActivityWebView$initView$1;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/activity/ActivityWebView$initView$1;-><init>(Lcom/tamsiree/rxui/activity/ActivityWebView;)V

    check-cast v1, Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/RxTitle;->setLeftOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 4

    .line 106
    sget v0, Lcom/tamsiree/rxui/R$id;->web_base:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findCachedViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 107
    sget v0, Lcom/tamsiree/rxui/R$id;->web_base:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findCachedViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    return-void

    .line 109
    :cond_0
    iget-wide v0, p0, Lcom/tamsiree/rxui/activity/ActivityWebView;->mBackPressed:J

    const/16 v2, 0x7d0

    int-to-long v2, v2

    add-long/2addr v0, v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    .line 110
    invoke-super {p0}, Lcom/tamsiree/rxui/activity/ActivityBase;->onBackPressed()V

    return-void

    .line 114
    :cond_1
    const-string v0, "\u518d\u6b21\u70b9\u51fb\u8fd4\u56de\u952e\u9000\u51fa"

    invoke-static {v0}, Lcom/tamsiree/rxkit/view/RxToast;->normal(Ljava/lang/String;)V

    .line 116
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tamsiree/rxui/activity/ActivityWebView;->mBackPressed:J

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    const-string v0, "mContext.resources"

    const-string v1, "newConfig"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 94
    :try_start_0
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/activity/ActivityBase;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 95
    invoke-virtual {p0}, Lcom/tamsiree/rxui/activity/ActivityWebView;->getMContext()Lcom/tamsiree/rxui/activity/ActivityBase;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/activity/ActivityBase;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x2

    const-string v2, "Himi"

    if-ne p1, v1, :cond_0

    .line 96
    :try_start_1
    const-string p1, "onConfigurationChanged_ORIENTATION_LANDSCAPE"

    invoke-static {v2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 97
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/activity/ActivityWebView;->getMContext()Lcom/tamsiree/rxui/activity/ActivityBase;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/activity/ActivityBase;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 98
    const-string p1, "onConfigurationChanged_ORIENTATION_PORTRAIT"

    invoke-static {v2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception p1

    .line 101
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 27
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/activity/ActivityBase;->onCreate(Landroid/os/Bundle;)V

    .line 28
    move-object p1, p0

    check-cast p1, Landroid/app/Activity;

    invoke-static {p1}, Lcom/tamsiree/rxkit/RxBarTool;->setTransparentStatusBar(Landroid/app/Activity;)V

    .line 29
    sget p1, Lcom/tamsiree/rxui/R$layout;->activity_webview:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/activity/ActivityWebView;->setContentView(I)V

    .line 30
    invoke-virtual {p0}, Lcom/tamsiree/rxui/activity/ActivityWebView;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "paramBundle"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 88
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/activity/ActivityBase;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 89
    sget v0, Lcom/tamsiree/rxui/R$id;->web_base:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findCachedViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    const-string v1, "web_base"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "url"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setWebPath(Ljava/lang/String;)V
    .locals 1

    const-string v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 82
    iput-object p1, p0, Lcom/tamsiree/rxui/activity/ActivityWebView;->webPath:Ljava/lang/String;

    .line 83
    sget p1, Lcom/tamsiree/rxui/R$id;->web_base:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findCachedViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/webkit/WebView;

    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityWebView;->webPath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 84
    const-string p1, "\u8bbe\u7f6e\u65b0\u7684URL\uff1a"

    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityWebView;->webPath:Ljava/lang/String;

    invoke-static {p1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
