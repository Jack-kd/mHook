.class Lcn/mhook/activity/appxw/AppSetCfg$3;
.super Ljava/lang/Object;
.source "AppSetCfg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/appxw/AppSetCfg;->addToggleRow(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/appxw/AppSetCfg;

.field final synthetic val$tag:Ljava/lang/String;

.field final synthetic val$valueTv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcn/mhook/activity/appxw/AppSetCfg;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 154
    iput-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$3;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    iput-object p2, p0, Lcn/mhook/activity/appxw/AppSetCfg$3;->val$tag:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/activity/appxw/AppSetCfg$3;->val$valueTv:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 157
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$3;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg$3;->val$tag:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->getEnable(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    .line 158
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg$3;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    invoke-static {v0}, Lcn/mhook/activity/appxw/AppSetCfg;->-$$Nest$fgetpkg(Lcn/mhook/activity/appxw/AppSetCfg;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/appxw/AppSetCfg$3;->val$tag:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcn/mhook/mhook/contentprovider/appCfg;->setAppCfg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 159
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$3;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg$3;->val$valueTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcn/mhook/activity/appxw/AppSetCfg$3;->val$tag:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->-$$Nest$mrefreshStatus(Lcn/mhook/activity/appxw/AppSetCfg;Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method
