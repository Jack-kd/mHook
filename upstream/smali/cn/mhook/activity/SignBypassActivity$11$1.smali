.class Lcn/mhook/activity/SignBypassActivity$11$1;
.super Ljava/lang/Object;
.source "SignBypassActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SignBypassActivity$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/SignBypassActivity$11;

.field final synthetic val$sv:Landroid/widget/ScrollView;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SignBypassActivity$11;Landroid/widget/ScrollView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 540
    iput-object p1, p0, Lcn/mhook/activity/SignBypassActivity$11$1;->this$1:Lcn/mhook/activity/SignBypassActivity$11;

    iput-object p2, p0, Lcn/mhook/activity/SignBypassActivity$11$1;->val$sv:Landroid/widget/ScrollView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 543
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity$11$1;->val$sv:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method
