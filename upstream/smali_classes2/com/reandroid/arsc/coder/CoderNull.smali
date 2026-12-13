.class public Lcom/reandroid/arsc/coder/CoderNull;
.super Lcom/reandroid/arsc/coder/Coder;
.source "CoderNull.java"


# static fields
.field public static final INS:Lcom/reandroid/arsc/coder/CoderNull;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 47
    new-instance v0, Lcom/reandroid/arsc/coder/CoderNull;

    invoke-direct {v0}, Lcom/reandroid/arsc/coder/CoderNull;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/coder/CoderNull;->INS:Lcom/reandroid/arsc/coder/CoderNull;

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
    .locals 0

    if-nez p1, :cond_0

    .line 34
    const-string p1, "@null"

    return-object p1

    :cond_0
    const-string p1, "@empty"

    return-object p1
.end method

.method public encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;
    .locals 2

    .line 23
    const-string v0, "@null"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 24
    new-instance p1, Lcom/reandroid/arsc/coder/EncodeResult;

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object p1

    .line 26
    :cond_0
    const-string v0, "@empty"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 27
    new-instance p1, Lcom/reandroid/arsc/coder/EncodeResult;

    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->NULL:Lcom/reandroid/arsc/value/ValueType;

    const/4 v1, 0x1

    invoke-direct {p1, v0, v1}, Lcom/reandroid/arsc/coder/EncodeResult;-><init>(Lcom/reandroid/arsc/value/ValueType;I)V

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getValueType()Lcom/reandroid/arsc/value/ValueType;
    .locals 1

    .line 39
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->NULL:Lcom/reandroid/arsc/value/ValueType;

    return-object v0
.end method
