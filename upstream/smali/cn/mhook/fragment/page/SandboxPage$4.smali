.class Lcn/mhook/fragment/page/SandboxPage$4;
.super Ljava/lang/Object;
.source "SandboxPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SandboxPage;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/SandboxPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SandboxPage;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcn/mhook/fragment/page/SandboxPage$4;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 147
    iget-object p1, p0, Lcn/mhook/fragment/page/SandboxPage$4;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetbusy(Lcn/mhook/fragment/page/SandboxPage;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 148
    :cond_0
    iget-object p1, p0, Lcn/mhook/fragment/page/SandboxPage$4;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mchooseInstalledApp(Lcn/mhook/fragment/page/SandboxPage;)V

    return-void
.end method
