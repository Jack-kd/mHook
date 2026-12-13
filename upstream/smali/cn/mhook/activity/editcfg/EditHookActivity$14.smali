.class Lcn/mhook/activity/editcfg/EditHookActivity$14;
.super Ljava/lang/Object;
.source "EditHookActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/editcfg/EditHookActivity;->saveCfg()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

.field final synthetic val$newKey:Ljava/lang/String;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/editcfg/EditHookActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 416
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$14;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iput-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$14;->val$pkg:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/activity/editcfg/EditHookActivity$14;->val$newKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 419
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$14;->val$pkg:Ljava/lang/String;

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$14;->val$newKey:Ljava/lang/String;

    invoke-static {p2, v0}, Lcn/mhook/mhook/contentprovider/jsonCfg;->delConfig(Ljava/lang/String;Ljava/lang/String;)V

    .line 420
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity$14;->this$0:Lcn/mhook/activity/editcfg/EditHookActivity;

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity$14;->val$pkg:Ljava/lang/String;

    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditHookActivity$14;->val$newKey:Ljava/lang/String;

    invoke-static {p2, v0, v1}, Lcn/mhook/activity/editcfg/EditHookActivity;->-$$Nest$mdoAddNewConfig(Lcn/mhook/activity/editcfg/EditHookActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 421
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
