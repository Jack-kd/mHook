.class Lcn/mhook/fragment/page/CloudUnpackPage$9$1;
.super Ljava/lang/Object;
.source "CloudUnpackPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudUnpackPage$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/CloudUnpackPage$9;

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudUnpackPage$9;Ljava/lang/Exception;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 329
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$9$1;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$9;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudUnpackPage$9$1;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 332
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$9$1;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$9;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudUnpackPage$9;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$9$1;->val$e:Ljava/lang/Exception;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
