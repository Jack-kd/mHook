.class Lcn/mhook/fragment/page/CloudRegisterPage$2;
.super Ljava/lang/Object;
.source "CloudRegisterPage.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudRegisterPage;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/CloudRegisterPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudRegisterPage;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage$2;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    if-nez p2, :cond_0

    .line 99
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage$2;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/CloudRegisterPage;->-$$Nest$mcheckInvite(Lcn/mhook/fragment/page/CloudRegisterPage;)V

    :cond_0
    return-void
.end method
