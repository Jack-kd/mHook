.class Lcn/mhook/activity/appxw/AppSetCfg$2;
.super Ljava/lang/Object;
.source "AppSetCfg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/appxw/AppSetCfg;->addAppRow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/appxw/AppSetCfg;


# direct methods
.method constructor <init>(Lcn/mhook/activity/appxw/AppSetCfg;)V
    .locals 0

    .line 133
    iput-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$2;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 136
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$2;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    invoke-static {p1}, Lcn/mhook/activity/appxw/AppSetCfg;->-$$Nest$fgetpkg(Lcn/mhook/activity/appxw/AppSetCfg;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/tamsiree/rxkit/RxAppTool;->isInstallApp(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 137
    new-instance p1, Lcn/mhook/floatprint/FloatActivity;

    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg$2;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    invoke-direct {p1, v0, v0}, Lcn/mhook/floatprint/FloatActivity;-><init>(Landroid/app/Activity;Landroid/content/Context;)V

    .line 138
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$2;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    invoke-static {p1}, Lcom/lzf/easyfloat/permission/PermissionUtils;->checkPermission(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 139
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$2;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    invoke-static {p1}, Lcn/mhook/activity/appxw/AppSetCfg;->-$$Nest$fgetpkg(Lcn/mhook/activity/appxw/AppSetCfg;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/tamsiree/rxkit/RxAppTool;->launchApp(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    return-void

    .line 142
    :cond_1
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$2;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    const-string/jumbo v0, "\u672a\u5b89\u88c5\u8be5\u5e94\u7528"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
