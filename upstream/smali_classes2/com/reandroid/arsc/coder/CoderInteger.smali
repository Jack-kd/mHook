.class public Lcom/reandroid/arsc/coder/CoderInteger;
.super Lcom/reandroid/arsc/coder/Coder;
.source "CoderInteger.java"


# static fields
.field public static final INS:Lcom/reandroid/arsc/coder/CoderInteger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    new-instance v0, Lcom/reandroid/arsc/coder/CoderInteger;

    invoke-direct {v0}, Lcom/reandroid/arsc/coder/CoderInteger;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/coder/CoderInteger;->INS:Lcom/reandroid/arsc/coder/CoderInteger;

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

    .line 48
    invoke-static {p1}, Lcom/reandroid/arsc/coder/CoderInteger;->isNumberStart(C)Z

    move-result p1

    return p1
.end method

.method public decode(I)Ljava/lang/String;
    .locals 0

    .line 39
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 2

    const/16 v0, 0x2e

    .line 24
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    const/16 v0, 0x78

    .line 26
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    :cond_0
    const/4 v1, 0x0

    if-ltz v0, :cond_1

    return-object v1

    .line 31
    :cond_1
    invoke-static {p1}, Lcom/reandroid/arsc/coder/CoderInteger;->parseInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-nez p1, :cond_2

    return-object v1

    .line 35
    :cond_2
    new-instance v0, Lcom/reandroid/arsc/coder/EncodeResult;

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {v0, v1, p1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object v0
.end method

.method public getValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 1

    .line 43
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    return-object v0
.end method
