.class Lcn/mhook/activity/ai/SkillManageActivity$7;
.super Ljava/lang/Object;
.source "SkillManageActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/ai/SkillManageActivity;->showNewDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/ai/SkillManageActivity;

.field final synthetic val$content:Landroid/widget/EditText;

.field final synthetic val$name:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcn/mhook/activity/ai/SkillManageActivity;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 183
    iput-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$7;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    iput-object p2, p0, Lcn/mhook/activity/ai/SkillManageActivity$7;->val$name:Landroid/widget/EditText;

    iput-object p3, p0, Lcn/mhook/activity/ai/SkillManageActivity$7;->val$content:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 186
    iget-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$7;->val$name:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 187
    invoke-static {p1}, Lcn/mhook/ai/SkillStore;->isValidName(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 188
    iget-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$7;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    const-string/jumbo p2, "\u540d\u79f0\u975e\u6cd5\uff1a\u4ec5\u9650\u5b57\u6bcd/\u6570\u5b57/-/_/.\uff0c\u4e0d\u8d85\u8fc764\u5b57\u7b26"

    invoke-static {p1, p2}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 191
    :cond_0
    iget-object p2, p0, Lcn/mhook/activity/ai/SkillManageActivity$7;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    iget-object v0, p0, Lcn/mhook/activity/ai/SkillManageActivity$7;->val$content:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, p1, v0}, Lcn/mhook/ai/SkillStore;->write(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 192
    iget-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$7;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    const-string/jumbo p2, "\u5df2\u521b\u5efa"

    invoke-static {p1, p2}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 193
    iget-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$7;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    invoke-static {p1}, Lcn/mhook/activity/ai/SkillManageActivity;->-$$Nest$mrefresh(Lcn/mhook/activity/ai/SkillManageActivity;)V

    return-void

    .line 195
    :cond_1
    iget-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity$7;->this$0:Lcn/mhook/activity/ai/SkillManageActivity;

    const-string/jumbo p2, "\u521b\u5efa\u5931\u8d25"

    invoke-static {p1, p2}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
