.class Lcn/mhook/activity/DonateActivity$2;
.super Ljava/lang/Object;
.source "DonateActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/DonateActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/DonateActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/DonateActivity;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lcn/mhook/activity/DonateActivity$2;->this$0:Lcn/mhook/activity/DonateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 28
    iget-object p1, p0, Lcn/mhook/activity/DonateActivity$2;->this$0:Lcn/mhook/activity/DonateActivity;

    invoke-virtual {p1}, Lcn/mhook/activity/DonateActivity;->finish()V

    return-void
.end method
