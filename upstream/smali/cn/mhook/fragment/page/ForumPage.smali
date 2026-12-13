.class public Lcn/mhook/fragment/page/ForumPage;
.super Ljava/lang/Object;
.source "ForumPage.java"

# interfaces
.implements Lcn/mhook/fragment/page/InlinePage;


# static fields
.field private static final HOME:Ljava/lang/String; = "https://bbs.mhook.pro/"

.field private static final REQ_FILE:I = 0x5a01

.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"


# instance fields
.field private container:Landroid/widget/FrameLayout;

.field private destroyed:Z

.field private fileCallback:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private final host:Landroid/app/Activity;

.field private prepared:Z

.field private progress:Landroid/widget/ProgressBar;

.field private root:Landroid/view/ViewGroup;

.field private final ui:Landroid/os/Handler;

.field private web:Landroid/webkit/WebView;


# direct methods
.method static bridge synthetic -$$Nest$fgetdestroyed(Lcn/mhook/fragment/page/ForumPage;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/fragment/page/ForumPage;->destroyed:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetfileCallback(Lcn/mhook/fragment/page/ForumPage;)Landroid/webkit/ValueCallback;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/ForumPage;->fileCallback:Landroid/webkit/ValueCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethost(Lcn/mhook/fragment/page/ForumPage;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/ForumPage;->host:Landroid/app/Activity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetprogress(Lcn/mhook/fragment/page/ForumPage;)Landroid/widget/ProgressBar;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/ForumPage;->progress:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lcn/mhook/fragment/page/ForumPage;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/ForumPage;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputfileCallback(Lcn/mhook/fragment/page/ForumPage;Landroid/webkit/ValueCallback;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/fragment/page/ForumPage;->fileCallback:Landroid/webkit/ValueCallback;

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyCookie(Lcn/mhook/fragment/page/ForumPage;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/ForumPage;->applyCookie(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mload(Lcn/mhook/fragment/page/ForumPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/ForumPage;->load()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenExternal(Lcn/mhook/fragment/page/ForumPage;Landroid/net/Uri;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/ForumPage;->openExternal(Landroid/net/Uri;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowLoading(Lcn/mhook/fragment/page/ForumPage;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/ForumPage;->showLoading(Z)V

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lcn/mhook/fragment/page/ForumPage;->ui:Landroid/os/Handler;

    .line 70
    iput-object p1, p0, Lcn/mhook/fragment/page/ForumPage;->host:Landroid/app/Activity;

    .line 71
    sget p2, Lcn/mhook/mhook/R$layout;->page_forum_web:I

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lcn/mhook/fragment/page/ForumPage;->root:Landroid/view/ViewGroup;

    .line 72
    new-instance p2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    invoke-direct {p0}, Lcn/mhook/fragment/page/ForumPage;->bindChrome()V

    return-void
.end method

.method private applyCookie(Ljava/lang/String;)V
    .locals 5

    .line 168
    const-string v0, "https://bbs.mhook.pro"

    .line 0
    const-string v1, "bbsgo_token="

    .line 168
    :try_start_0
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v2

    const/4 v3, 0x1

    .line 169
    invoke-virtual {v2, v3}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    if-eqz p1, :cond_0

    .line 170
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 171
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "; path=/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/webkit/CookieManager;->setCookie(Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "; path=/; domain=bbs.mhook.pro"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v0, p1}, Landroid/webkit/CookieManager;->setCookie(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    invoke-virtual {v2}, Landroid/webkit/CookieManager;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private bindChrome()V
    .locals 2

    .line 306
    iget-object v0, p0, Lcn/mhook/fragment/page/ForumPage;->root:Landroid/view/ViewGroup;

    sget v1, Lcn/mhook/mhook/R$id;->forum_web_container:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcn/mhook/fragment/page/ForumPage;->container:Landroid/widget/FrameLayout;

    .line 307
    iget-object v0, p0, Lcn/mhook/fragment/page/ForumPage;->root:Landroid/view/ViewGroup;

    sget v1, Lcn/mhook/mhook/R$id;->forum_web_progress:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcn/mhook/fragment/page/ForumPage;->progress:Landroid/widget/ProgressBar;

    return-void
.end method

.method public static create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/ForumPage;
    .locals 1

    .line 66
    new-instance v0, Lcn/mhook/fragment/page/ForumPage;

    invoke-direct {v0, p0, p1}, Lcn/mhook/fragment/page/ForumPage;-><init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    return-object v0
.end method

.method private load()V
    .locals 5

    .line 183
    iget-object v0, p0, Lcn/mhook/fragment/page/ForumPage;->web:Landroid/webkit/WebView;

    const-string v1, "https://bbs.mhook.pro/"

    if-eqz v0, :cond_0

    .line 184
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void

    .line 187
    :cond_0
    new-instance v0, Landroid/webkit/WebView;

    iget-object v2, p0, Lcn/mhook/fragment/page/ForumPage;->host:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 188
    iget-object v2, p0, Lcn/mhook/fragment/page/ForumPage;->host:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcn/mhook/mhook/R$color;->md_bg:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 190
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    const/4 v3, 0x1

    .line 191
    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 192
    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 193
    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 194
    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 195
    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    const/4 v4, 0x0

    .line 196
    invoke-virtual {v2, v4}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 197
    invoke-virtual {v2, v4}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    const/16 v4, 0x64

    .line 198
    invoke-virtual {v2, v4}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 199
    const-string v4, "Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

    invoke-virtual {v2, v4}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 200
    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 201
    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    const/4 v4, -0x1

    .line 202
    invoke-virtual {v2, v4}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 204
    :try_start_0
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v2

    invoke-virtual {v2, v0, v3}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 208
    :catchall_0
    new-instance v2, Lcn/mhook/fragment/page/ForumPage$2;

    invoke-direct {v2, p0}, Lcn/mhook/fragment/page/ForumPage$2;-><init>(Lcn/mhook/fragment/page/ForumPage;)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 239
    new-instance v2, Lcn/mhook/fragment/page/ForumPage$3;

    invoke-direct {v2, p0}, Lcn/mhook/fragment/page/ForumPage$3;-><init>(Lcn/mhook/fragment/page/ForumPage;)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 268
    new-instance v2, Lcn/mhook/fragment/page/ForumPage$4;

    invoke-direct {v2, p0}, Lcn/mhook/fragment/page/ForumPage$4;-><init>(Lcn/mhook/fragment/page/ForumPage;)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    .line 276
    iput-object v0, p0, Lcn/mhook/fragment/page/ForumPage;->web:Landroid/webkit/WebView;

    .line 277
    iget-object v2, p0, Lcn/mhook/fragment/page/ForumPage;->container:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_1

    .line 278
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 281
    :cond_1
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method private openExternal(Landroid/net/Uri;)V
    .locals 2

    .line 286
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 p1, 0x10000000

    .line 287
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 288
    iget-object p1, p0, Lcn/mhook/fragment/page/ForumPage;->host:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 290
    :catch_0
    iget-object p1, p0, Lcn/mhook/fragment/page/ForumPage;->host:Landroid/app/Activity;

    const-string/jumbo v0, "\u6ca1\u6709\u53ef\u6253\u5f00\u8be5\u94fe\u63a5\u7684\u5e94\u7528"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    :catchall_0
    return-void
.end method

.method private prepareLogin()V
    .locals 2

    const/4 v0, 0x1

    .line 135
    invoke-direct {p0, v0}, Lcn/mhook/fragment/page/ForumPage;->showLoading(Z)V

    .line 136
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/fragment/page/ForumPage$1;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/ForumPage$1;-><init>(Lcn/mhook/fragment/page/ForumPage;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 162
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private showLoading(Z)V
    .locals 3

    .line 296
    iget-object v0, p0, Lcn/mhook/fragment/page/ForumPage;->progress:Landroid/widget/ProgressBar;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_1

    move v2, v1

    goto :goto_0

    :cond_1
    const/16 v2, 0x8

    .line 299
    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    if-nez p1, :cond_2

    .line 301
    iget-object p1, p0, Lcn/mhook/fragment/page/ForumPage;->progress:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 79
    iget-object v0, p0, Lcn/mhook/fragment/page/ForumPage;->root:Landroid/view/ViewGroup;

    return-object v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/16 v0, 0x5a01

    if-ne p1, v0, :cond_1

    .line 118
    iget-object p1, p0, Lcn/mhook/fragment/page/ForumPage;->fileCallback:Landroid/webkit/ValueCallback;

    if-eqz p1, :cond_1

    const/4 p1, -0x1

    const/4 v0, 0x0

    if-ne p2, p1, :cond_0

    if-eqz p3, :cond_0

    .line 120
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 121
    new-array p1, p1, [Landroid/net/Uri;

    const/4 p2, 0x0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    aput-object p3, p1, p2

    goto :goto_0

    :cond_0
    move-object p1, v0

    .line 123
    :goto_0
    iget-object p2, p0, Lcn/mhook/fragment/page/ForumPage;->fileCallback:Landroid/webkit/ValueCallback;

    invoke-interface {p2, p1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 124
    iput-object v0, p0, Lcn/mhook/fragment/page/ForumPage;->fileCallback:Landroid/webkit/ValueCallback;

    :cond_1
    return-void
.end method

.method public onBackPressed()Z
    .locals 1

    .line 92
    iget-object v0, p0, Lcn/mhook/fragment/page/ForumPage;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 93
    iget-object v0, p0, Lcn/mhook/fragment/page/ForumPage;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onRelease()V
    .locals 2

    const/4 v0, 0x1

    .line 101
    iput-boolean v0, p0, Lcn/mhook/fragment/page/ForumPage;->destroyed:Z

    .line 103
    :try_start_0
    iget-object v0, p0, Lcn/mhook/fragment/page/ForumPage;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    .line 104
    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 105
    iget-object v0, p0, Lcn/mhook/fragment/page/ForumPage;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 106
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    .line 107
    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcn/mhook/fragment/page/ForumPage;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 109
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/ForumPage;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const/4 v0, 0x0

    .line 110
    iput-object v0, p0, Lcn/mhook/fragment/page/ForumPage;->web:Landroid/webkit/WebView;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public onShow()V
    .locals 1

    .line 84
    iget-boolean v0, p0, Lcn/mhook/fragment/page/ForumPage;->prepared:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 85
    iput-boolean v0, p0, Lcn/mhook/fragment/page/ForumPage;->prepared:Z

    .line 86
    invoke-direct {p0}, Lcn/mhook/fragment/page/ForumPage;->prepareLogin()V

    :cond_0
    return-void
.end method
