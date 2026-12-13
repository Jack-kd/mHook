.class Lcn/mhook/fragment/page/CloudUnpackPage$2;
.super Ljava/lang/Object;
.source "CloudUnpackPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudUnpackPage;->initViews()V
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

    .line 116
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$2;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 119
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$2;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/cloud/CloudApi;->loggedIn(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 120
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$2;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/app/Activity;

    move-result-object p1

    const-string/jumbo v0, "\u8bf7\u5148\u767b\u5f55\u8d26\u53f7"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 123
    :cond_0
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$2;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgetuploading(Lcn/mhook/fragment/page/CloudUnpackPage;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 124
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$2;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/app/Activity;

    move-result-object p1

    const-string/jumbo v0, "\u6b63\u5728\u4e0a\u4f20\u4e2d"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 127
    :cond_1
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$2;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$mpickApk(Lcn/mhook/fragment/page/CloudUnpackPage;)V

    return-void
.end method
