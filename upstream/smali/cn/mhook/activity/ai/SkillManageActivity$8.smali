.class Lcn/mhook/activity/ai/SkillManageActivity$8;
.super Ljava/lang/Object;
.source "SkillManageActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/SkillManageActivity;->confirmDelete(Ljava/lang/String;Z)V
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

    .line 207
    iput-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$8;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    iput-object p2, p0, Lcn/mhook/activity/ai/SkillManageActivity$8;->val$name:Ljava/lang/String;

    iput-boolean p3, p0, Lcn/mhook/activity/ai/SkillManageActivity$8;->val$builtin:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 210
    iget-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$8;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    iget-object p2, p0, Lcn/mhook/activity/ai/SkillManageActivity$8;->val$name:Ljava/lang/String;

    invoke-static {p1, p2}, Lcn/mhook/ai/SkillStore;->delete(Landroid/content/Context;Ljava/lang/String;)Z

    .line 211
    iget-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$8;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    iget-boolean p2, p0, Lcn/mhook/activity/ai/SkillManageActivity$8;->val$builtin:Z

    if-eqz p2, :cond_0

    const-string/jumbo p2, "\u5df2\u6062\u590d\u5185\u7f6e\u7248\u672c"

    goto :goto_0

    :cond_0
    const-string/jumbo p2, "\u5df2\u5220\u9664"

    :goto_0
    invoke-static {p1, p2}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 212
    iget-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$8;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    invoke-static {p1}, Lcn/mhook/activity/ai/SkillManageActivity;->-$$Nest$mrefresh(Lcn/mhook/activity/ai/SkillManageActivity;)V

    return-void
.end method
