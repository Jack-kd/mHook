.class public Lcom/reandroid/arsc/coder/CoderUnknownStringRef;
.super Lcom/reandroid/arsc/coder/Coder;
.source "CoderUnknownStringRef.java"


# static fields
.field public static final INS:Lcom/reandroid/arsc/coder/CoderUnknownStringRef;

.field private static final LENGTH:I

.field private static final PREFIX:Ljava/lang/String; = "string-reference@0x"

.field private static final PREFIX_CHAR:C = 's'


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 53
    new-instance v0, Lcom/reandroid/arsc/coder/CoderUnknownStringRef;

    invoke-direct {v0}, Lcom/reandroid/arsc/coder/CoderUnknownStringRef;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/coder/CoderUnknownStringRef;->INS:Lcom/reandroid/arsc/coder/CoderUnknownStringRef;

    .line 57
    const-string v0, "string-reference@0x"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x8

    sput v0, Lcom/reandroid/arsc/coder/CoderUnknownStringRef;->LENGTH:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/reandroid/arsc/coder/Coder;-><init>()V

    return-void
.end method


# virtual methods
.method canStartWith(C)Z
    .locals 1

    const/16 v0, 0x73

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public decode(I)Ljava/lang/String;
    .locals 1

    .line 43
    const-string v0, "string-reference@0x"

    invoke-static {v0, p1}, Lcom/reandroid/utils/HexUtil;->toHex8(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 28
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sget v2, Lcom/reandroid/arsc/coder/CoderUnknownStringRef;->LENGTH:I

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 32
    :cond_0
    const-string v1, "string-reference@0x"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    return-object v0

    .line 35
    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/arsc/coder/CoderUnknownStringRef;->parseHex(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 37
    new-instance v0, Lcom/reandroid/arsc/coder/EncodeResult;

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {v0, v1, p1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    :cond_2
    :goto_0
    return-object v0
.end method

.method public getValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 1

    .line 47
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->STRING:Lcom/reandroid/arsc/value/ValueType;

    return-object v0
.end method
