.class Lcn/mhook/activity/ai/AiActivity$1;
.super Ljava/lang/Object;
.source "AiActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/AiActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/AiActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/AiActivity;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcn/mhook/activity/ai/AiActivity$1;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 63
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity$1;->this$0:Lcn/mhook/activity/ai/AiActivity;

    invoke-virtual {p1}, Lcn/mhook/activity/ai/AiActivity;->finish()V

    return-void
.end method
