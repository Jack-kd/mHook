.class Lcn/mhook/fragment/page/SignBypassPage$7;
.super Ljava/lang/Object;
.source "SignBypassPage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SignBypassPage;->showRawLevelDialog()V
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

    .line 220
    iput-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$7;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 223
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$7;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    add-int/lit8 v1, p2, 0x1

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fputmodeParam(Lcn/mhook/fragment/page/SignBypassPage;I)V

    .line 224
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$7;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mrefreshMode(Lcn/mhook/fragment/page/SignBypassPage;)V

    .line 225
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$7;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    const/4 v2, 0x4

    if-ne p2, v2, :cond_0

    .line 226
    const-string/jumbo p2, "\u5df2\u9009\u62e9 NPatch \u7ea7\u522b Lv.5\uff08\u9690\u5f62\u6a21\u5f0f\uff0c\u9700 NPatch Manager \u914d\u5408\uff0c\u53ef\u80fd\u65e0\u6cd5\u751f\u6210\u72ec\u7acb\u5305\uff09"

    goto :goto_0

    .line 227
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5df2\u9009\u62e9 NPatch \u7ea7\u522b Lv."

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 225
    :goto_0
    invoke-static {v0, p2}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    .line 228
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
