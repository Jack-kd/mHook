.class Lcn/mhook/activity/appxw/AppSetCfg$1;
.super Ljava/lang/Object;
.source "AppSetCfg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/appxw/AppSetCfg;->onCreate(Landroid/os/Bundle;)V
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

    .line 35
    iput-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$1;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 38
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg$1;->this$0:Lcn/mhook/activity/appxw/AppSetCfg;

    invoke-virtual {p1}, Lcn/mhook/activity/appxw/AppSetCfg;->finish()V

    return-void
.end method
