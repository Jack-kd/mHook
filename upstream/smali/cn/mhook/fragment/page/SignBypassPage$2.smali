.class Lcn/mhook/fragment/page/SignBypassPage$2;
.super Ljava/lang/Object;
.source "SignBypassPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 114
    iput-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$2;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 117
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$2;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetbusy(Lcn/mhook/fragment/page/SignBypassPage;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 118
    :cond_0
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 119
    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 120
    const-string v1, "application/vnd.android.package-archive"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v2, 0x2

    .line 121
    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const/4 v3, 0x1

    const-string v4, "application/octet-stream"

    aput-object v4, v2, v3

    const-string v3, "android.intent.extra.MIME_TYPES"

    invoke-virtual {p1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    const/16 v2, 0x23f0

    .line 124
    :try_start_0
    iget-object v3, p0, Lcn/mhook/fragment/page/SignBypassPage$2;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v3}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v3, p1, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 128
    :catchall_0
    :try_start_1
    new-instance p1, Landroid/content/Intent;

    const-string v3, "android.intent.action.GET_CONTENT"

    invoke-direct {p1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 129
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 130
    invoke-virtual {p1, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 131
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$2;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0, p1, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 133
    :catchall_1
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$2;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object p1

    const-string/jumbo v0, "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6\u9009\u62e9\u5668"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
