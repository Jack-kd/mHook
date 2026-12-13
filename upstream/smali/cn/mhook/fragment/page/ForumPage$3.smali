.class Lcn/mhook/fragment/page/ForumPage$3;
.super Landroid/webkit/WebChromeClient;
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

    .line 239
    iput-object p1, p0, Lcn/mhook/fragment/page/ForumPage$3;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 1

    .line 242
    iget-object p1, p0, Lcn/mhook/fragment/page/ForumPage$3;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$fgetprogress(Lcn/mhook/fragment/page/ForumPage;)Landroid/widget/ProgressBar;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 243
    iget-object p1, p0, Lcn/mhook/fragment/page/ForumPage$3;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$fgetprogress(Lcn/mhook/fragment/page/ForumPage;)Landroid/widget/ProgressBar;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 244
    iget-object p1, p0, Lcn/mhook/fragment/page/ForumPage$3;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$fgetprogress(Lcn/mhook/fragment/page/ForumPage;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/16 v0, 0x64

    if-lt p2, v0, :cond_0

    const/16 p2, 0x8

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebView;",
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/webkit/WebChromeClient$FileChooserParams;",
            ")Z"
        }
    .end annotation

    .line 251
    iget-object p1, p0, Lcn/mhook/fragment/page/ForumPage$3;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$fgetfileCallback(Lcn/mhook/fragment/page/ForumPage;)Landroid/webkit/ValueCallback;

    move-result-object p1

    const/4 p3, 0x0

    if-eqz p1, :cond_0

    .line 252
    iget-object p1, p0, Lcn/mhook/fragment/page/ForumPage$3;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$fgetfileCallback(Lcn/mhook/fragment/page/ForumPage;)Landroid/webkit/ValueCallback;

    move-result-object p1

    invoke-interface {p1, p3}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 254
    :cond_0
    iget-object p1, p0, Lcn/mhook/fragment/page/ForumPage$3;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-static {p1, p2}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$fputfileCallback(Lcn/mhook/fragment/page/ForumPage;Landroid/webkit/ValueCallback;)V

    .line 256
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.GET_CONTENT"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 257
    const-string p2, "android.intent.category.OPENABLE"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 258
    const-string p2, "*/*"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 259
    iget-object p2, p0, Lcn/mhook/fragment/page/ForumPage$3;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-static {p2}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/ForumPage;)Landroid/app/Activity;

    move-result-object p2

    const-string/jumbo v0, "\u9009\u62e9\u6587\u4ef6"

    invoke-static {p1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    const/16 v0, 0x5a01

    invoke-virtual {p2, p1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x1

    return p1

    .line 262
    :catchall_0
    iget-object p1, p0, Lcn/mhook/fragment/page/ForumPage$3;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-static {p1, p3}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$fputfileCallback(Lcn/mhook/fragment/page/ForumPage;Landroid/webkit/ValueCallback;)V

    const/4 p1, 0x0

    return p1
.end method
