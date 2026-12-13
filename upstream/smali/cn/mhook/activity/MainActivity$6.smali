.class Lcn/mhook/activity/MainActivity$6;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 231
    iput-object p1, p0, Lcn/mhook/activity/MainActivity$6;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 234
    iget-object p1, p0, Lcn/mhook/activity/MainActivity$6;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-static {p1}, Lcn/mhook/activity/MainActivity;->-$$Nest$mcloseDrawer(Lcn/mhook/activity/MainActivity;)V

    .line 235
    iget-object p1, p0, Lcn/mhook/activity/MainActivity$6;->this$0:Lcn/mhook/activity/MainActivity;

    const/16 v0, 0x1b

    invoke-virtual {p1, v0}, Lcn/mhook/activity/MainActivity;->openInlinePage(I)V

    return-void
.end method
