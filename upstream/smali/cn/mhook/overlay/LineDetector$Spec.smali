.class public Lcn/mhook/overlay/LineDetector$Spec;
.super Ljava/lang/Object;
.source "LineDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/overlay/LineDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Spec"
.end annotation


# instance fields
.field public balls:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/mhook/overlay/LineDetector$Ball;",
            ">;"
        }
    .end annotation
.end field

.field public cue:Lcn/mhook/overlay/LineDetector$Ball;

.field public cueLine:[F

.field public cueLineDetected:Z

.field public ghostR:F

.field public ghostX:F

.field public ghostY:F

.field public target:Lcn/mhook/overlay/LineDetector$Ball;

.field public targetLine:[F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x40800000    # -1.0f

    .line 75
    iput v0, p0, Lcn/mhook/overlay/LineDetector$Spec;->ghostX:F

    iput v0, p0, Lcn/mhook/overlay/LineDetector$Spec;->ghostY:F

    return-void
.end method


# virtual methods
.method public ok()Z
    .locals 1

    .line 82
    iget-object v0, p0, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcn/mhook/overlay/LineDetector$Spec;->targetLine:[F

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
