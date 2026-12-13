.class Lcn/mhook/activity/SignBypassActivity$5;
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

    .line 132
    iput-object p1, p0, Lcn/mhook/activity/SignBypassActivity$5;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 135
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity$5;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {p1}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetlogBuf(Lcn/mhook/activity/SignBypassActivity;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 136
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity$5;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {p1}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetoutLog(Lcn/mhook/activity/SignBypassActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
