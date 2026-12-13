.class Lcn/mhook/activity/ai/SkillManageActivity$6;
.super Ljava/lang/Object;
.source "SkillManageActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/SkillManageActivity;->showEditDialog(Ljava/lang/String;)V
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

    .line 151
    iput-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$6;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    iput-object p2, p0, Lcn/mhook/activity/ai/SkillManageActivity$6;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 154
    iget-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$6;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    iget-object p2, p0, Lcn/mhook/activity/ai/SkillManageActivity$6;->val$name:Ljava/lang/String;

    invoke-static {p1, p2}, Lcn/mhook/ai/SkillStore;->delete(Landroid/content/Context;Ljava/lang/String;)Z

    .line 155
    iget-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$6;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    const-string/jumbo p2, "\u5df2\u6062\u590d\u5185\u7f6e\u7248\u672c"

    invoke-static {p1, p2}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 156
    iget-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$6;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    invoke-static {p1}, Lcn/mhook/activity/ai/SkillManageActivity;->-$$Nest$mrefresh(Lcn/mhook/activity/ai/SkillManageActivity;)V

    return-void
.end method
