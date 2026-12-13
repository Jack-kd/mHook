.class public Lcn/mhook/npatch/AntiTamperPatch;
.super Ljava/lang/Object;
.source "AntiTamperPatch.java"


# static fields
.field private static final CLASS_KEYWORDS:[Ljava/lang/String;

.field private static final PREFILTER_KEYWORDS:[Ljava/lang/String;

.field private static final REF_KEYWORDS:[Ljava/lang/String;

.field public static volatile enabled:Z = true


# direct methods
.method static bridge synthetic -$$Nest$smemptyVoid(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;
    .locals 0

    invoke-static {p0}, Lcn/mhook/npatch/AntiTamperPatch;->emptyVoid(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smisAntiTamper(Lorg/jf/dexlib2/iface/Method;)Z
    .locals 0

    invoke-static {p0}, Lcn/mhook/npatch/AntiTamperPatch;->isAntiTamper(Lorg/jf/dexlib2/iface/Method;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smisFjOnCreate(Lorg/jf/dexlib2/iface/Method;)Z
    .locals 0

    invoke-static {p0}, Lcn/mhook/npatch/AntiTamperPatch;->isFjOnCreate(Lorg/jf/dexlib2/iface/Method;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smisLaunchExitVerifier(Lorg/jf/dexlib2/iface/Method;)Z
    .locals 0

    invoke-static {p0}, Lcn/mhook/npatch/AntiTamperPatch;->isLaunchExitVerifier(Lorg/jf/dexlib2/iface/Method;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smrebuildFjOnCreate(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;
    .locals 0

    invoke-static {p0}, Lcn/mhook/npatch/AntiTamperPatch;->rebuildFjOnCreate(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smreturnTrue(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;
    .locals 0

    invoke-static {p0}, Lcn/mhook/npatch/AntiTamperPatch;->returnTrue(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 16

    const/4 v0, 0x4

    .line 41
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string/jumbo v3, "signcheck"

    aput-object v3, v1, v2

    const/4 v4, 0x1

    const-string v5, "genuine"

    aput-object v5, v1, v4

    const/4 v6, 0x2

    const-string v7, "fingerprint"

    aput-object v7, v1, v6

    const/4 v8, 0x3

    const-string v9, "cert"

    aput-object v9, v1, v8

    sput-object v1, Lcn/mhook/npatch/AntiTamperPatch;->CLASS_KEYWORDS:[Ljava/lang/String;

    const/16 v1, 0x8

    .line 45
    new-array v10, v1, [Ljava/lang/String;

    const-string v11, "android/content/pm/signature"

    aput-object v11, v10, v2

    const-string v11, "android/content/pm/signinginfo"

    aput-object v11, v10, v4

    const-string v11, "->signatures"

    aput-object v11, v10, v6

    const-string/jumbo v11, "signinginfo"

    aput-object v11, v10, v8

    const-string v12, "getpackagesigninginfo"

    aput-object v12, v10, v0

    const/4 v13, 0x5

    aput-object v7, v10, v13

    const/4 v14, 0x6

    aput-object v3, v10, v14

    const/4 v15, 0x7

    aput-object v5, v10, v15

    sput-object v10, Lcn/mhook/npatch/AntiTamperPatch;->REF_KEYWORDS:[Ljava/lang/String;

    const/16 v10, 0xa

    .line 52
    new-array v10, v10, [Ljava/lang/String;

    aput-object v3, v10, v2

    aput-object v5, v10, v4

    aput-object v7, v10, v6

    aput-object v9, v10, v8

    const-string/jumbo v2, "signature"

    aput-object v2, v10, v0

    aput-object v11, v10, v13

    aput-object v12, v10, v14

    const-string v0, "getpackageinfo"

    aput-object v0, v10, v15

    const-string/jumbo v0, "system;->exit"

    aput-object v0, v10, v1

    const/16 v0, 0x9

    const-string v1, "qunxun/baselib/base/fj"

    aput-object v1, v10, v0

    sput-object v10, Lcn/mhook/npatch/AntiTamperPatch;->PREFILTER_KEYWORDS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static emptyVoid(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;
    .locals 10

    .line 292
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v0

    .line 294
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 295
    :cond_0
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v1

    sget-object v4, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v4}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v4

    and-int/2addr v1, v4

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v4

    :goto_1
    add-int/2addr v3, v2

    if-eqz v0, :cond_2

    .line 296
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v4

    :cond_2
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 297
    new-instance v1, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-direct {v1, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;-><init>(I)V

    .line 298
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->RETURN_VOID:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lorg/jf/dexlib2/Opcode;)V

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 299
    invoke-virtual {v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getMethodImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->of(Lorg/jf/dexlib2/iface/MethodImplementation;)Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    move-result-object v9

    .line 300
    new-instance v1, Lorg/jf/dexlib2/immutable/ImmutableMethod;

    .line 301
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v2

    .line 302
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v3

    .line 303
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v4

    .line 304
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v5

    .line 305
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v6

    .line 306
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAnnotations()Ljava/util/Set;

    move-result-object v7

    .line 307
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object v8

    invoke-direct/range {v1 .. v9}, Lorg/jf/dexlib2/immutable/ImmutableMethod;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Lorg/jf/dexlib2/iface/MethodImplementation;)V

    return-object v1
.end method

.method private static isAntiTamper(Lorg/jf/dexlib2/iface/Method;)Z
    .locals 7

    .line 241
    const-string v0, "Z"

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 242
    :cond_0
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v0

    .line 243
    sget-object v2, Lorg/jf/dexlib2/AccessFlags;->ABSTRACT:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v2}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v2

    and-int/2addr v2, v0

    if-eqz v2, :cond_1

    return v1

    .line 244
    :cond_1
    sget-object v2, Lorg/jf/dexlib2/AccessFlags;->NATIVE:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v2}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v2

    and-int/2addr v0, v2

    if-eqz v0, :cond_2

    return v1

    .line 245
    :cond_2
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 246
    sget-object v2, Lcn/mhook/npatch/AntiTamperPatch;->CLASS_KEYWORDS:[Ljava/lang/String;

    array-length v3, v2

    move v4, v1

    :goto_0
    const/4 v5, 0x1

    if-ge v4, v3, :cond_4

    aget-object v6, v2, v4

    .line 247
    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_3

    return v5

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 249
    :cond_4
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object p0

    if-nez p0, :cond_5

    return v1

    .line 251
    :cond_5
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 252
    instance-of v2, v0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    if-eqz v2, :cond_6

    .line 253
    check-cast v0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    .line 254
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 255
    sget-object v2, Lcn/mhook/npatch/AntiTamperPatch;->REF_KEYWORDS:[Ljava/lang/String;

    array-length v3, v2

    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_6

    aget-object v6, v2, v4

    .line 256
    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    return v5

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_8
    return v1
.end method

.method private static isFjOnCreate(Lorg/jf/dexlib2/iface/Method;)Z
    .locals 2

    .line 287
    const-string v0, "Lcom/qunxun/baselib/base/FJ;"

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "onCreate"

    .line 288
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static isLaunchExitVerifier(Lorg/jf/dexlib2/iface/Method;)Z
    .locals 6

    .line 265
    const-string v0, "V"

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 266
    :cond_0
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v0

    .line 267
    sget-object v2, Lorg/jf/dexlib2/AccessFlags;->ABSTRACT:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v2}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v2

    and-int/2addr v2, v0

    if-eqz v2, :cond_1

    return v1

    .line 268
    :cond_1
    sget-object v2, Lorg/jf/dexlib2/AccessFlags;->NATIVE:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v2}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v2

    and-int/2addr v0, v2

    if-eqz v0, :cond_2

    return v1

    .line 269
    :cond_2
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object p0

    if-nez p0, :cond_3

    return v1

    .line 273
    :cond_3
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v0, v1

    move v2, v0

    :cond_4
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 274
    instance-of v5, v3, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    if-eqz v5, :cond_4

    .line 275
    check-cast v3, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    .line 276
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 277
    const-string v5, "java/lang/system;->exit"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_5

    move v0, v4

    .line 278
    :cond_5
    const-string/jumbo v5, "signature"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string/jumbo v5, "signinginfo"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "getpackageinfo"

    .line 279
    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    :cond_6
    move v2, v4

    goto :goto_0

    :cond_7
    if-eqz v0, :cond_8

    if-eqz v2, :cond_8

    return v4

    :cond_8
    return v1
.end method

.method private static likelyHasTarget([B)Z
    .locals 11

    .line 88
    sget-object v0, Lcn/mhook/npatch/AntiTamperPatch;->PREFILTER_KEYWORDS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, v0, v3

    .line 89
    sget-object v5, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    .line 90
    array-length v5, v4

    move v6, v2

    :goto_1
    add-int v7, v6, v5

    .line 92
    array-length v8, p0

    if-gt v7, v8, :cond_3

    .line 93
    aget-byte v7, p0, v6

    or-int/lit8 v7, v7, 0x20

    aget-byte v8, v4, v2

    if-eq v7, v8, :cond_0

    goto :goto_3

    :cond_0
    const/4 v7, 0x1

    move v8, v7

    :goto_2
    if-ge v8, v5, :cond_2

    add-int v9, v6, v8

    .line 95
    aget-byte v9, p0, v9

    or-int/lit8 v9, v9, 0x20

    aget-byte v10, v4, v8

    if-eq v9, v10, :cond_1

    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_2
    return v7

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return v2
.end method

.method public static patch(Ljava/io/File;)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    const-string v0, "antidex_out_"

    const-string v1, ".dex"

    invoke-static {v0, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 61
    invoke-virtual {v0}, Ljava/io/File;->deleteOnExit()V

    .line 63
    :try_start_0
    invoke-static {v0, p0}, Lcn/mhook/npatch/AntiTamperPatch;->patch(Ljava/io/File;Ljava/io/File;)I

    move-result v1

    if-lez v1, :cond_0

    .line 65
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/nio/file/CopyOption;

    sget-object v4, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v2, p0, v3}, Ljava/nio/file/Files;->copy(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return v1

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 70
    throw p0
.end method

.method public static patch(Ljava/io/File;Ljava/io/File;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 236
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object p1

    .line 237
    invoke-static {p1, p0}, Lcn/mhook/npatch/AntiTamperPatch;->patchFromBytes([BLjava/io/File;)I

    move-result p0

    return p0
.end method

.method public static patchApkDexes(Ljava/io/File;Ljava/io/File;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 149
    invoke-static {p0, p1, v0}, Lcn/mhook/npatch/AntiTamperPatch;->patchApkDexes(Ljava/io/File;Ljava/io/File;Ljava/util/function/Consumer;)I

    move-result p0

    return p0
.end method

.method public static patchApkDexes(Ljava/io/File;Ljava/io/File;Ljava/util/function/Consumer;)I
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 157
    const-string v3, ".dex"

    sget-boolean v4, Lcn/mhook/npatch/AntiTamperPatch;->enabled:Z

    const/high16 v5, 0x10000

    const/4 v6, -0x1

    const/4 v7, 0x0

    if-nez v4, :cond_2

    if-eqz v2, :cond_0

    .line 158
    const-string v3, "  \u53cd\u81ea\u6bc1\u8865\u4e01\u5df2\u6309\u6240\u9009\u8fc7\u7b7e\u65b9\u5f0f\u5173\u95ed"

    invoke-interface {v2, v3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 159
    :cond_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 160
    :try_start_0
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 161
    :try_start_1
    new-array v0, v5, [B

    .line 162
    :goto_0
    invoke-virtual {v2, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-eq v1, v6, :cond_1

    invoke-virtual {v3, v0, v7, v1}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 163
    :cond_1
    :try_start_2
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    return v7

    :catchall_0
    move-exception v0

    move-object v1, v0

    .line 159
    :try_start_3
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    move-object v1, v0

    :try_start_5
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v1

    :cond_2
    if-eqz v2, :cond_3

    .line 167
    const-string v4, "  \u6b63\u5728\u89e3\u5305\u5e76\u9010\u4e2a dex \u505a\u5173\u952e\u5b57\u9884\u7b5b + \u65b9\u6cd5\u91cd\u5199\uff08\u5927\u5305\u53ef\u80fd\u8017\u65f6 1~2 \u5206\u949f\uff0c\u8bf7\u52ff\u9000\u51fa\uff09..."

    invoke-interface {v2, v4}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 168
    :cond_3
    new-instance v4, Ljava/util/zip/ZipFile;

    invoke-direct {v4, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 169
    :try_start_6
    new-instance v8, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v8, v0}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_e

    .line 170
    :try_start_7
    new-instance v1, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v1, v8}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_c

    .line 171
    :try_start_8
    new-array v0, v5, [B

    .line 172
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v5

    move v9, v7

    :goto_3
    invoke-interface {v5}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v10

    if-eqz v10, :cond_15

    .line 173
    invoke-interface {v5}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/zip/ZipEntry;

    .line 174
    invoke-virtual {v10}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v11

    .line 176
    const-string v12, "classes"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_e

    invoke-virtual {v11, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_e

    if-eqz v2, :cond_4

    .line 177
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "  \u626b\u63cf "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v14, " ..."

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v2, v12}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 178
    :cond_4
    new-instance v12, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v12}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 179
    invoke-virtual {v4, v10}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v14
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_a

    .line 181
    :goto_4
    :try_start_9
    invoke-virtual {v14, v0}, Ljava/io/InputStream;->read([B)I

    move-result v15

    if-eq v15, v6, :cond_5

    invoke-virtual {v12, v0, v7, v15}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    goto :goto_4

    :cond_5
    if-eqz v14, :cond_6

    .line 182
    :try_start_a
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V

    .line 183
    :cond_6
    invoke-virtual {v12}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v12

    .line 184
    invoke-static {v12}, Lcn/mhook/npatch/AntiTamperPatch;->likelyHasTarget([B)Z

    move-result v14
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_a

    const-string v15, "  "

    if-eqz v14, :cond_c

    if-eqz v2, :cond_7

    .line 185
    :try_start_b
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "  \u547d\u4e2d\u7279\u5f81\uff0c\u6b63\u5728\u91cd\u5199 "

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " \u4e2d\u7684\u6821\u9a8c\u65b9\u6cd5..."

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v2, v13}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 186
    :cond_7
    const-string v13, "antidex_out_"

    invoke-static {v13, v3}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v13

    .line 187
    invoke-virtual {v13}, Ljava/io/File;->deleteOnExit()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_a

    .line 189
    :try_start_c
    invoke-static {v12, v13}, Lcn/mhook/npatch/AntiTamperPatch;->patchFromBytes([BLjava/io/File;)I

    move-result v12

    if-lez v12, :cond_8

    .line 191
    invoke-virtual {v13}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v14

    invoke-static {v14}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v14

    add-int/2addr v9, v12

    if-eqz v2, :cond_a

    .line 193
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u547d\u4e2d "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u4e2a\u65b9\u6cd5"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_5

    :cond_8
    if-eqz v2, :cond_9

    .line 195
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u65e0\u547d\u4e2d\uff0c\u4fdd\u6301\u539f\u6837"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    :cond_9
    const/4 v14, 0x0

    .line 201
    :cond_a
    :goto_5
    :try_start_d
    invoke-virtual {v13}, Ljava/io/File;->delete()Z
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    move-object v13, v14

    goto :goto_9

    :catchall_4
    if-eqz v2, :cond_b

    .line 199
    :try_start_e
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u91cd\u5199\u5931\u8d25\uff0c\u4fdd\u6301\u539f\u6837"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception v0

    .line 201
    :try_start_f
    invoke-virtual {v13}, Ljava/io/File;->delete()Z

    .line 202
    throw v0

    .line 201
    :cond_b
    :goto_6
    invoke-virtual {v13}, Ljava/io/File;->delete()Z

    goto :goto_8

    :cond_c
    if-eqz v2, :cond_e

    .line 204
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u65e0\u7279\u5f81\uff0c\u8df3\u8fc7"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_a

    goto :goto_8

    :catchall_6
    move-exception v0

    move-object v2, v0

    if-eqz v14, :cond_d

    .line 179
    :try_start_10
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    goto :goto_7

    :catchall_7
    move-exception v0

    :try_start_11
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d
    :goto_7
    throw v2

    :cond_e
    :goto_8
    const/4 v13, 0x0

    .line 207
    :goto_9
    new-instance v6, Ljava/util/zip/ZipEntry;

    invoke-direct {v6, v11}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    const/16 v7, 0x8

    if-eqz v13, :cond_f

    .line 209
    invoke-virtual {v6, v7}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    goto :goto_a

    .line 210
    :cond_f
    invoke-virtual {v10}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v12

    if-nez v12, :cond_10

    const/4 v12, 0x0

    .line 211
    invoke-virtual {v6, v12}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 212
    invoke-virtual {v10}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v14

    invoke-virtual {v6, v14, v15}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 213
    invoke-virtual {v10}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v14

    invoke-virtual {v6, v14, v15}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 214
    invoke-virtual {v10}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v14

    invoke-virtual {v6, v14, v15}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_a

    .line 216
    :cond_10
    invoke-virtual {v6, v7}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 218
    :goto_a
    invoke-virtual {v8}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->count()J

    move-result-wide v14

    invoke-static {v14, v15, v6, v11}, Lcn/mhook/npatch/ZipUtil;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;)V

    .line 219
    invoke-virtual {v1, v6}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    if-eqz v13, :cond_11

    .line 221
    invoke-virtual {v1, v13}, Ljava/util/zip/ZipOutputStream;->write([B)V

    const/4 v10, -0x1

    const/4 v12, 0x0

    goto :goto_c

    .line 223
    :cond_11
    invoke-virtual {v4, v10}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v6
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_a

    .line 225
    :goto_b
    :try_start_12
    invoke-virtual {v6, v0}, Ljava/io/InputStream;->read([B)I

    move-result v7

    const/4 v10, -0x1

    if-eq v7, v10, :cond_12

    const/4 v12, 0x0

    invoke-virtual {v1, v0, v12, v7}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    goto :goto_b

    :cond_12
    const/4 v12, 0x0

    if-eqz v6, :cond_13

    .line 226
    :try_start_13
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 228
    :cond_13
    :goto_c
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_a

    move v6, v10

    move v7, v12

    goto/16 :goto_3

    :catchall_8
    move-exception v0

    move-object v2, v0

    if-eqz v6, :cond_14

    .line 223
    :try_start_14
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_9

    goto :goto_d

    :catchall_9
    move-exception v0

    :try_start_15
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_14
    :goto_d
    throw v2
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_a

    .line 230
    :cond_15
    :try_start_16
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_c

    :try_start_17
    invoke-virtual {v8}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->close()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_e

    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V

    return v9

    :catchall_a
    move-exception v0

    move-object v2, v0

    .line 168
    :try_start_18
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_b

    goto :goto_e

    :catchall_b
    move-exception v0

    :try_start_19
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_e
    throw v2
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_c

    :catchall_c
    move-exception v0

    move-object v1, v0

    :try_start_1a
    invoke-virtual {v8}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->close()V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_d

    goto :goto_f

    :catchall_d
    move-exception v0

    :try_start_1b
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_f
    throw v1
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_e

    :catchall_e
    move-exception v0

    move-object v1, v0

    :try_start_1c
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_f

    goto :goto_10

    :catchall_f
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_10
    throw v1
.end method

.method public static patchBytes([B)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    const-string v0, "antidex_out_"

    const-string v1, ".dex"

    invoke-static {v0, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 76
    invoke-virtual {v0}, Ljava/io/File;->deleteOnExit()V

    .line 78
    :try_start_0
    invoke-static {p0, v0}, Lcn/mhook/npatch/AntiTamperPatch;->patchFromBytes([BLjava/io/File;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-gtz v1, :cond_0

    .line 82
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-object p0

    .line 80
    :cond_0
    :try_start_1
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 82
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 83
    throw p0
.end method

.method public static patchFromBytes([BLjava/io/File;)I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    invoke-static {p0}, Lcn/mhook/npatch/AntiTamperPatch;->likelyHasTarget([B)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 106
    :cond_0
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v2

    invoke-direct {v0, v2, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[B)V

    .line 107
    filled-new-array {v1}, [I

    move-result-object p0

    .line 108
    new-instance v2, Lorg/jf/dexlib2/rewriter/DexRewriter;

    new-instance v3, Lcn/mhook/npatch/AntiTamperPatch$1;

    invoke-direct {v3, p0}, Lcn/mhook/npatch/AntiTamperPatch$1;-><init>([I)V

    invoke-direct {v2, v3}, Lorg/jf/dexlib2/rewriter/DexRewriter;-><init>(Lorg/jf/dexlib2/rewriter/RewriterModule;)V

    .line 131
    invoke-virtual {v2}, Lorg/jf/dexlib2/rewriter/DexRewriter;->getDexFileRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object v2

    invoke-interface {v2, v0}, Lorg/jf/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/DexFile;

    .line 132
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 133
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/DexFile;->getClasses()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/ClassDef;

    .line 135
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/ClassDef;->getMethods()Ljava/lang/Iterable;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jf/dexlib2/iface/Method;

    goto :goto_1

    .line 136
    :cond_1
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 138
    :cond_2
    aget v3, p0, v1

    if-nez v3, :cond_3

    return v1

    .line 139
    :cond_3
    new-instance v3, Lorg/jf/dexlib2/writer/pool/DexPool;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/DexFile;->getOpcodes()Lorg/jf/dexlib2/Opcodes;

    move-result-object v0

    invoke-direct {v3, v0}, Lorg/jf/dexlib2/writer/pool/DexPool;-><init>(Lorg/jf/dexlib2/Opcodes;)V

    .line 140
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/ClassDef;

    .line 141
    invoke-virtual {v3, v2}, Lorg/jf/dexlib2/writer/pool/DexPool;->internClass(Lorg/jf/dexlib2/iface/ClassDef;)V

    goto :goto_2

    .line 143
    :cond_4
    new-instance v0, Lorg/jf/dexlib2/writer/io/FileDataStore;

    invoke-direct {v0, p1}, Lorg/jf/dexlib2/writer/io/FileDataStore;-><init>(Ljava/io/File;)V

    invoke-virtual {v3, v0}, Lorg/jf/dexlib2/writer/pool/DexPool;->writeTo(Lorg/jf/dexlib2/writer/io/DexDataStore;)V

    .line 144
    aget p0, p0, v1

    return p0
.end method

.method private static rebuildFjOnCreate(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;
    .locals 23

    .line 315
    new-instance v0, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;-><init>(I)V

    .line 319
    new-instance v2, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v3, Lorg/jf/dexlib2/Opcode;->INVOKE_SUPER:Lorg/jf/dexlib2/Opcode;

    new-instance v10, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    const-string v1, "Landroid/os/Bundle;"

    .line 322
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v4, "Lcom/trello/rxlifecycle3/components/support/RxAppCompatActivity;"

    const-string v5, "onCreate"

    const-string v11, "V"

    invoke-direct {v10, v4, v5, v1, v11}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v10}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 319
    invoke-virtual {v0, v2}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 325
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->CONST_4:Lorg/jf/dexlib2/Opcode;

    const/4 v3, 0x2

    const/4 v4, 0x1

    invoke-direct {v1, v2, v3, v4}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 326
    new-instance v12, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v13, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v1, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    .line 329
    const-string v2, "I"

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    const-string v6, "Landroid/app/Activity;"

    const-string/jumbo v7, "setRequestedOrientation"

    invoke-direct {v1, v6, v7, v5, v11}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v14, 0x2

    const/4 v15, 0x1

    const/16 v16, 0x2

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v20, v1

    invoke-direct/range {v12 .. v20}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 326
    invoke-virtual {v0, v12}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 332
    new-instance v13, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v14, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v1, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    const-string v5, "g"

    .line 334
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    const-string v8, "Lcom/qunxun/baselib/base/FJ;"

    invoke-direct {v1, v8, v5, v7, v2}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/16 v16, 0x1

    const/16 v20, 0x0

    move-object/from16 v21, v1

    invoke-direct/range {v13 .. v21}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 332
    invoke-virtual {v0, v13}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 335
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v5, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v1, v5, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 336
    new-instance v12, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v13, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v1, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    const-string/jumbo v5, "setContentView"

    .line 339
    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v7, "Landroidx/appcompat/app/AppCompatActivity;"

    invoke-direct {v1, v7, v5, v2, v11}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v14, 0x2

    const/16 v16, 0x2

    move-object/from16 v20, v1

    invoke-direct/range {v12 .. v20}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 336
    invoke-virtual {v0, v12}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 342
    new-instance v13, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v14, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v1, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    .line 345
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    const-string v5, "getWindow"

    const-string v7, "Landroid/view/Window;"

    invoke-direct {v1, v6, v5, v2, v7}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/16 v16, 0x1

    const/16 v20, 0x0

    move-object/from16 v21, v1

    invoke-direct/range {v13 .. v21}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 342
    invoke-virtual {v0, v13}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 346
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT_OBJECT:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v1, v2, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 347
    new-instance v12, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v13, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v1, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    .line 350
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    const-string v5, "getDecorView"

    const-string v9, "Landroid/view/View;"

    invoke-direct {v1, v7, v5, v2, v9}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v14, 0x1

    const/4 v15, 0x2

    const/16 v16, 0x0

    move-object/from16 v20, v1

    invoke-direct/range {v12 .. v20}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 347
    invoke-virtual {v0, v12}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 351
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT_OBJECT:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v1, v2, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 352
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22c;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->IPUT_OBJECT:Lorg/jf/dexlib2/Opcode;

    new-instance v5, Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    const-string v7, "d"

    invoke-direct {v5, v8, v7, v9}, Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, v2, v3, v4, v5}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22c;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 357
    new-instance v12, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v13, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v1, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    .line 360
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    const-string v4, "getIntent"

    const-string v5, "Landroid/content/Intent;"

    invoke-direct {v1, v6, v4, v2, v5}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v15, 0x1

    move-object/from16 v20, v1

    invoke-direct/range {v12 .. v20}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 357
    invoke-virtual {v0, v12}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 361
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT_OBJECT:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v1, v2, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 362
    const-string v1, "l1"

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    move-result-object v2

    .line 363
    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21t;

    sget-object v7, Lorg/jf/dexlib2/Opcode;->IF_EQZ:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v4, v7, v3, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21t;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/builder/Label;)V

    invoke-virtual {v0, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 364
    new-instance v12, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v13, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v2, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    const-string v4, "f"

    .line 366
    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-direct {v2, v8, v4, v5, v11}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v14, 0x2

    const/16 v16, 0x2

    move-object/from16 v20, v2

    invoke-direct/range {v12 .. v20}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 364
    invoke-virtual {v0, v12}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 367
    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    .line 370
    new-instance v13, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v14, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v1, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    const-string v2, "i"

    .line 372
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v4

    invoke-direct {v1, v8, v2, v4, v11}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/16 v16, 0x1

    const/16 v20, 0x0

    move-object/from16 v21, v1

    invoke-direct/range {v13 .. v21}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 370
    invoke-virtual {v0, v13}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 375
    new-instance v14, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v15, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v1, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    .line 377
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    const-string v4, "Z"

    const-string v5, "l"

    invoke-direct {v1, v8, v5, v2, v4}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/16 v17, 0x1

    const/16 v21, 0x0

    move-object/from16 v22, v1

    invoke-direct/range {v14 .. v22}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 375
    invoke-virtual {v0, v14}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 378
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v1, v2, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 379
    const-string v1, "l2"

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    move-result-object v2

    .line 380
    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21t;

    sget-object v5, Lorg/jf/dexlib2/Opcode;->IF_EQZ:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v4, v5, v3, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21t;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/builder/Label;)V

    invoke-virtual {v0, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 381
    new-instance v12, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v13, Lorg/jf/dexlib2/Opcode;->INVOKE_STATIC:Lorg/jf/dexlib2/Opcode;

    new-instance v2, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    .line 383
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v4

    const-string v5, "Lac/c;"

    const-string v7, "c"

    invoke-direct {v2, v5, v7, v4, v5}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v20, v2

    invoke-direct/range {v12 .. v20}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 381
    invoke-virtual {v0, v12}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 384
    new-instance v2, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v4, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT_OBJECT:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v2, v4, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v0, v2}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 385
    new-instance v12, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v13, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v2, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    const-string v4, "Ljava/lang/Object;"

    .line 387
    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const-string v9, "p"

    invoke-direct {v2, v5, v9, v4, v11}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v14, 0x2

    const/4 v15, 0x2

    const/16 v16, 0x1

    move-object/from16 v20, v2

    invoke-direct/range {v12 .. v20}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 385
    invoke-virtual {v0, v12}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 388
    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    .line 391
    new-instance v13, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v14, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v1, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    const-string v2, "initView"

    .line 393
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v4

    invoke-direct {v1, v8, v2, v4, v11}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v15, 0x1

    const/16 v20, 0x0

    move-object/from16 v21, v1

    invoke-direct/range {v13 .. v21}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 391
    invoke-virtual {v0, v13}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 394
    new-instance v14, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v15, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v1, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    const-string v2, "initListener"

    .line 396
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v4

    invoke-direct {v1, v8, v2, v4, v11}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/16 v17, 0x1

    const/16 v21, 0x0

    move-object/from16 v22, v1

    invoke-direct/range {v14 .. v22}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 394
    invoke-virtual {v0, v14}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 399
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->NEW_INSTANCE:Lorg/jf/dexlib2/Opcode;

    new-instance v4, Lorg/jf/dexlib2/immutable/reference/ImmutableTypeReference;

    const-string v5, "Lg4/g;"

    invoke-direct {v4, v5}, Lorg/jf/dexlib2/immutable/reference/ImmutableTypeReference;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2, v3, v4}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 401
    new-instance v12, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v13, Lorg/jf/dexlib2/Opcode;->INVOKE_DIRECT:Lorg/jf/dexlib2/Opcode;

    new-instance v1, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    const-string v2, "<init>"

    .line 403
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-direct {v1, v5, v2, v3, v11}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v14, 0x1

    const/4 v15, 0x2

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v20, v1

    invoke-direct/range {v12 .. v20}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 401
    invoke-virtual {v0, v12}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 404
    new-instance v13, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v14, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v1, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    .line 406
    invoke-static {v6}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v5, v7, v2, v11}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/16 v16, 0x2

    const/16 v17, 0x1

    const/16 v20, 0x0

    move-object/from16 v21, v1

    invoke-direct/range {v13 .. v21}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 404
    invoke-virtual {v0, v13}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 409
    new-instance v14, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v15, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v1, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    const-string v2, "initData"

    .line 411
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-direct {v1, v8, v2, v3, v11}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/16 v16, 0x1

    const/16 v21, 0x0

    move-object/from16 v22, v1

    invoke-direct/range {v14 .. v22}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 409
    invoke-virtual {v0, v14}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 412
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->RETURN_VOID:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v1, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lorg/jf/dexlib2/Opcode;)V

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 414
    invoke-virtual {v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getMethodImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->of(Lorg/jf/dexlib2/iface/MethodImplementation;)Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    move-result-object v9

    .line 415
    new-instance v1, Lorg/jf/dexlib2/immutable/ImmutableMethod;

    .line 416
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v2

    .line 417
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v3

    .line 418
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v4

    .line 419
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v5

    .line 420
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v6

    .line 421
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getAnnotations()Ljava/util/Set;

    move-result-object v7

    .line 422
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object v8

    invoke-direct/range {v1 .. v9}, Lorg/jf/dexlib2/immutable/ImmutableMethod;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Lorg/jf/dexlib2/iface/MethodImplementation;)V

    return-object v1
.end method

.method private static returnTrue(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;
    .locals 10

    .line 428
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v0

    .line 431
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 432
    :cond_0
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v1

    sget-object v4, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v4}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v4

    and-int/2addr v1, v4

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, v4

    :goto_1
    add-int/2addr v3, v1

    if-eqz v0, :cond_2

    .line 433
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v0

    goto :goto_2

    :cond_2
    move v0, v4

    :goto_2
    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 434
    new-instance v1, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-direct {v1, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;-><init>(I)V

    .line 435
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;

    sget-object v3, Lorg/jf/dexlib2/Opcode;->CONST_4:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v3, v2, v4}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 436
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v3, Lorg/jf/dexlib2/Opcode;->RETURN:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v3, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v1, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 437
    invoke-virtual {v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getMethodImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->of(Lorg/jf/dexlib2/iface/MethodImplementation;)Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    move-result-object v9

    .line 438
    new-instance v1, Lorg/jf/dexlib2/immutable/ImmutableMethod;

    .line 439
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v2

    .line 440
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v3

    .line 441
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v4

    .line 442
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v5

    .line 443
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v6

    .line 444
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAnnotations()Ljava/util/Set;

    move-result-object v7

    .line 445
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object v8

    invoke-direct/range {v1 .. v9}, Lorg/jf/dexlib2/immutable/ImmutableMethod;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Lorg/jf/dexlib2/iface/MethodImplementation;)V

    return-object v1
.end method
