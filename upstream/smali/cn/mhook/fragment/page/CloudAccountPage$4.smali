.class Lcn/mhook/fragment/page/CloudAccountPage$4;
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

    .line 104
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$4;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 107
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcn/mhook/fragment/page/CloudAccountPage$4$1;

    invoke-direct {v0, p0}, Lcn/mhook/fragment/page/CloudAccountPage$4$1;-><init>(Lcn/mhook/fragment/page/CloudAccountPage$4;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 120
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method
