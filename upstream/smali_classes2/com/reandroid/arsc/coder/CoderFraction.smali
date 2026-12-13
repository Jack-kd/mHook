.class public Lcom/reandroid/arsc/coder/CoderFraction;
.super Lcom/reandroid/arsc/coder/CoderComplexData;
.source "CoderFraction.java"


# static fields
.field public static final INS:Lcom/reandroid/arsc/coder/CoderFraction;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 53
    new-instance v0, Lcom/reandroid/arsc/coder/CoderFraction;

    invoke-direct {v0}, Lcom/reandroid/arsc/coder/CoderFraction;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/coder/CoderFraction;->INS:Lcom/reandroid/arsc/coder/CoderFraction;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/reandroid/arsc/coder/CoderComplexData;-><init>()V

    return-void
.end method


# virtual methods
.method public decode(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 46
    invoke-static {v0, p1}, Lcom/reandroid/arsc/coder/ComplexUtil;->decodeComplex(ZI)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 4

    const/16 v0, 0x25

    .line 24
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    return-object v1

    .line 28
    :cond_0
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/coder/CoderFraction;->parseUnit(Ljava/lang/String;)Lcom/reandroid/arsc/coder/ComplexUnit;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    .line 32
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0}, Lcom/reandroid/arsc/coder/ComplexUnit;->getSymbol()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v2, v3

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 33
    invoke-static {p1}, Lcom/reandroid/arsc/coder/CoderFraction;->parseFloat(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    if-nez p1, :cond_2

    return-object v1

    .line 37
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {p1, v0}, Lcom/reandroid/arsc/coder/ComplexUtil;->encodeComplex(FLcom/reandroid/arsc/coder/ComplexUnit;)I

    move-result p1

    .line 38
    new-instance v1, Lcom/reandroid/arsc/coder/EncodeResult;

    invoke-virtual {v0}, Lcom/reandroid/arsc/coder/ComplexUnit;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    invoke-direct {v1, v0, p1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object v1
.end method

.method public getValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 1

    .line 50
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->FRACTION:Lcom/reandroid/arsc/value/ValueType;

    return-object v0
.end method

.method parseUnit(Ljava/lang/String;)Lcom/reandroid/arsc/coder/ComplexUnit;
    .locals 0

    .line 42
    invoke-static {p1}, Lcom/reandroid/arsc/coder/UnitFraction;->fromPostfix(Ljava/lang/String;)Lcom/reandroid/arsc/coder/UnitFraction;

    move-result-object p1

    return-object p1
.end method
