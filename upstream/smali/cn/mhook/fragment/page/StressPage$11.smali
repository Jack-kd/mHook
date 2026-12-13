.class Lcn/mhook/fragment/page/StressPage$11;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/fragment/page/StressPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/StressPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/StressPage;)V
    .locals 0

    .line 618
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage$11;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 621
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$11;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetalive(Lcn/mhook/fragment/page/StressPage;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 624
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$11;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$mloadTasks(Lcn/mhook/fragment/page/StressPage;)V

    return-void
.end method
