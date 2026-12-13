.class Lcn/mhook/activity/RootlessDumpActivity$5$3;
.super Ljava/lang/Object;
.source "RootlessDumpActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/RootlessDumpActivity$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/RootlessDumpActivity$5;


# direct methods
.method constructor <init>(Lcn/mhook/activity/RootlessDumpActivity$5;)V
    .locals 0

    .line 197
    iput-object p1, p0, Lcn/mhook/activity/RootlessDumpActivity$5$3;->this$1:Lcn/mhook/activity/RootlessDumpActivity$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 200
    iget-object v0, p0, Lcn/mhook/activity/RootlessDumpActivity$5$3;->this$1:Lcn/mhook/activity/RootlessDumpActivity$5;

    iget-object v0, v0, Lcn/mhook/activity/RootlessDumpActivity$5;->this$0:Lcn/mhook/activity/RootlessDumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/RootlessDumpActivity;->-$$Nest$fgetbtnStart(Lcn/mhook/activity/RootlessDumpActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method
