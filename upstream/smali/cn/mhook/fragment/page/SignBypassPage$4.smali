.class Lcn/mhook/fragment/page/SignBypassPage$4;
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

    .line 145
    iput-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$4;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 148
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$4;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetlogBuf(Lcn/mhook/fragment/page/SignBypassPage;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 149
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$4;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetoutLog(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
