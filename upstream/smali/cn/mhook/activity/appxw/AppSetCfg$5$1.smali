.class Lcn/mhook/activity/appxw/AppSetCfg$5$1;
.super Ljava/lang/Object;
.source "AppSetCfg.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/appxw/AppSetCfg$5;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/appxw/AppSetCfg$5;


# direct methods
.method constructor <init>(Lcn/mhook/activity/appxw/AppSetCfg$5;)V
    .locals 0

    .line 239
    iput-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$5$1;->this$1:Lcn/mhook/activity/appxw/AppSetCfg$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 242
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg$5$1;->this$1:Lcn/mhook/activity/appxw/AppSetCfg$5;

    iget-object v0, v0, Lcn/mhook/activity/appxw/AppSetCfg$5;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    invoke-static {v0}, Lcn/mhook/activity/appxw/AppSetCfg;->-$$Nest$fgetpkg(Lcn/mhook/activity/appxw/AppSetCfg;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/appxw/AppSetCfg$5$1;->this$1:Lcn/mhook/activity/appxw/AppSetCfg$5;

    iget-object v1, v1, Lcn/mhook/activity/appxw/AppSetCfg$5;->val$tag:Ljava/lang/String;

    add-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {v0, v1, p2}, Lcn/mhook/mhook/contentprovider/appCfg;->setAppCfg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 243
    iget-object p2, p0, Lcn/mhook/activity/appxw/AppSetCfg$5$1;->this$1:Lcn/mhook/activity/appxw/AppSetCfg$5;

    iget-object p2, p2, Lcn/mhook/activity/appxw/AppSetCfg$5;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg$5$1;->this$1:Lcn/mhook/activity/appxw/AppSetCfg$5;

    iget-object v0, v0, Lcn/mhook/activity/appxw/AppSetCfg$5;->val$valueTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcn/mhook/activity/appxw/AppSetCfg$5$1;->this$1:Lcn/mhook/activity/appxw/AppSetCfg$5;

    iget-object v1, v1, Lcn/mhook/activity/appxw/AppSetCfg$5;->val$tag:Ljava/lang/String;

    invoke-static {p2, v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->-$$Nest$mrefreshLevelStatus(Lcn/mhook/activity/appxw/AppSetCfg;Landroid/widget/TextView;Ljava/lang/String;)V

    .line 244
    iget-object p2, p0, Lcn/mhook/activity/appxw/AppSetCfg$5$1;->this$1:Lcn/mhook/activity/appxw/AppSetCfg$5;

    iget-object p2, p2, Lcn/mhook/activity/appxw/AppSetCfg$5;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    const-string/jumbo v0, "\u5df2\u4fdd\u5b58\uff0c\u91cd\u542f\u76ee\u6807\u5e94\u7528\u540e\u751f\u6548"

    invoke-static {p2, v0}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 245
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
