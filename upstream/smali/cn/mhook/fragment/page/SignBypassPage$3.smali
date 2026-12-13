.class Lcn/mhook/fragment/page/SignBypassPage$3;
.super Ljava/lang/Object;
.source "SignBypassPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SignBypassPage;->initViews()V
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

    .line 138
    iput-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$3;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 141
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$3;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetbusy(Lcn/mhook/fragment/page/SignBypassPage;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 142
    :cond_0
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$3;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mshowModeDialog(Lcn/mhook/fragment/page/SignBypassPage;)V

    return-void
.end method
