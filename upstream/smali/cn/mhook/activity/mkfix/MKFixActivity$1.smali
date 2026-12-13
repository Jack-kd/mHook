.class Lcn/mhook/activity/mkfix/MKFixActivity$1;
.super Ljava/lang/Object;
.source "MKFixActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/mkfix/MKFixActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/mkfix/MKFixActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/mkfix/MKFixActivity;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcn/mhook/activity/mkfix/MKFixActivity$1;->this$0:Lcn/mhook/activity/mkfix/MKFixActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 57
    iget-object p1, p0, Lcn/mhook/activity/mkfix/MKFixActivity$1;->this$0:Lcn/mhook/activity/mkfix/MKFixActivity;

    invoke-virtual {p1}, Lcn/mhook/activity/mkfix/MKFixActivity;->finish()V

    return-void
.end method
