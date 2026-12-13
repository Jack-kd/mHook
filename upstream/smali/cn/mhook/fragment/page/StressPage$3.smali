.class Lcn/mhook/fragment/page/StressPage$3;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/StressPage;->initViews()V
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

    .line 164
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage$3;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRefresh()V
    .locals 1

    .line 167
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$3;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$mloadConfig(Lcn/mhook/fragment/page/StressPage;)V

    return-void
.end method
