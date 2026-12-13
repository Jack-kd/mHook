.class Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;
.super Ljava/lang/Object;
.source "RxScaleImageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ScaleAndTranslate"
.end annotation


# instance fields
.field private scale:F

.field private vTranslate:Landroid/graphics/PointF;


# direct methods
.method private constructor <init>(FLandroid/graphics/PointF;)V
    .locals 0

    .line 2879
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2880
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;->scale:F

    .line 2881
    iput-object p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;->vTranslate:Landroid/graphics/PointF;

    return-void
.end method

.method synthetic constructor <init>(FLandroid/graphics/PointF;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;)V
    .locals 0

    .line 2875
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;-><init>(FLandroid/graphics/PointF;)V

    return-void
.end method

.method static synthetic access$4700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)F
    .locals 0

    .line 2875
    iget p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;->scale:F

    return p0
.end method

.method static synthetic access$4702(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;F)F
    .locals 0

    .line 2875
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;->scale:F

    return p1
.end method

.method static synthetic access$4800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;
    .locals 0

    .line 2875
    iget-object p0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;->vTranslate:Landroid/graphics/PointF;

    return-object p0
.end method
