.class Lcn/mhook/activity/MainActivity$10;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcn/mhook/fragment/page/InlinePage;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/MainActivity;->errorPage(ILjava/lang/Throwable;)Lcn/mhook/fragment/page/InlinePage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/MainActivity;

.field final synthetic val$box:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcn/mhook/activity/MainActivity;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 482
    iput-object p1, p0, Lcn/mhook/activity/MainActivity$10;->this$0:Lcn/mhook/activity/MainActivity;

    iput-object p2, p0, Lcn/mhook/activity/MainActivity$10;->val$box:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 485
    iget-object v0, p0, Lcn/mhook/activity/MainActivity$10;->val$box:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method
