.class Lcn/mhook/activity/SignBypassActivity$6;
.super Ljava/lang/Object;
.source "SignBypassActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SignBypassActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/SignBypassActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SignBypassActivity;)V
    .locals 0

    .line 139
    iput-object p1, p0, Lcn/mhook/activity/SignBypassActivity$6;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 142
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity$6;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {p1}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$mstartPatch(Lcn/mhook/activity/SignBypassActivity;)V

    return-void
.end method
