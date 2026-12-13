.class Lcn/mhook/fragment/page/ForumPage$2;
.super Landroid/webkit/WebViewClient;
.source "ForumPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/ForumPage;->load()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/ForumPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/ForumPage;)V
    .locals 0

    .line 208
    iput-object p1, p0, Lcn/mhook/fragment/page/ForumPage$2;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 216
    iget-object p1, p0, Lcn/mhook/fragment/page/ForumPage$2;->this$0:Lcn/mhook/fragment/page/ForumPage;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$mshowLoading(Lcn/mhook/fragment/page/ForumPage;Z)V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 211
    iget-object p1, p0, Lcn/mhook/fragment/page/ForumPage$2;->this$0:Lcn/mhook/fragment/page/ForumPage;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$mshowLoading(Lcn/mhook/fragment/page/ForumPage;Z)V

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 3

    .line 221
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_3

    .line 222
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 225
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    .line 226
    const-string v1, "http"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 227
    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 228
    const-string v2, "mhook.pro"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return p2

    .line 231
    :cond_1
    iget-object p2, p0, Lcn/mhook/fragment/page/ForumPage$2;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-static {p2, p1}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$mopenExternal(Lcn/mhook/fragment/page/ForumPage;Landroid/net/Uri;)V

    return v1

    .line 234
    :cond_2
    iget-object p2, p0, Lcn/mhook/fragment/page/ForumPage$2;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-static {p2, p1}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$mopenExternal(Lcn/mhook/fragment/page/ForumPage;Landroid/net/Uri;)V

    return v1

    :cond_3
    :goto_0
    return p2
.end method
