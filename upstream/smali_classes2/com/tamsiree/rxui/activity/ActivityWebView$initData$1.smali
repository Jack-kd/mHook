.class public final Lcom/tamsiree/rxui/activity/ActivityWebView$initData$1;
.super Ljava/lang/Object;
.source "ActivityWebView.kt"

# interfaces
.implements Lcom/tamsiree/rxkit/interfaces/OnWebViewLoad;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/activity/ActivityWebView;->initData()V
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
        "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0008\u0010\u0004\u001a\u00020\u0003H\u0016J\u0010\u0010\u0005\u001a\u00020\u00032\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0010\u0010\u0008\u001a\u00020\u00032\u0006\u0010\t\u001a\u00020\nH\u0016J\u0008\u0010\u000b\u001a\u00020\u0003H\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "com/tamsiree/rxui/activity/ActivityWebView$initData$1",
        "Lcom/tamsiree/rxkit/interfaces/OnWebViewLoad;",
        "onPageFinished",
        "",
        "onPageStarted",
        "onProgressChanged",
        "newProgress",
        "",
        "onReceivedTitle",
        "title",
        "",
        "shouldOverrideUrlLoading",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/activity/ActivityWebView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/activity/ActivityWebView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 58
    iput-object p1, p0, Lcom/tamsiree/rxui/activity/ActivityWebView$initData$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityWebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished()V
    .locals 2

    .line 73
    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityWebView$initData$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityWebView;

    sget v1, Lcom/tamsiree/rxui/R$id;->pb_web_base:I

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findCachedViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    const-string v1, "pb_web_base"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method public onPageStarted()V
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityWebView$initData$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityWebView;

    sget v1, Lcom/tamsiree/rxui/R$id;->pb_web_base:I

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findCachedViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    const-string v1, "pb_web_base"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method public onProgressChanged(I)V
    .locals 2

    .line 68
    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityWebView$initData$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityWebView;

    sget v1, Lcom/tamsiree/rxui/R$id;->pb_web_base:I

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findCachedViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    const-string v1, "pb_web_base"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method

.method public onReceivedTitle(Ljava/lang/String;)V
    .locals 2

    const-string v0, "title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    iget-object v0, p0, Lcom/tamsiree/rxui/activity/ActivityWebView$initData$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityWebView;

    sget v1, Lcom/tamsiree/rxui/R$id;->web_rx_title:I

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findCachedViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/RxTitle;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/RxTitle;->setTitle(Ljava/lang/String;)V

    return-void
.end method

.method public shouldOverrideUrlLoading()V
    .locals 0

    return-void
.end method
