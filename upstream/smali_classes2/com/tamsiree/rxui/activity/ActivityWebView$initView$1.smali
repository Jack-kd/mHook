.class final Lcom/tamsiree/rxui/activity/ActivityWebView$initView$1;
.super Ljava/lang/Object;
.source "ActivityWebView.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/activity/ActivityWebView;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Landroid/view/View;",
        "kotlin.jvm.PlatformType",
        "onClick"
    }
    k = 0x3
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

    iput-object p1, p0, Lcom/tamsiree/rxui/activity/ActivityWebView$initView$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityWebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    .line 37
    iget-object p1, p0, Lcom/tamsiree/rxui/activity/ActivityWebView$initView$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityWebView;

    sget v0, Lcom/tamsiree/rxui/R$id;->web_base:I

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findCachedViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->canGoBack()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 38
    iget-object p1, p0, Lcom/tamsiree/rxui/activity/ActivityWebView$initView$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityWebView;

    sget v0, Lcom/tamsiree/rxui/R$id;->web_base:I

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/activity/ActivityWebView;->_$_findCachedViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->goBack()V

    return-void

    .line 40
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/activity/ActivityWebView$initView$1;->this$0:Lcom/tamsiree/rxui/activity/ActivityWebView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/activity/ActivityWebView;->finish()V

    return-void
.end method
