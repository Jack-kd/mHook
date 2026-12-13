.class Lcn/mhook/activity/appxw/AppSetCfg$5;
.super Ljava/lang/Object;
.source "AppSetCfg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/appxw/AppSetCfg;->addLevelRow(Ljava/lang/String;Ljava/lang/String;)V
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

    .line 228
    iput-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$5;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    iput-object p2, p0, Lcn/mhook/activity/appxw/AppSetCfg$5;->val$tag:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/activity/appxw/AppSetCfg$5;->val$name:Ljava/lang/String;

    iput-object p4, p0, Lcn/mhook/activity/appxw/AppSetCfg$5;->val$valueTv:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    const/4 p1, 0x4

    .line 231
    new-array p1, p1, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "Lv.1 PMS Hook(\u4ec5\u672c\u5e94\u7528)"

    aput-object v1, p1, v0

    const-string v0, "Lv.2 + \u5168\u90e8\u5305/Archive"

    const/4 v1, 0x1

    aput-object v0, p1, v1

    const/4 v0, 0x2

    const-string v2, "Lv.3 + SigningInfo/\u5b89\u88c5\u8005"

    aput-object v2, p1, v0

    const/4 v0, 0x3

    const-string v2, "Lv.4 + \u4e00\u81f4\u6027\u515c\u5e95"

    aput-object v2, p1, v0

    .line 236
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg$5;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    iget-object v2, p0, Lcn/mhook/activity/appxw/AppSetCfg$5;->val$tag:Ljava/lang/String;

    invoke-static {v0, v2}, Lcn/mhook/activity/appxw/AppSetCfg;->-$$Nest$mgetLevelCfg(Lcn/mhook/activity/appxw/AppSetCfg;Ljava/lang/String;)I

    move-result v0

    sub-int/2addr v0, v1

    .line 237
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcn/mhook/activity/appxw/AppSetCfg$5;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcn/mhook/activity/appxw/AppSetCfg$5;->val$name:Ljava/lang/String;

    .line 238
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/appxw/AppSetCfg$5$1;

    invoke-direct {v2, p0}, Lcn/mhook/activity/appxw/AppSetCfg$5$1;-><init>(Lcn/mhook/activity/appxw/AppSetCfg$5;)V

    .line 239
    invoke-virtual {v1, p1, v0, v2}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string/jumbo v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    .line 248
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 249
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
