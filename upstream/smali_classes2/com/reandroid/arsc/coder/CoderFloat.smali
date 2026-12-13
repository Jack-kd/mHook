.class public Lcom/reandroid/arsc/coder/CoderFloat;
.super Lcom/reandroid/arsc/coder/Coder;
.source "CoderFloat.java"


# static fields
.field public static final INS:Lcom/reandroid/arsc/coder/CoderFloat;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 46
    new-instance v0, Lcom/reandroid/arsc/coder/CoderFloat;

    invoke-direct {v0}, Lcom/reandroid/arsc/coder/CoderFloat;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/coder/CoderFloat;->INS:Lcom/reandroid/arsc/coder/CoderFloat;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/reandroid/arsc/coder/Coder;-><init>()V

    return-void
.end method


# virtual methods
.method canStartWith(C)Z
    .locals 0

    .line 43
    invoke-static {p1}, Lcom/reandroid/arsc/coder/CoderFloat;->isNumberStart(C)Z

    move-result p1

    return p1
.end method

.method public decode(I)Ljava/lang/String;
    .locals 0

    .line 35
    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 2

    const/16 v0, 0x2e

    .line 23
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    return-object v1

    .line 27
    :cond_0
    invoke-static {p1}, Lcom/reandroid/arsc/coder/CoderFloat;->parseFloat(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    if-nez p1, :cond_1

    return-object v1

    .line 31
    :cond_1
    new-instance v0, Lcom/reandroid/arsc/coder/EncodeResult;

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->FLOAT:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p1

    invoke-direct {v0, v1, p1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object v0
.end method

.method public getValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 1

    .line 39
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->FLOAT:Lcom/reandroid/arsc/value/ValueType;

    return-object v0
.end method
