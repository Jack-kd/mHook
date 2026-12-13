.class Lcn/mhook/activity/ai/SkillManageActivity$3;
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

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/SkillManageActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 104
    iput-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$3;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    iput-object p2, p0, Lcn/mhook/activity/ai/SkillManageActivity$3;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 107
    iget-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$3;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    iget-object v0, p0, Lcn/mhook/activity/ai/SkillManageActivity$3;->val$name:Ljava/lang/String;

    invoke-static {p1, v0}, Lcn/mhook/activity/ai/SkillManageActivity;->-$$Nest$mshowEditDialog(Lcn/mhook/activity/ai/SkillManageActivity;Ljava/lang/String;)V

    return-void
.end method
