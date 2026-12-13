.class final Lorg/apache/commons/io/IOUtils$ScratchBytes;
.super Ljava/lang/Object;
.source "IOUtils.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/io/IOUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ScratchBytes"
.end annotation


# static fields
.field private static final INSTANCE:Lorg/apache/commons/io/IOUtils$ScratchBytes;

.field private static final LOCAL:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final buffer:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 159
    new-instance v0, Lorg/apache/commons/io/IOUtils$ScratchBytes$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/apache/commons/io/IOUtils$ScratchBytes$$ExternalSyntheticLambda0;-><init>()V

    new-instance v1, Lorg/apache/commons/io/IOUtils$ScratchBytes$$ExternalSyntheticThreadLocal1;

    invoke-direct {v1, v0}, Lorg/apache/commons/io/IOUtils$ScratchBytes$$ExternalSyntheticThreadLocal1;-><init>(Ljava/util/function/Supplier;)V

    sput-object v1, Lorg/apache/commons/io/IOUtils$ScratchBytes;->LOCAL:Ljava/lang/ThreadLocal;

    .line 161
    new-instance v0, Lorg/apache/commons/io/IOUtils$ScratchBytes;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/apache/commons/io/IOUtils$ScratchBytes;-><init>([B)V

    sput-object v0, Lorg/apache/commons/io/IOUtils$ScratchBytes;->INSTANCE:Lorg/apache/commons/io/IOUtils$ScratchBytes;

    return-void
.end method

.method private constructor <init>([B)V
    .locals 0

    .line 183
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 184
    iput-object p1, p0, Lorg/apache/commons/io/IOUtils$ScratchBytes;->buffer:[B

    return-void
.end method

.method static synthetic access$100()Ljava/lang/ThreadLocal;
    .locals 1

    .line 151
    sget-object v0, Lorg/apache/commons/io/IOUtils$ScratchBytes;->LOCAL:Ljava/lang/ThreadLocal;

    return-object v0
.end method

.method static get()Lorg/apache/commons/io/IOUtils$ScratchBytes;
    .locals 3

    .line 169
    sget-object v0, Lorg/apache/commons/io/IOUtils$ScratchBytes;->LOCAL:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 171
    aget-object v2, v0, v1

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 172
    new-instance v0, Lorg/apache/commons/io/IOUtils$ScratchBytes;

    invoke-static {}, Lorg/apache/commons/io/IOUtils;->byteArray()[B

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/commons/io/IOUtils$ScratchBytes;-><init>([B)V

    return-object v0

    :cond_0
    const/4 v2, 0x1

    .line 174
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v0, v1

    .line 175
    sget-object v0, Lorg/apache/commons/io/IOUtils$ScratchBytes;->INSTANCE:Lorg/apache/commons/io/IOUtils$ScratchBytes;

    return-object v0
.end method

.method static synthetic lambda$static$0()[Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    .line 159
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {}, Lorg/apache/commons/io/IOUtils;->byteArray()[B

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method array()[B
    .locals 2

    .line 188
    iget-object v0, p0, Lorg/apache/commons/io/IOUtils$ScratchBytes;->buffer:[B

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lorg/apache/commons/io/IOUtils$ScratchBytes;->LOCAL:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    check-cast v0, [B

    return-object v0
.end method

.method public close()V
    .locals 3

    .line 196
    iget-object v0, p0, Lorg/apache/commons/io/IOUtils$ScratchBytes;->buffer:[B

    if-nez v0, :cond_0

    .line 197
    sget-object v0, Lorg/apache/commons/io/IOUtils$ScratchBytes;->LOCAL:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    const/4 v1, 0x1

    .line 198
    aget-object v1, v0, v1

    check-cast v1, [B

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([BB)V

    .line 199
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    aput-object v1, v0, v2

    :cond_0
    return-void
.end method
