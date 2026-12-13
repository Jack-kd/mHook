.class public final Lorg/apache/commons/codec/digest/Crc16$Builder;
.super Ljava/lang/Object;
.source "Crc16.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/codec/digest/Crc16;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "Lorg/apache/commons/codec/digest/Crc16;",
        ">;"
    }
.end annotation


# instance fields
.field private init:I

.field private table:[I

.field private xorOut:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lorg/apache/commons/codec/digest/Crc16$Builder;[I)Lorg/apache/commons/codec/digest/Crc16$Builder;
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->table([I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lorg/apache/commons/codec/digest/Crc16$Builder;)I
    .locals 0

    .line 48
    iget p0, p0, Lorg/apache/commons/codec/digest/Crc16$Builder;->init:I

    return p0
.end method

.method static synthetic access$300(Lorg/apache/commons/codec/digest/Crc16$Builder;)I
    .locals 0

    .line 48
    iget p0, p0, Lorg/apache/commons/codec/digest/Crc16$Builder;->xorOut:I

    return p0
.end method

.method static synthetic access$400(Lorg/apache/commons/codec/digest/Crc16$Builder;)[I
    .locals 0

    .line 48
    iget-object p0, p0, Lorg/apache/commons/codec/digest/Crc16$Builder;->table:[I

    return-object p0
.end method

.method private table([I)Lorg/apache/commons/codec/digest/Crc16$Builder;
    .locals 1

    .line 108
    const-string v0, "table"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lorg/apache/commons/codec/digest/Crc16$Builder;->table:[I

    return-object p0
.end method


# virtual methods
.method public bridge synthetic get()Ljava/lang/Object;
    .locals 1

    .line 48
    invoke-virtual {p0}, Lorg/apache/commons/codec/digest/Crc16$Builder;->get()Lorg/apache/commons/codec/digest/Crc16;

    move-result-object v0

    return-object v0
.end method

.method public get()Lorg/apache/commons/codec/digest/Crc16;
    .locals 2

    .line 66
    new-instance v0, Lorg/apache/commons/codec/digest/Crc16;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/apache/commons/codec/digest/Crc16;-><init>(Lorg/apache/commons/codec/digest/Crc16$Builder;Lorg/apache/commons/codec/digest/Crc16$1;)V

    return-object v0
.end method

.method public setInit(I)Lorg/apache/commons/codec/digest/Crc16$Builder;
    .locals 0

    .line 76
    iput p1, p0, Lorg/apache/commons/codec/digest/Crc16$Builder;->init:I

    return-object p0
.end method

.method public setTable([I)Lorg/apache/commons/codec/digest/Crc16$Builder;
    .locals 1

    .line 87
    const-string v0, "table"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    invoke-direct {p0, p1}, Lorg/apache/commons/codec/digest/Crc16$Builder;->table([I)Lorg/apache/commons/codec/digest/Crc16$Builder;

    move-result-object p1

    return-object p1
.end method

.method public setXorOut(I)Lorg/apache/commons/codec/digest/Crc16$Builder;
    .locals 0

    .line 97
    iput p1, p0, Lorg/apache/commons/codec/digest/Crc16$Builder;->xorOut:I

    return-object p0
.end method
