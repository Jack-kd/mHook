.class Lcn/mhook/activity/appxw/AppSetCfg$10;
.super Ljava/lang/Object;
.source "AppSetCfg.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/appxw/AppSetCfg;->showMethodReturnDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/appxw/AppSetCfg;

.field final synthetic val$data:Lcom/alibaba/fastjson/JSONArray;


# direct methods
.method constructor <init>(Lcn/mhook/activity/appxw/AppSetCfg;Lcom/alibaba/fastjson/JSONArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 411
    iput-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$10;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    iput-object p2, p0, Lcn/mhook/activity/appxw/AppSetCfg$10;->val$data:Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 414
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$10;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    invoke-static {p1}, Lcn/mhook/activity/appxw/AppSetCfg;->-$$Nest$fgetpkg(Lcn/mhook/activity/appxw/AppSetCfg;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "methodReturn"

    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg$10;->val$data:Lcom/alibaba/fastjson/JSONArray;

    invoke-static {p1, p2, v0}, Lcn/mhook/mhook/contentprovider/appCfg;->setAppCfg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 415
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$10;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    invoke-static {p1}, Lcn/mhook/activity/appxw/AppSetCfg;->-$$Nest$mrefreshProbeDetail(Lcn/mhook/activity/appxw/AppSetCfg;)V

    .line 416
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$10;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    const-string/jumbo p2, "\u5df2\u4fdd\u5b58\uff0c\u91cd\u542f\u76ee\u6807\u5e94\u7528\u540e\u751f\u6548"

    invoke-static {p1, p2}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
