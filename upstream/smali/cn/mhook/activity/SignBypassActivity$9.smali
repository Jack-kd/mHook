.class Lcn/mhook/activity/SignBypassActivity$9;
.super Ljava/lang/Object;
.source "SignBypassActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SignBypassActivity;->showSrpatchLevelDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/SignBypassActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SignBypassActivity;)V
    .locals 0

    .line 258
    iput-object p1, p0, Lcn/mhook/activity/SignBypassActivity$9;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 261
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity$9;->this$0:Lcn/mhook/activity/SignBypassActivity;

    add-int/lit8 p2, p2, 0x1

    invoke-static {v0, p2}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fputmodeParam(Lcn/mhook/activity/SignBypassActivity;I)V

    .line 262
    iget-object p2, p0, Lcn/mhook/activity/SignBypassActivity$9;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {p2}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$mrefreshMode(Lcn/mhook/activity/SignBypassActivity;)V

    .line 263
    iget-object p2, p0, Lcn/mhook/activity/SignBypassActivity$9;->this$0:Lcn/mhook/activity/SignBypassActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u5df2\u9009\u62e9 SR\u65b9\u6848 \u7ea7\u522b "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/mhook/activity/SignBypassActivity$9;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {v1}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$msrpatchLevelName(Lcn/mhook/activity/SignBypassActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$mlog(Lcn/mhook/activity/SignBypassActivity;Ljava/lang/String;)V

    .line 264
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 265
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity$9;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {p1}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$mshowReuseDialog(Lcn/mhook/activity/SignBypassActivity;)V

    return-void
.end method
