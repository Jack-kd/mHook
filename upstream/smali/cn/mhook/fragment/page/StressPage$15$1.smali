.class Lcn/mhook/fragment/page/StressPage$15$1;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/StressPage$15;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/StressPage$15;

.field final synthetic val$errR:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/StressPage$15;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 788
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage$15$1;->this$1:Lcn/mhook/fragment/page/StressPage$15;

    iput-object p2, p0, Lcn/mhook/fragment/page/StressPage$15$1;->val$errR:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 791
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$15$1;->this$1:Lcn/mhook/fragment/page/StressPage$15;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$15;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetalive(Lcn/mhook/fragment/page/StressPage;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 794
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$15$1;->val$errR:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 795
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$15$1;->this$1:Lcn/mhook/fragment/page/StressPage$15;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$15;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/StressPage;)Landroid/app/Activity;

    move-result-object v0

    const-string/jumbo v1, "\u5df2\u53d6\u6d88\uff08\u7f51\u5173\u53ef\u80fd\u4ecd\u5728\u8dd1\u5b8c\u5f53\u524d\u4e00\u8f6e\uff09"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 797
    :cond_1
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$15$1;->this$1:Lcn/mhook/fragment/page/StressPage$15;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$15;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/StressPage;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage$15$1;->this$1:Lcn/mhook/fragment/page/StressPage$15;

    iget-object v1, v1, Lcn/mhook/fragment/page/StressPage$15;->this$0:Lcn/mhook/fragment/page/StressPage;

    iget-object v2, p0, Lcn/mhook/fragment/page/StressPage$15$1;->val$errR:Ljava/lang/String;

    invoke-static {v1, v2}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$merrText(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    .line 799
    :goto_0
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$15$1;->this$1:Lcn/mhook/fragment/page/StressPage$15;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$15;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$mloadTasks(Lcn/mhook/fragment/page/StressPage;)V

    return-void
.end method
