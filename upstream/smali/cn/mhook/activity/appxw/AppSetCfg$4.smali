.class Lcn/mhook/activity/appxw/AppSetCfg$4;
.super Ljava/lang/Object;
.source "AppSetCfg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/appxw/AppSetCfg;->addTextRow(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/appxw/AppSetCfg;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$tag:Ljava/lang/String;

.field final synthetic val$valueTv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcn/mhook/activity/appxw/AppSetCfg;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 177
    iput-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$4;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    iput-object p2, p0, Lcn/mhook/activity/appxw/AppSetCfg$4;->val$tag:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/activity/appxw/AppSetCfg$4;->val$name:Ljava/lang/String;

    iput-object p4, p0, Lcn/mhook/activity/appxw/AppSetCfg$4;->val$valueTv:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 180
    new-instance p1, Landroid/widget/EditText;

    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg$4;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    invoke-direct {p1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 181
    const-string/jumbo v0, "\u7559\u7a7a\u5219\u6e05\u9664"

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 182
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg$4;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    iget-object v1, p0, Lcn/mhook/activity/appxw/AppSetCfg$4;->val$tag:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->-$$Nest$mgetTextCfg(Lcn/mhook/activity/appxw/AppSetCfg;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 183
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg$4;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    invoke-virtual {v0}, Lcn/mhook/activity/appxw/AppSetCfg;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$color;->md_text_primary:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTextColor(I)V

    const/high16 v0, 0x41600000    # 14.0f

    .line 184
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTextSize(F)V

    .line 185
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcn/mhook/activity/appxw/AppSetCfg$4;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcn/mhook/activity/appxw/AppSetCfg$4;->val$name:Ljava/lang/String;

    .line 186
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 187
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 188
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/appxw/AppSetCfg$4$1;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/appxw/AppSetCfg$4$1;-><init>(Lcn/mhook/activity/appxw/AppSetCfg$4;Landroid/widget/EditText;)V

    .line 189
    const-string/jumbo p1, "\u4fdd\u5b58"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 198
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
