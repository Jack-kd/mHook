.class Lcn/mhook/activity/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/MainActivity;->setupAppBar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/MainActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/MainActivity;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lcn/mhook/activity/MainActivity$2;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 159
    iget-object p1, p0, Lcn/mhook/activity/MainActivity$2;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-static {p1}, Lcn/mhook/activity/MainActivity;->-$$Nest$fgetdrawerOpened(Lcn/mhook/activity/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 160
    iget-object p1, p0, Lcn/mhook/activity/MainActivity$2;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-static {p1}, Lcn/mhook/activity/MainActivity;->-$$Nest$mcloseDrawer(Lcn/mhook/activity/MainActivity;)V

    return-void

    .line 162
    :cond_0
    iget-object p1, p0, Lcn/mhook/activity/MainActivity$2;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-static {p1}, Lcn/mhook/activity/MainActivity;->-$$Nest$mopenDrawer(Lcn/mhook/activity/MainActivity;)V

    return-void
.end method
