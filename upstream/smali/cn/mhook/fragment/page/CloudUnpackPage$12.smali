.class Lcn/mhook/fragment/page/CloudUnpackPage$12;
.super Ljava/lang/Object;
.source "CloudUnpackPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudUnpackPage;->upload(Ljava/io/File;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/CloudUnpackPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudUnpackPage;)V
    .locals 0

    .line 537
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$12;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 540
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$12;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    const/16 v1, 0x64

    const-string/jumbo v2, "\u5df2\u63d0\u4ea4\uff0c\u4e91\u7aef\u5f00\u59cb\u8131\u58f3"

    invoke-static {v0, v1, v2}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$mshowProgress(Lcn/mhook/fragment/page/CloudUnpackPage;ILjava/lang/String;)V

    .line 541
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$12;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgetpb(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/widget/ProgressBar;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/CloudUnpackPage$12$1;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudUnpackPage$12$1;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage$12;)V

    const-wide/16 v2, 0xfa0

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/ProgressBar;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 548
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$12;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/app/Activity;

    move-result-object v0

    const-string/jumbo v1, "\u5df2\u63d0\u4ea4\u4e91\u7aef\u8131\u58f3"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 549
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$12;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$mrefresh(Lcn/mhook/fragment/page/CloudUnpackPage;)V

    return-void
.end method
