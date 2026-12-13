.class Lcn/mhook/activity/ai/SkillManageActivity$1;
.super Ljava/lang/Object;
.source "SkillManageActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/SkillManageActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/SkillManageActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/SkillManageActivity;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$1;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 35
    iget-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$1;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    invoke-virtual {p1}, Lcn/mhook/activity/ai/SkillManageActivity;->finish()V

    return-void
.end method
