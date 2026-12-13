.class Lcn/mhook/fragment/page/SignBypassPage$9$2;
.super Ljava/lang/Object;
.source "SignBypassPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SignBypassPage$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/SignBypassPage$9;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SignBypassPage$9;)V
    .locals 0

    .line 452
    iput-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$9$2;->this$1:Lcn/mhook/fragment/page/SignBypassPage$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 455
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9$2;->this$1:Lcn/mhook/fragment/page/SignBypassPage$9;

    iget-object v0, v0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fputbusy(Lcn/mhook/fragment/page/SignBypassPage;Z)V

    .line 456
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9$2;->this$1:Lcn/mhook/fragment/page/SignBypassPage$9;

    iget-object v0, v0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetbtnStart(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 457
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$9$2;->this$1:Lcn/mhook/fragment/page/SignBypassPage$9;

    iget-object v0, v0, Lcn/mhook/fragment/page/SignBypassPage$9;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object v0

    const-string/jumbo v1, "\u7b7e\u540d\u5f3a\u5ea6\u68c0\u6d4b\u5931\u8d25\uff1a\u5185\u5b58\u4e0d\u8db3"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
