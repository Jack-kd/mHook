.class Lcn/mhook/activity/RootlessDumpActivity$3;
.super Ljava/lang/Object;
.source "RootlessDumpActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/RootlessDumpActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/RootlessDumpActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/RootlessDumpActivity;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcn/mhook/activity/RootlessDumpActivity$3;->this$0:Lcn/mhook/activity/RootlessDumpActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 79
    iget-object p1, p0, Lcn/mhook/activity/RootlessDumpActivity$3;->this$0:Lcn/mhook/activity/RootlessDumpActivity;

    invoke-static {p1}, Lcn/mhook/activity/RootlessDumpActivity;->-$$Nest$fgetlogBuf(Lcn/mhook/activity/RootlessDumpActivity;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 80
    iget-object p1, p0, Lcn/mhook/activity/RootlessDumpActivity$3;->this$0:Lcn/mhook/activity/RootlessDumpActivity;

    invoke-static {p1}, Lcn/mhook/activity/RootlessDumpActivity;->-$$Nest$fgetoutLog(Lcn/mhook/activity/RootlessDumpActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
