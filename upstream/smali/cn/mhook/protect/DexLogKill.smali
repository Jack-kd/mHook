.class public final Lcn/mhook/protect/DexLogKill;
.super Ljava/lang/Object;
.source "DexLogKill.java"


# static fields
.field public static volatile KILL_CLASS:Ljava/lang/String; = "Lcn/mhook/protect/rt/LogKill;"

.field private static final LOG:Ljava/lang/String; = "Landroid/util/Log;"

.field private static final NAMES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetNAMES()Ljava/util/Set;
    .locals 1

    sget-object v0, Lcn/mhook/protect/DexLogKill;->NAMES:Ljava/util/Set;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 41
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string/jumbo v3, "v"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "d"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "i"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string/jumbo v3, "w"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "e"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string/jumbo v3, "wtf"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "println"

    aput-object v3, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcn/mhook/protect/DexLogKill;->NAMES:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static indexOf([BLjava/lang/String;)I
    .locals 5

    .line 101
    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const/4 v0, 0x0

    move v1, v0

    .line 103
    :goto_0
    array-length v2, p1

    add-int/2addr v2, v1

    array-length v3, p0

    if-gt v2, v3, :cond_2

    move v2, v0

    .line 104
    :goto_1
    array-length v3, p1

    if-ge v2, v3, :cond_1

    add-int v3, v1, v2

    aget-byte v3, p0, v3

    aget-byte v4, p1, v2

    if-eq v3, v4, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return v1

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method public static rewriteDex([B[I)[B
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 49
    const-string v0, "android/util/Log"

    invoke-static {p0, v0}, Lcn/mhook/protect/DexLogKill;->indexOf([BLjava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    return-object v1

    .line 50
    :cond_0
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v2

    invoke-direct {v0, v2, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[B)V

    const/4 p0, 0x0

    .line 51
    filled-new-array {p0}, [I

    move-result-object v2

    .line 52
    new-instance v3, Lorg/jf/dexlib2/rewriter/DexRewriter;

    new-instance v4, Lcn/mhook/protect/DexLogKill$1;

    invoke-direct {v4, v2}, Lcn/mhook/protect/DexLogKill$1;-><init>([I)V

    invoke-direct {v3, v4}, Lorg/jf/dexlib2/rewriter/DexRewriter;-><init>(Lorg/jf/dexlib2/rewriter/RewriterModule;)V

    .line 78
    invoke-virtual {v3}, Lorg/jf/dexlib2/rewriter/DexRewriter;->getDexFileRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v3

    invoke-interface {v3, v0}, Lorg/jf/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/DexFile;

    .line 79
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/DexFile;->getClasses()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/ClassDef;

    .line 80
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/ClassDef;->getMethods()Ljava/lang/Iterable;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/dexlib2/iface/Method;

    .line 81
    invoke-interface {v5}, Lorg/jf/dexlib2/iface/Method;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 82
    invoke-interface {v5}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jf/dexlib2/iface/instruction/Instruction;

    goto :goto_0

    .line 87
    :cond_3
    aget v2, v2, p0

    if-nez v2, :cond_4

    return-object v1

    :cond_4
    if-eqz p1, :cond_5

    .line 88
    aput v2, p1, p0

    .line 89
    :cond_5
    const-string p0, "logkill"

    const-string p1, ".dex"

    invoke-static {p0, p1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 91
    :try_start_0
    new-instance p1, Lorg/jf/dexlib2/writer/pool/DexPool;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/DexFile;->getOpcodes()Lorg/jf/dexlib2/Opcodes;

    move-result-object v1

    invoke-direct {p1, v1}, Lorg/jf/dexlib2/writer/pool/DexPool;-><init>(Lorg/jf/dexlib2/Opcodes;)V

    .line 92
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/DexFile;->getClasses()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/ClassDef;

    invoke-virtual {p1, v1}, Lorg/jf/dexlib2/writer/pool/DexPool;->internClass(Lorg/jf/dexlib2/iface/ClassDef;)V

    goto :goto_1

    .line 93
    :cond_6
    new-instance v0, Lorg/jf/dexlib2/writer/io/FileDataStore;

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/writer/io/FileDataStore;-><init>(Ljava/io/File;)V

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/pool/DexPool;->writeTo(Lorg/jf/dexlib2/writer/io/DexDataStore;)V

    .line 94
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 96
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-object p1

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 97
    throw p1
.end method
