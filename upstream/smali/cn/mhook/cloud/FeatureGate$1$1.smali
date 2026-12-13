.class Lcn/mhook/cloud/FeatureGate$1$1;
.super Ljava/lang/Object;
.source "FeatureGate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/cloud/FeatureGate$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/cloud/FeatureGate$1;

.field final synthetic val$changed:Z


# direct methods
.method constructor <init>(Lcn/mhook/cloud/FeatureGate$1;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 348
    iput-object p1, p0, Lcn/mhook/cloud/FeatureGate$1$1;->this$0:Lcn/mhook/cloud/FeatureGate$1;

    iput-boolean p2, p0, Lcn/mhook/cloud/FeatureGate$1$1;->val$changed:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 351
    iget-boolean v0, p0, Lcn/mhook/cloud/FeatureGate$1$1;->val$changed:Z

    if-eqz v0, :cond_0

    .line 352
    invoke-static {}, Lcn/mhook/cloud/FeatureGate;->-$$Nest$sfgetversion()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcn/mhook/cloud/FeatureGate;->-$$Nest$sfputversion(I)V

    .line 354
    :cond_0
    iget-object v0, p0, Lcn/mhook/cloud/FeatureGate$1$1;->this$0:Lcn/mhook/cloud/FeatureGate$1;

    iget-object v0, v0, Lcn/mhook/cloud/FeatureGate$1;->val$done:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
