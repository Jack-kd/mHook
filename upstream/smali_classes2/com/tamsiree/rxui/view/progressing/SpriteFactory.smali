.class public Lcom/tamsiree/rxui/view/progressing/SpriteFactory;
.super Ljava/lang/Object;
.source "SpriteFactory.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Lcom/tamsiree/rxui/view/progressing/Style;)Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;
    .locals 1

    .line 28
    sget-object v0, Lcom/tamsiree/rxui/view/progressing/SpriteFactory$1;->$SwitchMap$com$tamsiree$rxui$view$progressing$Style:[I

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/progressing/Style;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    .line 72
    :pswitch_0
    new-instance p0, Lcom/tamsiree/rxui/view/progressing/style/MultiplePulseRing;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/style/MultiplePulseRing;-><init>()V

    return-object p0

    .line 69
    :pswitch_1
    new-instance p0, Lcom/tamsiree/rxui/view/progressing/style/PulseRing;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/style/PulseRing;-><init>()V

    return-object p0

    .line 66
    :pswitch_2
    new-instance p0, Lcom/tamsiree/rxui/view/progressing/style/MultiplePulse;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/style/MultiplePulse;-><init>()V

    return-object p0

    .line 63
    :pswitch_3
    new-instance p0, Lcom/tamsiree/rxui/view/progressing/style/RotatingCircle;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/style/RotatingCircle;-><init>()V

    return-object p0

    .line 60
    :pswitch_4
    new-instance p0, Lcom/tamsiree/rxui/view/progressing/style/FoldingCube;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/style/FoldingCube;-><init>()V

    return-object p0

    .line 57
    :pswitch_5
    new-instance p0, Lcom/tamsiree/rxui/view/progressing/style/FadingCircle;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/style/FadingCircle;-><init>()V

    return-object p0

    .line 54
    :pswitch_6
    new-instance p0, Lcom/tamsiree/rxui/view/progressing/style/CubeGrid;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/style/CubeGrid;-><init>()V

    return-object p0

    .line 51
    :pswitch_7
    new-instance p0, Lcom/tamsiree/rxui/view/progressing/style/Circle;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/style/Circle;-><init>()V

    return-object p0

    .line 48
    :pswitch_8
    new-instance p0, Lcom/tamsiree/rxui/view/progressing/style/ThreeBounce;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/style/ThreeBounce;-><init>()V

    return-object p0

    .line 45
    :pswitch_9
    new-instance p0, Lcom/tamsiree/rxui/view/progressing/style/ChasingDots;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/style/ChasingDots;-><init>()V

    return-object p0

    .line 42
    :pswitch_a
    new-instance p0, Lcom/tamsiree/rxui/view/progressing/style/Pulse;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/style/Pulse;-><init>()V

    return-object p0

    .line 39
    :pswitch_b
    new-instance p0, Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/style/WanderingCubes;-><init>()V

    return-object p0

    .line 36
    :pswitch_c
    new-instance p0, Lcom/tamsiree/rxui/view/progressing/style/Wave;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/style/Wave;-><init>()V

    return-object p0

    .line 33
    :pswitch_d
    new-instance p0, Lcom/tamsiree/rxui/view/progressing/style/DoubleBounce;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/style/DoubleBounce;-><init>()V

    return-object p0

    .line 30
    :pswitch_e
    new-instance p0, Lcom/tamsiree/rxui/view/progressing/style/RotatingPlane;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/style/RotatingPlane;-><init>()V

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
