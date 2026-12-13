.class Lcn/mhook/fragment/page/CloudUnpackPage$1;
.super Ljava/lang/Object;
.source "CloudUnpackPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/fragment/page/CloudUnpackPage;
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

    .line 87
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$1;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 90
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$1;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgetalive(Lcn/mhook/fragment/page/CloudUnpackPage;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$1;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgetuploading(Lcn/mhook/fragment/page/CloudUnpackPage;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 93
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$1;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$mloadTasks(Lcn/mhook/fragment/page/CloudUnpackPage;)V

    .line 96
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$1;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$1;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$mpollInterval(Lcn/mhook/fragment/page/CloudUnpackPage;)J

    move-result-wide v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method
