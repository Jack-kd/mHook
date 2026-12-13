.class Lcn/mhook/activity/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcn/mhook/fragment/DrawerBuilder$OnEntryClick;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/MainActivity;->renderCatalog()V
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

    .line 216
    iput-object p1, p0, Lcn/mhook/activity/MainActivity$5;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Lcn/mhook/fragment/NavEntry;)V
    .locals 4

    .line 219
    iget-object v0, p0, Lcn/mhook/activity/MainActivity$5;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-static {v0}, Lcn/mhook/activity/MainActivity;->-$$Nest$mcloseDrawer(Lcn/mhook/activity/MainActivity;)V

    .line 220
    iget-object v0, p0, Lcn/mhook/activity/MainActivity$5;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-static {v0}, Lcn/mhook/activity/MainActivity;->-$$Nest$fgetcontentHost(Lcn/mhook/activity/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/MainActivity$5$1;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/MainActivity$5$1;-><init>(Lcn/mhook/activity/MainActivity$5;Lcn/mhook/fragment/NavEntry;)V

    const-wide/16 v2, 0xb4

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
