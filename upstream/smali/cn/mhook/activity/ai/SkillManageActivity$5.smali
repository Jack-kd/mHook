.class Lcn/mhook/activity/ai/SkillManageActivity$5;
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

.field final synthetic val$et:Landroid/widget/EditText;

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/SkillManageActivity;Ljava/lang/String;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 138
    iput-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$5;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    iput-object p2, p0, Lcn/mhook/activity/ai/SkillManageActivity$5;->val$name:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/activity/ai/SkillManageActivity$5;->val$et:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 141
    iget-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$5;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    iget-object p2, p0, Lcn/mhook/activity/ai/SkillManageActivity$5;->val$name:Ljava/lang/String;

    iget-object v0, p0, Lcn/mhook/activity/ai/SkillManageActivity$5;->val$et:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lcn/mhook/ai/SkillStore;->write(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 142
    iget-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$5;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    const-string/jumbo p2, "\u5df2\u4fdd\u5b58"

    invoke-static {p1, p2}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 143
    iget-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$5;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    invoke-static {p1}, Lcn/mhook/activity/ai/SkillManageActivity;->-$$Nest$mrefresh(Lcn/mhook/activity/ai/SkillManageActivity;)V

    return-void

    .line 145
    :cond_0
    iget-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$5;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    const-string/jumbo p2, "\u4fdd\u5b58\u5931\u8d25"

    invoke-static {p1, p2}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
