.class Lcn/mhook/activity/MainActivity$4;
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

    .line 178
    iput-object p1, p0, Lcn/mhook/activity/MainActivity$4;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 181
    iget-object v0, p0, Lcn/mhook/activity/MainActivity$4;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-static {v0, p1}, Lcn/mhook/activity/MainActivity;->-$$Nest$mshowMoreMenu(Lcn/mhook/activity/MainActivity;Landroid/view/View;)V

    return-void
.end method
