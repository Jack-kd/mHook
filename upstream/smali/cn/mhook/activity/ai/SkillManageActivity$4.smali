.class Lcn/mhook/activity/ai/SkillManageActivity$4;
.super Ljava/lang/Object;
.source "SkillManageActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/SkillManageActivity;->makeRow(Ljava/lang/String;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/SkillManageActivity;

.field final synthetic val$builtin:Z

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/SkillManageActivity;Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 114
    iput-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$4;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    iput-object p2, p0, Lcn/mhook/activity/ai/SkillManageActivity$4;->val$name:Ljava/lang/String;

    iput-boolean p3, p0, Lcn/mhook/activity/ai/SkillManageActivity$4;->val$builtin:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 117
    iget-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$4;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    iget-object v0, p0, Lcn/mhook/activity/ai/SkillManageActivity$4;->val$name:Ljava/lang/String;

    iget-boolean v1, p0, Lcn/mhook/activity/ai/SkillManageActivity$4;->val$builtin:Z

    invoke-static {p1, v0, v1}, Lcn/mhook/activity/ai/SkillManageActivity;->-$$Nest$mconfirmDelete(Lcn/mhook/activity/ai/SkillManageActivity;Ljava/lang/String;Z)V

    return-void
.end method
