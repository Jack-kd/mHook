.class Lcn/mhook/activity/ThanksActivity$1;
.super Ljava/lang/Object;
.source "ThanksActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ThanksActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ThanksActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ThanksActivity;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcn/mhook/activity/ThanksActivity$1;->this$0:Lcn/mhook/activity/ThanksActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 26
    iget-object p1, p0, Lcn/mhook/activity/ThanksActivity$1;->this$0:Lcn/mhook/activity/ThanksActivity;

    invoke-virtual {p1}, Lcn/mhook/activity/ThanksActivity;->finish()V

    return-void
.end method
