.class public Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;
.super Lcom/reandroid/arsc/coder/Coder;
.source "CoderUnknownReferenceId.java"


# static fields
.field public static final INS:Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;

.field private static final LENGTH:I = 0xb

.field private static final PREFIX:Ljava/lang/String; = "@0x"

.field private static final PREFIX_CHAR:C = '@'


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 46
    new-instance v0, Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;

    invoke-direct {v0}, Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;->INS:Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/reandroid/arsc/coder/Coder;-><init>()V

    return-void
.end method


# virtual methods
.method canStartWith(C)Z
    .locals 1

    const/16 v0, 0x40

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public decode(I)Ljava/lang/String;
    .locals 1

    .line 35
    const-string v0, "@0x"

    invoke-static {v0, p1}, Lcom/reandroid/utils/HexUtil;->toHex8(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 24
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xb

    if-ne v1, v2, :cond_1

    const-string v1, "@0x"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 27
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;->parseHex(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 29
    new-instance v0, Lcom/reandroid/arsc/coder/EncodeResult;

    invoke-virtual {p0}, Lcom/reandroid/arsc/coder/CoderUnknownReferenceId;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {v0, v1, p1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    :cond_1
    :goto_0
    return-object v0
.end method

.method public getValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 1

    .line 39
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    return-object v0
.end method
