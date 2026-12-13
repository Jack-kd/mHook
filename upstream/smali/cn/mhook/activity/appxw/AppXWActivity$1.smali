.class Lcn/mhook/activity/appxw/AppXWActivity$1;
.super Ljava/lang/Object;
.source "AppXWActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/appxw/AppXWActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/appxw/AppXWActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/appxw/AppXWActivity;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcn/mhook/activity/appxw/AppXWActivity$1;->this$0:Lcn/mhook/activity/appxw/AppXWActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 52
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppXWActivity$1;->this$0:Lcn/mhook/activity/appxw/AppXWActivity;

    invoke-virtual {p1}, Lcn/mhook/activity/appxw/AppXWActivity;->finish()V

    return-void
.end method
