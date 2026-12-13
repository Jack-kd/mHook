.class public interface abstract Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderer;
.super Ljava/lang/Object;
.source "ColorWheelRenderer.java"


# static fields
.field public static final GAP_PERCENTAGE:F = 0.025f


# virtual methods
.method public abstract draw()V
.end method

.method public abstract getColorCircleList()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getRenderOption()Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;
.end method

.method public abstract initWith(Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;)V
.end method
