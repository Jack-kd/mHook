.class Lcn/mhook/fragment/page/CloudAccountPage$6;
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

    .line 129
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$6;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 132
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$6;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;

    move-result-object p1

    instance-of p1, p1, Lcn/mhook/activity/MainActivity;

    if-eqz p1, :cond_0

    .line 133
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$6;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;

    move-result-object p1

    check-cast p1, Lcn/mhook/activity/MainActivity;

    const/16 v0, 0x1d

    .line 134
    invoke-virtual {p1, v0}, Lcn/mhook/activity/MainActivity;->openInlinePage(I)V

    :cond_0
    return-void
.end method
