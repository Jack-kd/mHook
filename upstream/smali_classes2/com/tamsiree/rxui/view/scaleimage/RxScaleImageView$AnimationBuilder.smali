.class public final Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;
.super Ljava/lang/Object;
.source "RxScaleImageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "AnimationBuilder"
.end annotation


# instance fields
.field private duration:J

.field private easing:I

.field private interruptible:Z

.field private listener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;

.field private origin:I

.field private panLimited:Z

.field private final targetSCenter:Landroid/graphics/PointF;

.field private final targetScale:F

.field final synthetic this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

.field private final vFocus:Landroid/graphics/PointF;


# direct methods
.method private constructor <init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;F)V
    .locals 2

    .line 2972
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x1f4

    .line 2959
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->duration:J

    const/4 v0, 0x2

    .line 2960
    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->easing:I

    const/4 v0, 0x1

    .line 2961
    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->origin:I

    .line 2962
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->interruptible:Z

    .line 2963
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->panLimited:Z

    .line 2973
    iput p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->targetScale:F

    .line 2974
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getCenter()Landroid/graphics/PointF;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->targetSCenter:Landroid/graphics/PointF;

    const/4 p1, 0x0

    .line 2975
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->vFocus:Landroid/graphics/PointF;

    return-void
.end method

.method private constructor <init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;FLandroid/graphics/PointF;)V
    .locals 2

    .line 2978
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x1f4

    .line 2959
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->duration:J

    const/4 p1, 0x2

    .line 2960
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->easing:I

    const/4 p1, 0x1

    .line 2961
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->origin:I

    .line 2962
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->interruptible:Z

    .line 2963
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->panLimited:Z

    .line 2979
    iput p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->targetScale:F

    .line 2980
    iput-object p3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->targetSCenter:Landroid/graphics/PointF;

    const/4 p1, 0x0

    .line 2981
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->vFocus:Landroid/graphics/PointF;

    return-void
.end method

.method private constructor <init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;FLandroid/graphics/PointF;Landroid/graphics/PointF;)V
    .locals 2

    .line 2984
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x1f4

    .line 2959
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->duration:J

    const/4 p1, 0x2

    .line 2960
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->easing:I

    const/4 p1, 0x1

    .line 2961
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->origin:I

    .line 2962
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->interruptible:Z

    .line 2963
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->panLimited:Z

    .line 2985
    iput p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->targetScale:F

    .line 2986
    iput-object p3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->targetSCenter:Landroid/graphics/PointF;

    .line 2987
    iput-object p4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->vFocus:Landroid/graphics/PointF;

    return-void
.end method

.method synthetic constructor <init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;FLandroid/graphics/PointF;Landroid/graphics/PointF;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;)V
    .locals 0

    .line 2954
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;FLandroid/graphics/PointF;Landroid/graphics/PointF;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;FLandroid/graphics/PointF;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;)V
    .locals 0

    .line 2954
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;FLandroid/graphics/PointF;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;FLcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;)V
    .locals 0

    .line 2954
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;F)V

    return-void
.end method

.method private constructor <init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/PointF;)V
    .locals 2

    .line 2966
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x1f4

    .line 2959
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->duration:J

    const/4 v0, 0x2

    .line 2960
    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->easing:I

    const/4 v0, 0x1

    .line 2961
    iput v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->origin:I

    .line 2962
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->interruptible:Z

    .line 2963
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->panLimited:Z

    .line 2967
    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$1000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->targetScale:F

    .line 2968
    iput-object p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->targetSCenter:Landroid/graphics/PointF;

    const/4 p1, 0x0

    .line 2969
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->vFocus:Landroid/graphics/PointF;

    return-void
.end method

.method synthetic constructor <init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/PointF;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;)V
    .locals 0

    .line 2954
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/PointF;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;Z)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;
    .locals 0

    .line 2954
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->withPanLimited(Z)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;I)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;
    .locals 0

    .line 2954
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->withOrigin(I)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;

    move-result-object p0

    return-object p0
.end method

.method private withOrigin(I)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;
    .locals 0

    .line 3052
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->origin:I

    return-object p0
.end method

.method private withPanLimited(Z)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;
    .locals 0

    .line 3044
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->panLimited:Z

    return-object p0
.end method


