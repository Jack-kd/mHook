.class Lcn/mhook/activity/RootlessDumpActivity$4;
.super Ljava/lang/Object;
.source "RootlessDumpActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/RootlessDumpActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/RootlessDumpActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/RootlessDumpActivity;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcn/mhook/activity/RootlessDumpActivity$4;->this$0:Lcn/mhook/activity/RootlessDumpActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 86
    iget-object p1, p0, Lcn/mhook/activity/RootlessDumpActivity$4;->this$0:Lcn/mhook/activity/RootlessDumpActivity;

    invoke-static {p1}, Lcn/mhook/activity/RootlessDumpActivity;->-$$Nest$mstartPatch(Lcn/mhook/activity/RootlessDumpActivity;)V

    return-void
.end method
