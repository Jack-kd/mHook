.class public final synthetic Lcn/mhook/fragment/page/SignBypassPage$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcn/mhook/fragment/page/SignBypassPage;

.field public final synthetic f$1:Landroid/widget/CheckBox;


# direct methods
.method public synthetic constructor <init>(Lcn/mhook/fragment/page/SignBypassPage;Landroid/widget/CheckBox;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$$ExternalSyntheticLambda0;->f$0:Lcn/mhook/fragment/page/SignBypassPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/SignBypassPage$$ExternalSyntheticLambda0;->f$1:Landroid/widget/CheckBox;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$$ExternalSyntheticLambda0;->f$0:Lcn/mhook/fragment/page/SignBypassPage;

    iget-object v1, p0, Lcn/mhook/fragment/page/SignBypassPage$$ExternalSyntheticLambda0;->f$1:Landroid/widget/CheckBox;

    invoke-virtual {v0, v1, p1, p2}, Lcn/mhook/fragment/page/SignBypassPage;->lambda$showReuseDialog$0$cn-mhook-fragment-page-SignBypassPage(Landroid/widget/CheckBox;Landroid/content/DialogInterface;I)V

    return-void
.end method
