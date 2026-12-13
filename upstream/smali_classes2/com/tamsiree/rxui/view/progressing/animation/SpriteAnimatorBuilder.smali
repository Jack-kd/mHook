.class public Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;
.super Ljava/lang/Object;
.source "SpriteAnimatorBuilder.java"


# instance fields
.field private duration:J

.field private interpolator:Landroid/view/animation/Interpolator;

.field private propertyValuesHolders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/animation/PropertyValuesHolder;",
            ">;"
        }
    .end annotation
.end field

.field private repeatCount:I

.field private sprite:Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;


# direct methods
.method public constructor <init>(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)V
    .locals 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->propertyValuesHolders:Ljava/util/List;

    const/4 v0, -0x1

    .line 25
    iput v0, p0, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->repeatCount:I

    const-wide/16 v0, 0x7d0

    .line 26
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->duration:J

    .line 29
    iput-object p1, p0, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->sprite:Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    return-void
.end method

.method private ensurePair(II)V
    .locals 2

    if-ne p1, p2, :cond_0

    return-void

    .line 122
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 123
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    .line 126
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 127
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 122
    const-string p2, "The fractions.length must equal values.length, fraction.length[%d], values.length[%d]"

    invoke-static {v1, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private holder([FLandroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;
    .locals 4

    .line 93
    array-length v0, p1

    array-length v1, p3

    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->ensurePair(II)V

    .line 94
    array-length v0, p1

    new-array v0, v0, [Landroid/animation/Keyframe;

    const/4 v1, 0x0

    .line 95
    :goto_0
    array-length v2, p3

    if-ge v1, v2, :cond_0

    .line 96
    aget v2, p1, v1

    aget v3, p3, v1

    invoke-static {v2, v3}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 99
    :cond_0
    invoke-static {p2, v0}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Landroid/util/Property;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object p1

    .line 102
    iget-object p2, p0, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->propertyValuesHolders:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p1
.end method

.method private holder([FLandroid/util/Property;[I)Landroid/animation/PropertyValuesHolder;
    .locals 4

    .line 107
    array-length v0, p1

    array-length v1, p3

    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->ensurePair(II)V

    .line 108
    array-length v0, p1

    new-array v0, v0, [Landroid/animation/Keyframe;

    const/4 v1, 0x0

    .line 109
    :goto_0
    array-length v2, p3

    if-ge v1, v2, :cond_0

    .line 110
    aget v2, p1, v1

    aget v3, p3, v1

    invoke-static {v2, v3}, Landroid/animation/Keyframe;->ofInt(FI)Landroid/animation/Keyframe;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 113
    :cond_0
    invoke-static {p2, v0}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Landroid/util/Property;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object p1

    .line 116
    iget-object p2, p0, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->propertyValuesHolders:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p1
.end method


# virtual methods
.method public varargs alpha([F[I)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;
    .locals 1

    .line 38
    sget-object v0, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->ALPHA:Landroid/util/Property;

    invoke-direct {p0, p1, v0, p2}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->holder([FLandroid/util/Property;[I)Landroid/animation/PropertyValuesHolder;

    return-object p0
.end method

.method public build()Landroid/animation/ObjectAnimator;
    .locals 3

    .line 158
    iget-object v0, p0, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->propertyValuesHolders:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Landroid/animation/PropertyValuesHolder;

    .line 159
    iget-object v1, p0, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->sprite:Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->propertyValuesHolders:Ljava/util/List;

    .line 160
    invoke-interface {v2, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/animation/PropertyValuesHolder;

    .line 159
    invoke-static {v1, v0}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 161
    iget-wide v1, p0, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->duration:J

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 162
    iget v1, p0, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->repeatCount:I

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 163
    iget-object v1, p0, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->interpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-object v0
.end method

.method public duration(J)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;
    .locals 0

    .line 146
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->duration:J

    return-object p0
.end method

.method public varargs easeInOut([F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;
    .locals 0

    .line 138
    invoke-static {p1}, Lcom/tamsiree/rxui/view/progressing/animation/interpolator/KeyFrameInterpolator;->easeInOut([F)Lcom/tamsiree/rxui/view/progressing/animation/interpolator/KeyFrameInterpolator;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->interpolator(Landroid/view/animation/Interpolator;)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;

    return-object p0
.end method

.method public interpolator(Landroid/view/animation/Interpolator;)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;
    .locals 0

    .line 133
    iput-object p1, p0, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->interpolator:Landroid/view/animation/Interpolator;

    return-object p0
.end method

.method public repeatCount(I)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;
    .locals 0

    .line 152
    iput p1, p0, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->repeatCount:I

    return-object p0
.end method

.method public varargs rotate([F[I)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;
    .locals 1

    .line 78
    sget-object v0, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->ROTATE:Landroid/util/Property;

    invoke-direct {p0, p1, v0, p2}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->holder([FLandroid/util/Property;[I)Landroid/animation/PropertyValuesHolder;

    return-object p0
.end method

.method public varargs rotateX([F[I)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;
    .locals 1

    .line 54
    sget-object v0, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->ROTATE_X:Landroid/util/Property;

    invoke-direct {p0, p1, v0, p2}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->holder([FLandroid/util/Property;[I)Landroid/animation/PropertyValuesHolder;

    return-object p0
.end method

.method public varargs rotateY([F[I)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;
    .locals 1

    .line 59
    sget-object v0, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->ROTATE_Y:Landroid/util/Property;

    invoke-direct {p0, p1, v0, p2}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->holder([FLandroid/util/Property;[I)Landroid/animation/PropertyValuesHolder;

    return-object p0
.end method

.method public varargs scale([F[F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;
    .locals 1

    .line 33
    sget-object v0, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->SCALE:Landroid/util/Property;

    invoke-direct {p0, p1, v0, p2}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->holder([FLandroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    return-object p0
.end method

.method public varargs scaleX([F[F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;
    .locals 1

    .line 44
    sget-object v0, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->SCALE:Landroid/util/Property;

    invoke-direct {p0, p1, v0, p2}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->holder([FLandroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    return-object p0
.end method

.method public varargs scaleY([F[F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;
    .locals 1

    .line 49
    sget-object v0, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->SCALE_Y:Landroid/util/Property;

    invoke-direct {p0, p1, v0, p2}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->holder([FLandroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    return-object p0
.end method

.method public varargs translateX([F[I)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;
    .locals 1

    .line 65
    sget-object v0, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->TRANSLATE_X:Landroid/util/Property;

    invoke-direct {p0, p1, v0, p2}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->holder([FLandroid/util/Property;[I)Landroid/animation/PropertyValuesHolder;

    return-object p0
.end method

.method public varargs translateXPercentage([F[F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;
    .locals 1

    .line 83
    sget-object v0, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->TRANSLATE_X_PERCENTAGE:Landroid/util/Property;

    invoke-direct {p0, p1, v0, p2}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->holder([FLandroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    return-object p0
.end method

.method public varargs translateY([F[I)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;
    .locals 1

    .line 72
    sget-object v0, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->TRANSLATE_Y:Landroid/util/Property;

    invoke-direct {p0, p1, v0, p2}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->holder([FLandroid/util/Property;[I)Landroid/animation/PropertyValuesHolder;

    return-object p0
.end method

.method public varargs translateYPercentage([F[F)Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;
    .locals 1

    .line 88
    sget-object v0, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->TRANSLATE_Y_PERCENTAGE:Landroid/util/Property;

    invoke-direct {p0, p1, v0, p2}, Lcom/tamsiree/rxui/view/progressing/animation/SpriteAnimatorBuilder;->holder([FLandroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    return-object p0
.end method
