.class Lcn/mhook/fragment/page/CloudUnpackPage$12$1;
.super Ljava/lang/Object;
.source "CloudUnpackPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudUnpackPage$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/CloudUnpackPage$12;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudUnpackPage$12;)V
    .locals 0

    .line 541
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$12$1;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 544
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$12$1;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$12;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudUnpackPage$12;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgetpb(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 545
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$12$1;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$12;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudUnpackPage$12;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgettvProgress(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method
