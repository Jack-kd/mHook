.class final Lorg/apache/commons/io/IOUtils$ScratchChars;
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
    name = "ScratchChars"
.end annotation


# static fields
.field private static final INSTANCE:Lorg/apache/commons/io/IOUtils$ScratchChars;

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
.field private final buffer:[C


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 228
    new-instance v0, Lorg/apache/commons/io/IOUtils$ScratchChars$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/apache/commons/io/IOUtils$ScratchChars$$ExternalSyntheticLambda0;-><init>()V

    new-instance v1, Lorg/apache/commons/io/IOUtils$ScratchBytes$$ExternalSyntheticThreadLocal1;

    invoke-direct {v1, v0}, Lorg/apache/commons/io/IOUtils$ScratchBytes$$ExternalSyntheticThreadLocal1;-><init>(Ljava/util/function/Supplier;)V

    sput-object v1, Lorg/apache/commons/io/IOUtils$ScratchChars;->LOCAL:Ljava/lang/ThreadLocal;

    .line 230
    new-instance v0, Lorg/apache/commons/io/IOUtils$ScratchChars;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/apache/commons/io/IOUtils$ScratchChars;-><init>([C)V

    sput-object v0, Lorg/apache/commons/io/IOUtils$ScratchChars;->INSTANCE:Lorg/apache/commons/io/IOUtils$ScratchChars;

    return-void
.end method

.method private constructor <init>([C)V
    .locals 0

    .line 252
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 253
    iput-object p1, p0, Lorg/apache/commons/io/IOUtils$ScratchChars;->buffer:[C

    return-void
.end method

.method static synthetic access$200()Ljava/lang/ThreadLocal;
    .locals 1

    .line 220
    sget-object v0, Lorg/apache/commons/io/IOUtils$ScratchChars;->LOCAL:Ljava/lang/ThreadLocal;

    return-object v0
.end method

.method static get()Lorg/apache/commons/io/IOUtils$ScratchChars;
    .locals 3

    .line 238
    sget-object v0, Lorg/apache/commons/io/IOUtils$ScratchChars;->LOCAL:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 240
    aget-object v2, v0, v1

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 241
    new-instance v0, Lorg/apache/commons/io/IOUtils$ScratchChars;

    invoke-static {}, Lorg/apache/commons/io/IOUtils;->access$000()[C

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/commons/io/IOUtils$ScratchChars;-><init>([C)V

    return-object v0

    :cond_0
    const/4 v2, 0x1

    .line 243
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v0, v1

    .line 244
    sget-object v0, Lorg/apache/commons/io/IOUtils$ScratchChars;->INSTANCE:Lorg/apache/commons/io/IOUtils$ScratchChars;

    return-object v0
.end method

.method static synthetic lambda$static$0()[Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    .line 228
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {}, Lorg/apache/commons/io/IOUtils;->access$000()[C

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method array()[C
    .locals 2

    .line 257
    iget-object v0, p0, Lorg/apache/commons/io/IOUtils$ScratchChars;->buffer:[C

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lorg/apache/commons/io/IOUtils$ScratchChars;->LOCAL:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    check-cast v0, [C

    return-object v0
.end method

.method public close()V
    .locals 3

    .line 265
    iget-object v0, p0, Lorg/apache/commons/io/IOUtils$ScratchChars;->buffer:[C

    if-nez v0, :cond_0

    .line 266
    sget-object v0, Lorg/apache/commons/io/IOUtils$ScratchChars;->LOCAL:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    const/4 v1, 0x1

    .line 267
    aget-object v1, v0, v1

    check-cast v1, [C

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([CC)V

    .line 268
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    aput-object v1, v0, v2

    :cond_0
    return-void
.end method
