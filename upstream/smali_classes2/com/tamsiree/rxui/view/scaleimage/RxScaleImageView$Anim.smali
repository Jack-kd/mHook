.class Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;
.super Ljava/lang/Object;
.source "RxScaleImageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Anim"
.end annotation


# instance fields
.field private duration:J

.field private easing:I

.field private interruptible:Z

.field private listener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;

.field private origin:I

.field private sCenterEnd:Landroid/graphics/PointF;

.field private sCenterEndRequested:Landroid/graphics/PointF;

.field private sCenterStart:Landroid/graphics/PointF;

.field private scaleEnd:F

.field private scaleStart:F

.field private time:J

.field private vFocusEnd:Landroid/graphics/PointF;

.field private vFocusStart:Landroid/graphics/PointF;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 2844
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x1f4

    .line 2861
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->duration:J

    const/4 v0, 0x1

    .line 2863
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->interruptible:Z

    const/4 v1, 0x2

    .line 2865
    iput v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->easing:I

    .line 2867
    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->origin:I

    .line 2869
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->time:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;)V
    .locals 0

    .line 2844
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;-><init>()V

    return-void
.end method

.method static synthetic access$2700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Z
    .locals 0

    .line 2844
    iget-boolean p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->interruptible:Z

    return p0
.end method

.method static synthetic access$2702(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;Z)Z
    .locals 0

    .line 2844
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->interruptible:Z

    return p1
.end method

.method static synthetic access$2800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;
    .locals 0

    .line 2844
    iget-object p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->listener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;

    return-object p0
.end method

.method static synthetic access$2802(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;
    .locals 0

    .line 2844
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->listener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;

    return-object p1
.end method

.method static synthetic access$3100(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)J
    .locals 2

    .line 2844
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->time:J

    return-wide v0
.end method

.method static synthetic access$3102(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;J)J
    .locals 0

    .line 2844
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->time:J

    return-wide p1
.end method

.method static synthetic access$3200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)J
    .locals 2

    .line 2844
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->duration:J

    return-wide v0
.end method

.method static synthetic access$3202(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;J)J
    .locals 0

    .line 2844
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->duration:J

    return-wide p1
.end method

.method static synthetic access$3300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)I
    .locals 0

    .line 2844
    iget p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->easing:I

    return p0
.end method

.method static synthetic access$3302(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;I)I
    .locals 0

    .line 2844
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->easing:I

    return p1
.end method

.method static synthetic access$3400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)F
    .locals 0

    .line 2844
    iget p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->scaleStart:F

    return p0
.end method

.method static synthetic access$3402(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;F)F
    .locals 0

    .line 2844
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->scaleStart:F

    return p1
.end method

.method static synthetic access$3500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)F
    .locals 0

    .line 2844
    iget p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->scaleEnd:F

    return p0
.end method

.method static synthetic access$3502(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;F)F
    .locals 0

    .line 2844
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->scaleEnd:F

    return p1
.end method

.method static synthetic access$3600(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Landroid/graphics/PointF;
    .locals 0

    .line 2844
    iget-object p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->vFocusStart:Landroid/graphics/PointF;

    return-object p0
.end method

.method static synthetic access$3602(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 0

    .line 2844
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->vFocusStart:Landroid/graphics/PointF;

    return-object p1
.end method

.method static synthetic access$3700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Landroid/graphics/PointF;
    .locals 0

    .line 2844
    iget-object p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->vFocusEnd:Landroid/graphics/PointF;

    return-object p0
.end method

.method static synthetic access$3702(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 0

    .line 2844
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->vFocusEnd:Landroid/graphics/PointF;

    return-object p1
.end method

.method static synthetic access$3800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Landroid/graphics/PointF;
    .locals 0

    .line 2844
    iget-object p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->sCenterEnd:Landroid/graphics/PointF;

    return-object p0
.end method

.method static synthetic access$3802(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 0

    .line 2844
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->sCenterEnd:Landroid/graphics/PointF;

    return-object p1
.end method

.method static synthetic access$3900(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)I
    .locals 0

    .line 2844
    iget p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->origin:I

    return p0
.end method

.method static synthetic access$3902(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;I)I
    .locals 0

    .line 2844
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->origin:I

    return p1
.end method

.method static synthetic access$4400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Landroid/graphics/PointF;
    .locals 0

    .line 2844
    iget-object p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->sCenterStart:Landroid/graphics/PointF;

    return-object p0
.end method

.method static synthetic access$4402(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 0

    .line 2844
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->sCenterStart:Landroid/graphics/PointF;

    return-object p1
.end method

.method static synthetic access$4500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Landroid/graphics/PointF;
    .locals 0

    .line 2844
    iget-object p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->sCenterEndRequested:Landroid/graphics/PointF;

    return-object p0
.end method

.method static synthetic access$4502(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 0

    .line 2844
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->sCenterEndRequested:Landroid/graphics/PointF;

    return-object p1
.end method
