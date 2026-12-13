.class Lcn/mhook/fragment/page/SignBypassPage$8;
.super Ljava/lang/Object;
.source "SignBypassPage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SignBypassPage;->showSrpatchLevelDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/SignBypassPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SignBypassPage;)V
    .locals 0

    .line 270
    iput-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$8;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 273
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$8;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    add-int/lit8 p2, p2, 0x1

    invoke-static {v0, p2}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fputmodeParam(Lcn/mhook/fragment/page/SignBypassPage;I)V

    .line 274
    iget-object p2, p0, Lcn/mhook/fragment/page/SignBypassPage$8;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p2}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mrefreshMode(Lcn/mhook/fragment/page/SignBypassPage;)V

    .line 275
    iget-object p2, p0, Lcn/mhook/fragment/page/SignBypassPage$8;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u5df2\u9009\u62e9 SR\u65b9\u6848 \u7ea7\u522b "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$8;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$msrpatchLevelName(Lcn/mhook/fragment/page/SignBypassPage;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    .line 276
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 277
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$8;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mshowReuseDialog(Lcn/mhook/fragment/page/SignBypassPage;)V

    return-void
.end method
