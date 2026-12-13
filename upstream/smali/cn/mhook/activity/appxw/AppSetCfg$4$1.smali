.class Lcn/mhook/activity/appxw/AppSetCfg$4$1;
.super Ljava/lang/Object;
.source "AppSetCfg.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/appxw/AppSetCfg$4;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/appxw/AppSetCfg$4;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcn/mhook/activity/appxw/AppSetCfg$4;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 189
    iput-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$4$1;->this$1:Lcn/mhook/activity/appxw/AppSetCfg$4;

    iput-object p2, p0, Lcn/mhook/activity/appxw/AppSetCfg$4$1;->val$input:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 192
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$4$1;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 193
    iget-object p2, p0, Lcn/mhook/activity/appxw/AppSetCfg$4$1;->this$1:Lcn/mhook/activity/appxw/AppSetCfg$4;

    iget-object p2, p2, Lcn/mhook/activity/appxw/AppSetCfg$4;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    invoke-static {p2}, Lcn/mhook/activity/appxw/AppSetCfg;->-$$Nest$fgetpkg(Lcn/mhook/activity/appxw/AppSetCfg;)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg$4$1;->this$1:Lcn/mhook/activity/appxw/AppSetCfg$4;

    iget-object v0, v0, Lcn/mhook/activity/appxw/AppSetCfg$4;->val$tag:Ljava/lang/String;

    invoke-static {p2, v0, p1}, Lcn/mhook/mhook/contentprovider/appCfg;->setAppCfg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 194
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$4$1;->this$1:Lcn/mhook/activity/appxw/AppSetCfg$4;

    iget-object p1, p1, Lcn/mhook/activity/appxw/AppSetCfg$4;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    iget-object p2, p0, Lcn/mhook/activity/appxw/AppSetCfg$4$1;->this$1:Lcn/mhook/activity/appxw/AppSetCfg$4;

    iget-object p2, p2, Lcn/mhook/activity/appxw/AppSetCfg$4;->val$valueTv:Landroid/widget/TextView;

    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg$4$1;->this$1:Lcn/mhook/activity/appxw/AppSetCfg$4;

    iget-object v0, v0, Lcn/mhook/activity/appxw/AppSetCfg$4;->val$tag:Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->-$$Nest$mrefreshTextStatus(Lcn/mhook/activity/appxw/AppSetCfg;Landroid/widget/TextView;Ljava/lang/String;)V

    .line 195
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$4$1;->this$1:Lcn/mhook/activity/appxw/AppSetCfg$4;

    iget-object p1, p1, Lcn/mhook/activity/appxw/AppSetCfg$4;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    const-string/jumbo p2, "\u5df2\u4fdd\u5b58\uff0c\u91cd\u542f\u76ee\u6807\u5e94\u7528\u540e\u751f\u6548"

    invoke-static {p1, p2}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
