.class synthetic Lcom/tamsiree/rxui/view/progress/TOrangeJuice$1;
.super Ljava/lang/Object;
.source "TOrangeJuice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/progress/TOrangeJuice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$tamsiree$rxui$view$progress$TOrangeJuice$StartType:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 245
    invoke-static {}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;->values()[Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$1;->$SwitchMap$com$tamsiree$rxui$view$progress$TOrangeJuice$StartType:[I

    :try_start_0
    sget-object v1, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;->LITTLE:Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$1;->$SwitchMap$com$tamsiree$rxui$view$progress$TOrangeJuice$StartType:[I

    sget-object v1, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;->MIDDLE:Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$1;->$SwitchMap$com$tamsiree$rxui$view$progress$TOrangeJuice$StartType:[I

    sget-object v1, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;->BIG:Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    return-void
.end method
