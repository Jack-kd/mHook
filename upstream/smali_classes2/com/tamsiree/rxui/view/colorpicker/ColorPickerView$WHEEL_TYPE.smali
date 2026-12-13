.class public final enum Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;
.super Ljava/lang/Enum;
.source "ColorPickerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "WHEEL_TYPE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

.field public static final enum CIRCLE:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

.field public static final enum FLOWER:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 587
    new-instance v0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

    const-string v1, "FLOWER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;->FLOWER:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

    .line 589
    new-instance v1, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

    const-string v2, "CIRCLE"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;->CIRCLE:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

    .line 585
    filled-new-array {v0, v1}, [Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

    move-result-object v0

    sput-object v0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;->$VALUES:[Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 585
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static indexOf(I)Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;
    .locals 1

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    .line 598
    sget-object p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;->FLOWER:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

    return-object p0

    .line 596
    :cond_0
    sget-object p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;->CIRCLE:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

    return-object p0

    .line 594
    :cond_1
    sget-object p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;->FLOWER:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;
    .locals 1

    .line 585
    const-class v0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

    return-object p0
.end method

.method public static values()[Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;
    .locals 1

    .line 585
    sget-object v0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;->$VALUES:[Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

    invoke-virtual {v0}, [Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView$WHEEL_TYPE;

    return-object v0
.end method
