.class Lcn/mhook/activity/appxw/AppSetCfg$9;
.super Ljava/lang/Object;
.source "AppSetCfg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$list:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcn/mhook/activity/appxw/AppSetCfg;Lcom/alibaba/fastjson/JSONArray;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 398
    iput-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$9;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    iput-object p2, p0, Lcn/mhook/activity/appxw/AppSetCfg$9;->val$data:Lcom/alibaba/fastjson/JSONArray;

    iput-object p3, p0, Lcn/mhook/activity/appxw/AppSetCfg$9;->val$list:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 401
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$9;->val$data:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->clear()V

    .line 402
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$9;->val$list:Landroid/widget/TextView;

    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg$9;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    iget-object v1, p0, Lcn/mhook/activity/appxw/AppSetCfg$9;->val$data:Lcom/alibaba/fastjson/JSONArray;

    invoke-static {v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->-$$Nest$mformatProbeList(Lcn/mhook/activity/appxw/AppSetCfg;Lcom/alibaba/fastjson/JSONArray;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