# virtual methods
.method public start()V
    .locals 9

    .line 3060
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v0

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$2800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3062
    :try_start_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v0

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$2800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;->onInterruptedByNewAnim()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 3064
    invoke-static {}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$5500()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Error thrown by animation listener"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3068
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingLeft()I

    move-result v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    .line 3069
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingTop()I

    move-result v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-virtual {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-virtual {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getPaddingTop()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    .line 3070
    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    iget v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->targetScale:F

    invoke-static {v2, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;F)F

    move-result v2

    .line 3071
    iget-boolean v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->panLimited:Z

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    iget-object v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->targetSCenter:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    iget-object v5, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->targetSCenter:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    new-instance v6, Landroid/graphics/PointF;

    invoke-direct {v6}, Landroid/graphics/PointF;-><init>()V

    invoke-static {v3, v4, v5, v2, v6}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6600(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;FFFLandroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v3

    goto :goto_1

    :cond_1
    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->targetSCenter:Landroid/graphics/PointF;

    .line 3072
    :goto_1
    iget-object v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    new-instance v5, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;)V

    invoke-static {v4, v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6402(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    .line 3073
    iget-object v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v4

    iget-object v5, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$1000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)F

    move-result v5

    invoke-static {v4, v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3402(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;F)F

    .line 3074
    iget-object v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v4

    invoke-static {v4, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3502(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;F)F

    .line 3075
    iget-object v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {v4, v7, v8}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3102(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;J)J

    .line 3076
    iget-object v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$4502(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 3077
    iget-object v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v4

    iget-object v5, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-virtual {v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getCenter()Landroid/graphics/PointF;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$4402(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 3078
    iget-object v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3802(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 3079
    iget-object v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v4

    iget-object v5, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-virtual {v5, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->sourceToViewCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3602(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 3080
    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v3

    new-instance v4, Landroid/graphics/PointF;

    int-to-float v0, v0

    int-to-float v1, v1

    invoke-direct {v4, v0, v1}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-static {v3, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3702(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 3084
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v0

    iget-wide v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->duration:J

    invoke-static {v0, v3, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3202(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;J)J

    .line 3085
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v0

    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->interruptible:Z

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$2702(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;Z)Z

    .line 3086
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v0

    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->easing:I

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3302(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;I)I

    .line 3087
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v0

    iget v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->origin:I

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3902(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;I)I

    .line 3088
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v0, v3, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3102(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;J)J

    .line 3089
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->listener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$2802(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;

    .line 3091
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->vFocus:Landroid/graphics/PointF;

    if-eqz v0, :cond_2

    .line 3093
    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v1

    invoke-static {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$4400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v1

    iget v1, v1, Landroid/graphics/PointF;->x:F

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    .line 3094
    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->vFocus:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v3

    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$4400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;)Landroid/graphics/PointF;

    move-result-object v3

    iget v3, v3, Landroid/graphics/PointF;->y:F

    mul-float/2addr v3, v2

    sub-float/2addr v1, v3

    .line 3095
    new-instance v3, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;

    new-instance v4, Landroid/graphics/PointF;

    invoke-direct {v4, v0, v1}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-direct {v3, v2, v4, v6}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;-><init>(FLandroid/graphics/PointF;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;)V

    .line 3097
    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    const/4 v4, 0x1

    invoke-static {v2, v4, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;ZLcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)V

    .line 3099
    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;

    move-result-object v2

    new-instance v4, Landroid/graphics/PointF;

    iget-object v5, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->vFocus:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->x:F

    .line 3100
    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;->access$4800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;

    move-result-object v6

    iget v6, v6, Landroid/graphics/PointF;->x:F

    sub-float/2addr v6, v0

    add-float/2addr v5, v6

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->vFocus:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    .line 3101
    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;->access$4800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$ScaleAndTranslate;)Landroid/graphics/PointF;

    move-result-object v3

    iget v3, v3, Landroid/graphics/PointF;->y:F

    sub-float/2addr v3, v1

    add-float/2addr v0, v3

    invoke-direct {v4, v5, v0}, Landroid/graphics/PointF;-><init>(FF)V

    .line 3099
    invoke-static {v2, v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;->access$3702(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$Anim;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 3104
    :cond_2
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->invalidate()V

    return-void
.end method

.method public withDuration(J)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;
    .locals 0

    .line 2997
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->duration:J

    return-object p0
.end method

.method public withEasing(I)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;
    .locals 3

    .line 3019
    invoke-static {}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$6300()Ljava/util/List;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3022
    iput p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->easing:I

    return-object p0

    .line 3020
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown easing type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public withInterruptible(Z)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;
    .locals 0

    .line 3008
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->interruptible:Z

    return-object p0
.end method

.method public withOnAnimationEventListener(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;
    .locals 0

    .line 3033
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->listener:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$OnAnimationEventListener;

    return-object p0
.end method
