.class Lcn/mhook/fragment/FeaturePageBuilder$1;
.super Ljava/lang/Object;
.source "FeaturePageBuilder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/FeaturePageBuilder;->build(Landroid/app/Activity;Landroid/view/ViewGroup;Lcn/mhook/fragment/NavEntry;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$entry:Lcn/mhook/fragment/NavEntry;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/NavEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 33
    iput-object p1, p0, Lcn/mhook/fragment/FeaturePageBuilder$1;->val$entry:Lcn/mhook/fragment/NavEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 36
    iget-object p1, p0, Lcn/mhook/fragment/FeaturePageBuilder$1;->val$entry:Lcn/mhook/fragment/NavEntry;

    iget-object p1, p1, Lcn/mhook/fragment/NavEntry;->action:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 37
    iget-object p1, p0, Lcn/mhook/fragment/FeaturePageBuilder$1;->val$entry:Lcn/mhook/fragment/NavEntry;

    iget-object p1, p1, Lcn/mhook/fragment/NavEntry;->action:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
