.class Lcn/mhook/fragment/page/XpNoticePage$2;
.super Ljava/lang/Object;
.source "XpNoticePage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/XpNoticePage;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/XpNoticePage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/XpNoticePage;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcn/mhook/fragment/page/XpNoticePage$2;->this$0:Lcn/mhook/fragment/page/XpNoticePage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 96
    iget-object p1, p0, Lcn/mhook/fragment/page/XpNoticePage$2;->this$0:Lcn/mhook/fragment/page/XpNoticePage;

    invoke-static {p1}, Lcn/mhook/fragment/page/XpNoticePage;->-$$Nest$fgetonBack(Lcn/mhook/fragment/page/XpNoticePage;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
