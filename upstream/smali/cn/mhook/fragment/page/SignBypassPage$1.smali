.class Lcn/mhook/fragment/page/SignBypassPage$1;
.super Ljava/lang/Object;
.source "SignBypassPage.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SignBypassPage;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/SignBypassPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SignBypassPage;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$1;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 102
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$1;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object p1

    const-string v0, "clipboard"

    .line 103
    invoke-virtual {p1, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    if-eqz p1, :cond_0

    .line 105
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$1;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetoutLog(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/widget/TextView;

    move-result-object v0

    .line 106
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 105
    const-string v1, "mhook_log"

    invoke-static {v1, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 107
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$1;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object p1

    const-string/jumbo v0, "\u5904\u7406\u65e5\u5fd7\u5df2\u590d\u5236"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 108
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
