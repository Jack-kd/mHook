.class Lcn/mhook/fragment/page/CloudAccountPage$5;
.super Ljava/lang/Object;
.source "CloudAccountPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudAccountPage;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/CloudAccountPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudAccountPage;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$5;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 126
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$5;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$mshowChangePwd(Lcn/mhook/fragment/page/CloudAccountPage;)V

    return-void
.end method
