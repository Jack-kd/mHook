.class public final Lcn/mhook/protect/DexStringEncrypt;
.super Ljava/lang/Object;
.source "DexStringEncrypt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/protect/DexStringEncrypt$Throwing;
    }
.end annotation


# static fields
.field static final AL:[C

.field static volatile KEY:[B

.field private static final RND:Ljava/security/SecureRandom;

.field public static volatile STRDEC_CLASS:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$smclassAllowed(Ljava/lang/String;ZLjava/util/List;Ljava/util/List;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcn/mhook/protect/DexStringEncrypt;->classAllowed(Ljava/lang/String;ZLjava/util/List;Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smrewriteMethod(Lorg/jf/dexlib2/iface/Method;ZZZ[I[I)Lorg/jf/dexlib2/iface/Method;
    .locals 0

    invoke-static/range {p0 .. p5}, Lcn/mhook/protect/DexStringEncrypt;->rewriteMethod(Lorg/jf/dexlib2/iface/Method;ZZZ[I[I)Lorg/jf/dexlib2/iface/Method;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x20

    .line 103
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcn/mhook/protect/DexStringEncrypt;->KEY:[B

    .line 110
    const-string v0, "/+9876543210zyxwvutsrqponmlkjihgfedcbaZYXWVUTSRQPONMLKJIHGFEDCBA"

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    sput-object v0, Lcn/mhook/protect/DexStringEncrypt;->AL:[C

    .line 113
    const-string v0, "Lcn/mhook/protect/rt/StrDec;"

    sput-object v0, Lcn/mhook/protect/DexStringEncrypt;->STRDEC_CLASS:Ljava/lang/String;

    .line 434
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lcn/mhook/protect/DexStringEncrypt;->RND:Ljava/security/SecureRandom;

    return-void

    nop

    :array_0
    .array-data 1
        0x3bt
        0x7ft
        0x12t
        -0x3ct
        -0x66t
        0x55t
        -0x20t
        0x2dt
        -0x78t
        0x61t
        0xft
        -0xdt
        0x4ct
        -0x57t
        0x17t
        0x6et
        -0x2et
        0x30t
        -0x45t
        0x74t
        0x9t
        -0x18t
        0x5dt
        -0x6dt
        0x26t
        -0x51t
        0x41t
        -0x3ft
        0x6bt
        0x18t
        -0x2t
        0x57t
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static b64([B)Ljava/lang/String;
    .locals 6

    .line 476
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_0
    add-int/lit8 v2, v1, 0x3

    .line 478
    array-length v3, p0

    if-gt v2, v3, :cond_0

    .line 479
    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    add-int/lit8 v4, v1, 0x1

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    add-int/lit8 v1, v1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v1, v3

    .line 480
    sget-object v3, Lcn/mhook/protect/DexStringEncrypt;->AL:[C

    shr-int/lit8 v4, v1, 0x12

    and-int/lit8 v4, v4, 0x3f

    aget-char v4, v3, v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    shr-int/lit8 v5, v1, 0xc

    and-int/lit8 v5, v5, 0x3f

    aget-char v5, v3, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    shr-int/lit8 v5, v1, 0x6

    and-int/lit8 v5, v5, 0x3f

    aget-char v5, v3, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    and-int/lit8 v1, v1, 0x3f

    aget-char v1, v3, v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v1, v2

    goto :goto_0

    .line 483
    :cond_0
    array-length v2, p0

    sub-int/2addr v2, v1

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    .line 485
    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x10

    .line 486
    sget-object v1, Lcn/mhook/protect/DexStringEncrypt;->AL:[C

    shr-int/lit8 v2, p0, 0x12

    and-int/lit8 v2, v2, 0x3f

    aget-char v2, v1, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    shr-int/lit8 p0, p0, 0xc

    and-int/lit8 p0, p0, 0x3f

    aget-char p0, v1, p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "=="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    const/4 v4, 0x2

    if-ne v2, v4, :cond_2

    .line 488
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    add-int/2addr v1, v3

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v2

    .line 489
    sget-object v1, Lcn/mhook/protect/DexStringEncrypt;->AL:[C

    shr-int/lit8 v2, p0, 0x12

    and-int/lit8 v2, v2, 0x3f

    aget-char v2, v1, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    shr-int/lit8 v3, p0, 0xc

    and-int/lit8 v3, v3, 0x3f

    aget-char v3, v1, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    shr-int/lit8 p0, p0, 0x6

    and-int/lit8 p0, p0, 0x3f

    aget-char p0, v1, p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v1, 0x3d

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 491
    :cond_2
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static classAllowed(Ljava/lang/String;ZLjava/util/List;Ljava/util/List;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 418
    :cond_0
    const-string v1, "L"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    const-string v1, ";"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    const/16 v1, 0x2f

    const/16 v3, 0x2e

    .line 419
    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 420
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_2
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1, p0}, Lcn/mhook/protect/DexStringEncrypt;->prefixMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    :cond_3
    if-nez p1, :cond_7

    .line 421
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_0

    .line 422
    :cond_4
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p2, p0}, Lcn/mhook/protect/DexStringEncrypt;->prefixMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_5

    return v2

    :cond_6
    return v0

    :cond_7
    :goto_0
    return v2
.end method

.method private static classIndex(Ljava/lang/String;)I
    .locals 3

    .line 542
    const-string v0, ".dex"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const-string v0, "classes"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 543
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x4

    const/4 v2, 0x7

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 544
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 546
    :cond_1
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_2
    :goto_0
    return v1
.end method

.method private static convert(Lorg/jf/dexlib2/iface/instruction/Instruction;ILorg/jf/dexlib2/builder/MethodImplementationBuilder;)Lorg/jf/dexlib2/builder/BuilderInstruction;
    .locals 9

    .line 323
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    .line 324
    instance-of v0, p0, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;

    goto :goto_0

    :cond_0
    move-object v0, v2

    .line 325
    :goto_0
    instance-of v3, p0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    if-eqz v3, :cond_1

    move-object v3, p0

    check-cast v3, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    goto :goto_1

    :cond_1
    move-object v3, v2

    .line 326
    :goto_1
    sget-object v4, Lcn/mhook/protect/DexStringEncrypt$2;->$SwitchMap$org$jf$dexlib2$Format:[I

    iget-object v5, v1, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    invoke-virtual {v5}, Lorg/jf/dexlib2/Format;->ordinal()I

    move-result v5

    aget v4, v4, v5

    const-string v5, "L"

    packed-switch v4, :pswitch_data_0

    return-object v2

    .line 372
    :pswitch_0
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/SparseSwitchPayload;

    .line 373
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 374
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/SparseSwitchPayload;->getSwitchElements()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/SwitchElement;

    .line 375
    new-instance v2, Lorg/jf/dexlib2/builder/SwitchLabelElement;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/SwitchElement;->getKey()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/SwitchElement;->getOffset()I

    move-result v1

    add-int/2addr v1, p1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Lorg/jf/dexlib2/builder/SwitchLabelElement;-><init>(ILorg/jf/dexlib2/builder/Label;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 376
    :cond_2
    new-instance p0, Lorg/jf/dexlib2/builder/instruction/BuilderSparseSwitchPayload;

    invoke-direct {p0, v0}, Lorg/jf/dexlib2/builder/instruction/BuilderSparseSwitchPayload;-><init>(Ljava/util/List;)V

    return-object p0

    .line 364
    :pswitch_1
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/PackedSwitchPayload;

    .line 365
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/PackedSwitchPayload;->getSwitchElements()Ljava/util/List;

    move-result-object p0

    .line 366
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 367
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    goto :goto_3

    :cond_3
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/SwitchElement;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/SwitchElement;->getKey()I

    move-result v2

    .line 368
    :goto_3
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/SwitchElement;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/SwitchElement;->getOffset()I

    move-result v1

    add-int/2addr v1, p1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 369
    :cond_4
    new-instance p0, Lorg/jf/dexlib2/builder/instruction/BuilderPackedSwitchPayload;

    invoke-direct {p0, v2, v0}, Lorg/jf/dexlib2/builder/instruction/BuilderPackedSwitchPayload;-><init>(ILjava/util/List;)V

    return-object p0

    .line 360
    :pswitch_2
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;

    .line 361
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderArrayPayload;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;->getElementWidth()I

    move-result p2

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;->getArrayElements()Ljava/util/List;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Lorg/jf/dexlib2/builder/instruction/BuilderArrayPayload;-><init>(ILjava/util/List;)V

    return-object p1

    .line 358
    :pswitch_3
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction51l;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p2

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/WideLiteralInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/WideLiteralInstruction;->getWideLiteral()J

    move-result-wide v2

    invoke-direct {p1, v1, p2, v2, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction51l;-><init>(Lorg/jf/dexlib2/Opcode;IJ)V

    return-object p1

    .line 355
    :pswitch_4
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;

    .line 356
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result p2

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getRegisterCount()I

    move-result p0

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/protect/DexStringEncrypt;->immRef(Lorg/jf/dexlib2/iface/reference/Reference;)Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v0

    invoke-direct {p1, v1, p2, p0, v0}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    return-object p1

    .line 350
    :pswitch_5
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;

    .line 351
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterCount()I

    move-result v2

    move-object p1, v3

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v3

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v4

    .line 352
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v5

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result v6

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result v7

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->immRef(Lorg/jf/dexlib2/iface/reference/Reference;)Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v8

    invoke-direct/range {v0 .. v8}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    return-object v0

    .line 348
    :pswitch_6
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction32x;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p2

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regB(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p0

    invoke-direct {p1, v1, p2, p0}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction32x;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    return-object p1

    .line 347
    :pswitch_7
    new-instance v2, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31t;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result v0

    add-int/2addr p1, v0

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    move-result-object p1

    invoke-direct {v2, v1, p0, p1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31t;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/builder/Label;)V

    return-object v2

    .line 346
    :pswitch_8
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31i;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p2

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p0

    invoke-direct {p1, v1, p2, p0}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31i;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    return-object p1

    :pswitch_9
    move-object p1, v3

    .line 345
    new-instance p2, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31c;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/protect/DexStringEncrypt;->immRef(Lorg/jf/dexlib2/iface/reference/Reference;)Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p1

    invoke-direct {p2, v1, p0, p1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    return-object p2

    .line 344
    :pswitch_a
    new-instance p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction30t;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result v0

    add-int/2addr p1, v0

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    move-result-object p1

    invoke-direct {p0, v1, p1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction30t;-><init>(Lorg/jf/dexlib2/Opcode;Lorg/jf/dexlib2/builder/Label;)V

    return-object p0

    .line 343
    :pswitch_b
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction23x;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p2

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regB(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result v0

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterC()I

    move-result p0

    invoke-direct {p1, v1, p2, v0, p0}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction23x;-><init>(Lorg/jf/dexlib2/Opcode;III)V

    return-object p1

    .line 342
    :pswitch_c
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22x;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p2

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regB(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p0

    invoke-direct {p1, v1, p2, p0}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22x;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    return-object p1

    .line 341
    :pswitch_d
    new-instance v2, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22t;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result v3

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regB(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result v0

    add-int/2addr p1, v0

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    move-result-object p1

    invoke-direct {v2, v1, v3, p0, p1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22t;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/builder/Label;)V

    return-object v2

    .line 340
    :pswitch_e
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22s;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p2

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regB(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result v0

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p0

    invoke-direct {p1, v1, p2, v0, p0}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22s;-><init>(Lorg/jf/dexlib2/Opcode;III)V

    return-object p1

    :pswitch_f
    move-object p1, v3

    .line 339
    new-instance p2, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22c;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result v0

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regB(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/protect/DexStringEncrypt;->immRef(Lorg/jf/dexlib2/iface/reference/Reference;)Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p1

    invoke-direct {p2, v1, v0, p0, p1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22c;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    return-object p2

    .line 338
    :pswitch_10
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22b;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p2

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regB(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result v0

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p0

    invoke-direct {p1, v1, p2, v0, p0}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22b;-><init>(Lorg/jf/dexlib2/Opcode;III)V

    return-object p1

    .line 337
    :pswitch_11
    new-instance v2, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21t;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result v0

    add-int/2addr p1, v0

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    move-result-object p1

    invoke-direct {v2, v1, p0, p1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21t;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/builder/Label;)V

    return-object v2

    .line 336
    :pswitch_12
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21s;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p2

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p0

    invoke-direct {p1, v1, p2, p0}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21s;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    return-object p1

    .line 335
    :pswitch_13
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21lh;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p2

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/WideLiteralInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/WideLiteralInstruction;->getWideLiteral()J

    move-result-wide v2

    invoke-direct {p1, v1, p2, v2, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21lh;-><init>(Lorg/jf/dexlib2/Opcode;IJ)V

    return-object p1

    .line 334
    :pswitch_14
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21ih;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p2

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p0

    invoke-direct {p1, v1, p2, p0}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21ih;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    return-object p1

    :pswitch_15
    move-object p1, v3

    .line 333
    new-instance p2, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/protect/DexStringEncrypt;->immRef(Lorg/jf/dexlib2/iface/reference/Reference;)Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p1

    invoke-direct {p2, v1, p0, p1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    return-object p2

    .line 332
    :pswitch_16
    new-instance p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction20t;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result v0

    add-int/2addr p1, v0

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    move-result-object p1

    invoke-direct {p0, v1, p1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction20t;-><init>(Lorg/jf/dexlib2/Opcode;Lorg/jf/dexlib2/builder/Label;)V

    return-object p0

    .line 331
    :pswitch_17
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction12x;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p2

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regB(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p0

    invoke-direct {p1, v1, p2, p0}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction12x;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    return-object p1

    .line 330
    :pswitch_18
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p0

    invoke-direct {p1, v1, p0}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    return-object p1

    .line 329
    :pswitch_19
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;

    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p2

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p0

    invoke-direct {p1, v1, p2, p0}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    return-object p1

    .line 328
    :pswitch_1a
    new-instance p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10t;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result v0

    add-int/2addr p1, v0

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    move-result-object p1

    invoke-direct {p0, v1, p1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10t;-><init>(Lorg/jf/dexlib2/Opcode;Lorg/jf/dexlib2/builder/Label;)V

    return-object p0

    .line 327
    :pswitch_1b
    new-instance p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;

    invoke-direct {p0, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lorg/jf/dexlib2/Opcode;)V

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static dec()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;
    .locals 5

    .line 131
    new-instance v0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    sget-object v1, Lcn/mhook/protect/DexStringEncrypt;->STRDEC_CLASS:Ljava/lang/String;

    .line 132
    const-string v2, "Ljava/lang/String;"

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, "d"

    invoke-direct {v0, v1, v4, v3, v2}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    return-object v0
.end method

.method static enc(Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    .line 438
    :try_start_0
    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    const/4 v1, 0x4

    .line 439
    new-array v2, v1, [B

    .line 440
    sget-object v3, Lcn/mhook/protect/DexStringEncrypt;->RND:Ljava/security/SecureRandom;

    invoke-virtual {v3, v2}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 441
    array-length v3, v0

    invoke-static {v2, v3}, Lcn/mhook/protect/DexStringEncrypt;->keystream([BI)[B

    move-result-object v3

    .line 442
    array-length v4, v0

    new-array v5, v4, [B

    const/4 v6, 0x0

    move v7, v6

    .line 443
    :goto_0
    array-length v8, v0

    if-ge v7, v8, :cond_0

    .line 444
    aget-byte v8, v0, v7

    and-int/lit16 v8, v8, 0xff

    .line 445
    aget-byte v9, v3, v7

    and-int/lit16 v9, v9, 0xff

    xor-int/2addr v8, v9

    mul-int/lit8 v9, v7, 0x7

    and-int/lit16 v9, v9, 0xff

    add-int/2addr v8, v9

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    .line 447
    aput-byte v8, v5, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v4, 0x4

    .line 449
    new-array v0, v0, [B

    .line 450
    invoke-static {v2, v6, v0, v6, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 451
    invoke-static {v5, v6, v0, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 452
    invoke-static {v0}, Lcn/mhook/protect/DexStringEncrypt;->b64([B)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p0
.end method

.method public static encryptApk(Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcn/mhook/npatch/IProgress;)Ljava/io/File;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 140
    new-instance p3, Ljava/io/File;

    const-string v0, "protect_obf.apk"

    invoke-direct {p3, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 141
    invoke-static {p2}, Lcn/mhook/protect/DexStringEncrypt;->readFile(Ljava/io/File;)[B

    move-result-object p1

    .line 142
    new-instance v7, Ljava/util/zip/ZipFile;

    invoke-direct {v7, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 143
    :try_start_0
    new-instance v2, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;

    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, p0}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 144
    :try_start_1
    new-instance v1, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v1, v2}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/high16 p0, 0x10000

    .line 145
    :try_start_2
    new-array v6, p0, [B

    .line 146
    invoke-virtual {v7}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 147
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object p2

    move-object v3, p2

    check-cast v3, Ljava/util/zip/ZipEntry;

    .line 148
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    .line 150
    invoke-static {v4}, Lcn/mhook/protect/DexStringEncrypt;->classIndex(Ljava/lang/String;)I

    move-result p2

    if-lez p2, :cond_0

    const/4 p2, 0x0

    .line 151
    filled-new-array {p2}, [I

    move-result-object p2

    .line 152
    new-instance v0, Lcn/mhook/protect/DexStringEncrypt$$ExternalSyntheticLambda0;

    invoke-direct {v0, v7, v3, p2}, Lcn/mhook/protect/DexStringEncrypt$$ExternalSyntheticLambda0;-><init>(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;[I)V

    invoke-static {v0}, Lcn/mhook/protect/DexStringEncrypt;->safe(Lcn/mhook/protect/DexStringEncrypt$Throwing;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    if-eqz p2, :cond_0

    goto :goto_1

    :cond_0
    const/4 p2, 0x0

    :goto_1
    move-object v5, p2

    .line 155
    invoke-static/range {v1 .. v7}, Lcn/mhook/protect/DexStringEncrypt;->writeEntry(Ljava/util/zip/ZipOutputStream;Lcn/mhook/protect/ProtectEngine$CountingOutputStream;Ljava/util/zip/ZipEntry;Ljava/lang/String;[B[BLjava/util/zip/ZipFile;)V

    goto :goto_0

    .line 157
    :cond_1
    const-string p0, "classesExtra.dex"

    invoke-static {v1, p0, p1}, Lcn/mhook/protect/DexStringEncrypt;->writeRaw(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 158
    :try_start_3
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v2}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    invoke-virtual {v7}, Ljava/util/zip/ZipFile;->close()V

    return-object p3

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 142
    :try_start_5
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object p1, v0

    :try_start_6
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    move-object p0, v0

    :try_start_7
    invoke-virtual {v2}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    move-object p1, v0

    :try_start_8
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception v0

    move-object p0, v0

    :try_start_9
    invoke-virtual {v7}, Ljava/util/zip/ZipFile;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p0
.end method

.method private static immRef(Lorg/jf/dexlib2/iface/reference/Reference;)Lorg/jf/dexlib2/iface/reference/Reference;
    .locals 4

    .line 391
    instance-of v0, p0, Lorg/jf/dexlib2/iface/reference/StringReference;

    if-eqz v0, :cond_0

    new-instance v0, Lorg/jf/dexlib2/immutable/reference/ImmutableStringReference;

    check-cast p0, Lorg/jf/dexlib2/iface/reference/StringReference;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/StringReference;->getString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/immutable/reference/ImmutableStringReference;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 392
    :cond_0
    instance-of v0, p0, Lorg/jf/dexlib2/iface/reference/TypeReference;

    if-eqz v0, :cond_1

    new-instance v0, Lorg/jf/dexlib2/immutable/reference/ImmutableTypeReference;

    check-cast p0, Lorg/jf/dexlib2/iface/reference/TypeReference;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/jf/dexlib2/immutable/reference/ImmutableTypeReference;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 393
    :cond_1
    instance-of v0, p0, Lorg/jf/dexlib2/iface/reference/FieldReference;

    if-eqz v0, :cond_2

    .line 394
    check-cast p0, Lorg/jf/dexlib2/iface/reference/FieldReference;

    .line 395
    new-instance v0, Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 397
    :cond_2
    instance-of v0, p0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    if-eqz v0, :cond_3

    .line 398
    check-cast p0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 399
    new-instance v0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v3

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, v2, v3, p0}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    return-object v0

    :cond_3
    return-object p0
.end method

.method static keystream([BI)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 459
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    const/16 v1, 0x24

    .line 460
    new-array v1, v1, [B

    .line 461
    sget-object v2, Lcn/mhook/protect/DexStringEncrypt;->KEY:[B

    const/4 v3, 0x0

    const/16 v4, 0x20

    invoke-static {v2, v3, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v2, 0x4

    .line 462
    invoke-static {p0, v3, v1, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 463
    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 464
    new-array v1, p1, [B

    move v2, v3

    :goto_0
    if-ge v2, p1, :cond_0

    .line 467
    array-length v4, p0

    sub-int v5, p1, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 468
    invoke-static {p0, v3, v1, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v2, v4

    .line 470
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method static synthetic lambda$encryptApk$0(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;[I)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 152
    invoke-static {p0, p1}, Lcn/mhook/protect/DexStringEncrypt;->readAll(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)[B

    move-result-object p0

    const/4 p1, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v1, p1, p2, v0}, Lcn/mhook/protect/DexStringEncrypt;->obfuscateDex([BZZ[I[I)[B

    move-result-object p0

    return-object p0
.end method

.method public static obfuscateDex([BZZZLjava/lang/String;Ljava/lang/String;[I[I)[B
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v3, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    move-object/from16 v8, p7

    .line 171
    invoke-static/range {v0 .. v8}, Lcn/mhook/protect/DexStringEncrypt;->obfuscateDex([BZZZZLjava/lang/String;Ljava/lang/String;[I[I)[B

    move-result-object p0

    return-object p0
.end method

.method public static obfuscateDex([BZZZZLjava/lang/String;Ljava/lang/String;[I[I)[B
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 178
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[B)V

    const/4 p0, 0x0

    .line 179
    filled-new-array {p0}, [I

    move-result-object v8

    filled-new-array {p0}, [I

    move-result-object v9

    .line 180
    invoke-static/range {p5 .. p5}, Lcn/mhook/protect/DexStringEncrypt;->split(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-static/range {p6 .. p6}, Lcn/mhook/protect/DexStringEncrypt;->split(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 181
    new-instance v10, Lorg/jf/dexlib2/rewriter/DexRewriter;

    new-instance v1, Lcn/mhook/protect/DexStringEncrypt$1;

    move v5, p1

    move v6, p2

    move v7, p3

    move v2, p4

    invoke-direct/range {v1 .. v9}, Lcn/mhook/protect/DexStringEncrypt$1;-><init>(ZLjava/util/List;Ljava/util/List;ZZZ[I[I)V

    invoke-direct {v10, v1}, Lorg/jf/dexlib2/rewriter/DexRewriter;-><init>(Lorg/jf/dexlib2/rewriter/RewriterModule;)V

    .line 188
    invoke-virtual {v10}, Lorg/jf/dexlib2/rewriter/DexRewriter;->getDexFileRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object p1

    invoke-interface {p1, v0}, Lorg/jf/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/jf/dexlib2/iface/DexFile;

    .line 189
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 190
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/DexFile;->getClasses()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/ClassDef;

    .line 191
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/ClassDef;->getMethods()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/Method;

    goto :goto_1

    .line 193
    :cond_0
    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 195
    :cond_1
    aget p3, v8, p0

    if-nez p3, :cond_2

    aget v0, v9, p0

    if-nez v0, :cond_2

    const/4 p0, 0x0

    return-object p0

    :cond_2
    if-eqz p7, :cond_3

    .line 196
    aput p3, p7, p0

    :cond_3
    if-eqz p8, :cond_4

    .line 197
    aget p3, v9, p0

    aput p3, p8, p0

    .line 198
    :cond_4
    const-string/jumbo p0, "strdex"

    const-string p3, ".dex"

    invoke-static {p0, p3}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 200
    :try_start_0
    new-instance p3, Lorg/jf/dexlib2/writer/pool/DexPool;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/DexFile;->getOpcodes()Lorg/jf/dexlib2/Opcodes;

    move-result-object p1

    invoke-direct {p3, p1}, Lorg/jf/dexlib2/writer/pool/DexPool;-><init>(Lorg/jf/dexlib2/Opcodes;)V

    .line 201
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/jf/dexlib2/iface/ClassDef;

    invoke-virtual {p3, p2}, Lorg/jf/dexlib2/writer/pool/DexPool;->internClass(Lorg/jf/dexlib2/iface/ClassDef;)V

    goto :goto_2

    .line 202
    :cond_5
    new-instance p1, Lorg/jf/dexlib2/writer/io/FileDataStore;

    invoke-direct {p1, p0}, Lorg/jf/dexlib2/writer/io/FileDataStore;-><init>(Ljava/io/File;)V

    invoke-virtual {p3, p1}, Lorg/jf/dexlib2/writer/pool/DexPool;->writeTo(Lorg/jf/dexlib2/writer/io/DexDataStore;)V

    .line 203
    invoke-static {p0}, Lcn/mhook/protect/DexStringEncrypt;->readFile(Ljava/io/File;)[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 205
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-object p1

    :catchall_0
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 206
    throw p1
.end method

.method public static obfuscateDex([BZZ[I[I)[B
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 164
    const-string v5, ""

    const-string v6, ""

    const/4 v3, 0x0

    const/4 v4, 0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v7, p3

    move-object v8, p4

    invoke-static/range {v0 .. v8}, Lcn/mhook/protect/DexStringEncrypt;->obfuscateDex([BZZZZLjava/lang/String;Ljava/lang/String;[I[I)[B

    move-result-object p0

    return-object p0
.end method

.method private static prefixMatch(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 427
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 428
    :goto_0
    const-string v0, "*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 429
    :cond_0
    :goto_1
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 430
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v1

    :cond_2
    return v2
.end method

.method private static readAll(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 553
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0

    .line 554
    :try_start_0
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v0, 0x10000

    .line 555
    new-array v0, v0, [B

    .line 557
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 558
    :cond_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    .line 559
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_1
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_2

    .line 553
    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p1
.end method

.method private static readFile(Ljava/io/File;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 563
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 564
    :try_start_0
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v1, 0x10000

    .line 565
    new-array v1, v1, [B

    .line 567
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 568
    :cond_0
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 569
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 563
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method

.method private static regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I
    .locals 0

    .line 383
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result p0

    return p0
.end method

.method private static regB(Lorg/jf/dexlib2/iface/instruction/Instruction;)I
    .locals 0

    .line 387
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result p0

    return p0
.end method

.method public static resetKey()V
    .locals 1

    const/16 v0, 0x20

    .line 122
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcn/mhook/protect/DexStringEncrypt;->KEY:[B

    return-void

    :array_0
    .array-data 1
        0x3bt
        0x7ft
        0x12t
        -0x3ct
        -0x66t
        0x55t
        -0x20t
        0x2dt
        -0x78t
        0x61t
        0xft
        -0xdt
        0x4ct
        -0x57t
        0x17t
        0x6et
        -0x2et
        0x30t
        -0x45t
        0x74t
        0x9t
        -0x18t
        0x5dt
        -0x6dt
        0x26t
        -0x51t
        0x41t
        -0x3ft
        0x6bt
        0x18t
        -0x2t
        0x57t
    .end array-data
.end method

.method private static rewriteMethod(Lorg/jf/dexlib2/iface/Method;ZZZ[I[I)Lorg/jf/dexlib2/iface/Method;
    .locals 22

    .line 210
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_b

    .line 213
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 214
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 215
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 216
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 219
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    move v7, v6

    move v8, v7

    move v9, v8

    move v10, v9

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const/4 v12, 0x1

    if-eqz v11, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 220
    invoke-interface {v1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 221
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v2, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 222
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v13

    iget-object v13, v13, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    .line 223
    sget-object v14, Lorg/jf/dexlib2/Format;->PackedSwitchPayload:Lorg/jf/dexlib2/Format;

    if-eq v13, v14, :cond_1

    sget-object v14, Lorg/jf/dexlib2/Format;->SparseSwitchPayload:Lorg/jf/dexlib2/Format;

    if-eq v13, v14, :cond_1

    sget-object v14, Lorg/jf/dexlib2/Format;->ArrayPayload:Lorg/jf/dexlib2/Format;

    if-eq v13, v14, :cond_1

    sget-object v14, Lorg/jf/dexlib2/Format;->Format31t:Lorg/jf/dexlib2/Format;

    if-ne v13, v14, :cond_2

    :cond_1
    move v8, v12

    .line 227
    :cond_2
    sget-object v14, Lorg/jf/dexlib2/Format;->PackedSwitchPayload:Lorg/jf/dexlib2/Format;

    if-ne v13, v14, :cond_3

    .line 228
    move-object v13, v11

    check-cast v13, Lorg/jf/dexlib2/iface/instruction/formats/PackedSwitchPayload;

    invoke-interface {v13}, Lorg/jf/dexlib2/iface/instruction/formats/PackedSwitchPayload;->getSwitchElements()Ljava/util/List;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_4

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/jf/dexlib2/iface/instruction/SwitchElement;

    .line 229
    invoke-interface {v14}, Lorg/jf/dexlib2/iface/instruction/SwitchElement;->getOffset()I

    move-result v14

    add-int/2addr v14, v7

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v3, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 230
    :cond_3
    sget-object v14, Lorg/jf/dexlib2/Format;->SparseSwitchPayload:Lorg/jf/dexlib2/Format;

    if-ne v13, v14, :cond_4

    .line 231
    move-object v13, v11

    check-cast v13, Lorg/jf/dexlib2/iface/instruction/formats/SparseSwitchPayload;

    invoke-interface {v13}, Lorg/jf/dexlib2/iface/instruction/formats/SparseSwitchPayload;->getSwitchElements()Ljava/util/List;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_4

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/jf/dexlib2/iface/instruction/SwitchElement;

    .line 232
    invoke-interface {v14}, Lorg/jf/dexlib2/iface/instruction/SwitchElement;->getOffset()I

    move-result v14

    add-int/2addr v14, v7

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v3, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 234
    :cond_4
    instance-of v13, v11, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;

    if-eqz v13, :cond_5

    move-object v13, v11

    check-cast v13, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;

    invoke-interface {v13}, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result v13

    add-int/2addr v13, v7

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v3, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 235
    :cond_5
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v13

    sget-object v14, Lorg/jf/dexlib2/Opcode;->CONST_STRING:Lorg/jf/dexlib2/Opcode;

    if-eq v13, v14, :cond_6

    invoke-interface {v11}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v13

    sget-object v14, Lorg/jf/dexlib2/Opcode;->CONST_STRING_JUMBO:Lorg/jf/dexlib2/Opcode;

    if-ne v13, v14, :cond_7

    :cond_6
    move v9, v12

    .line 236
    :cond_7
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v13

    .line 237
    sget-object v14, Lorg/jf/dexlib2/Opcode;->CONST_4:Lorg/jf/dexlib2/Opcode;

    if-eq v13, v14, :cond_8

    sget-object v14, Lorg/jf/dexlib2/Opcode;->CONST_16:Lorg/jf/dexlib2/Opcode;

    if-eq v13, v14, :cond_8

    sget-object v14, Lorg/jf/dexlib2/Opcode;->CONST:Lorg/jf/dexlib2/Opcode;

    if-ne v13, v14, :cond_9

    :cond_8
    instance-of v13, v11, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    if-eqz v13, :cond_9

    move-object v13, v11

    check-cast v13, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    .line 239
    invoke-interface {v13}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result v13

    if-eqz v13, :cond_9

    move v10, v12

    .line 240
    :cond_9
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v11

    add-int/2addr v7, v11

    goto/16 :goto_0

    .line 243
    :cond_a
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getTryBlocks()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/dexlib2/iface/TryBlock;

    .line 244
    invoke-interface {v4, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 245
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/TryBlock;->getStartCodeAddress()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v3, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 246
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/TryBlock;->getStartCodeAddress()I

    move-result v13

    invoke-interface {v11}, Lorg/jf/dexlib2/iface/TryBlock;->getCodeUnitCount()I

    move-result v14

    add-int/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v3, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 247
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_b

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lorg/jf/dexlib2/iface/ExceptionHandler;

    invoke-interface {v13}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getHandlerCodeAddress()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v3, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 251
    :cond_c
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v11, v6

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    .line 252
    :cond_d
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v5

    sget-object v13, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v13}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v13

    and-int/2addr v5, v13

    if-eqz v5, :cond_e

    move v5, v6

    goto :goto_5

    :cond_e
    move v5, v12

    :goto_5
    add-int/2addr v11, v5

    if-eqz p2, :cond_f

    .line 253
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_f

    if-nez v8, :cond_f

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v5

    if-le v5, v11, :cond_f

    move v5, v12

    goto :goto_6

    :cond_f
    move v5, v6

    :goto_6
    if-eqz p1, :cond_10

    if-eqz v9, :cond_10

    move v9, v12

    goto :goto_7

    :cond_10
    move v9, v6

    :goto_7
    if-eqz p3, :cond_11

    if-eqz v10, :cond_11

    if-nez v8, :cond_11

    move v8, v12

    goto :goto_8

    :cond_11
    move v8, v6

    :goto_8
    if-nez v5, :cond_12

    if-nez v9, :cond_12

    if-nez v8, :cond_12

    goto/16 :goto_b

    .line 258
    :cond_12
    new-instance v8, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v0

    invoke-direct {v8, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;-><init>(I)V

    if-eqz v5, :cond_13

    .line 262
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;

    sget-object v9, Lorg/jf/dexlib2/Opcode;->CONST_4:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v9, v6, v12}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v8, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 263
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21t;

    sget-object v9, Lorg/jf/dexlib2/Opcode;->IF_EQZ:Lorg/jf/dexlib2/Opcode;

    const-string v10, "profDead"

    invoke-virtual {v8, v10}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    move-result-object v11

    invoke-direct {v0, v9, v6, v11}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21t;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/builder/Label;)V

    invoke-virtual {v8, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 264
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction30t;

    sget-object v9, Lorg/jf/dexlib2/Opcode;->GOTO_32:Lorg/jf/dexlib2/Opcode;

    const-string v11, "profReal"

    invoke-virtual {v8, v11}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    move-result-object v13

    invoke-direct {v0, v9, v13}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction30t;-><init>(Lorg/jf/dexlib2/Opcode;Lorg/jf/dexlib2/builder/Label;)V

    invoke-virtual {v8, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 265
    invoke-virtual {v8, v10}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    .line 266
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v9, Lorg/jf/dexlib2/Opcode;->NOP:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v9}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lorg/jf/dexlib2/Opcode;)V

    invoke-virtual {v8, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 267
    invoke-virtual {v8, v11}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    :cond_13
    move v0, v6

    move v9, v0

    .line 269
    :goto_9
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v10

    const-string v11, "L"

    if-ge v0, v10, :cond_1c

    .line 270
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 271
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    .line 272
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v3, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_14

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    :cond_14
    if-eqz p1, :cond_17

    .line 273
    invoke-interface {v10}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v11

    sget-object v14, Lorg/jf/dexlib2/Opcode;->CONST_STRING:Lorg/jf/dexlib2/Opcode;

    if-eq v11, v14, :cond_15

    invoke-interface {v10}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v11

    sget-object v14, Lorg/jf/dexlib2/Opcode;->CONST_STRING_JUMBO:Lorg/jf/dexlib2/Opcode;

    if-ne v11, v14, :cond_17

    .line 274
    :cond_15
    move-object v11, v10

    check-cast v11, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v11}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v11

    .line 275
    check-cast v10, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {v10}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v10

    .line 276
    instance-of v13, v10, Lorg/jf/dexlib2/iface/reference/StringReference;

    if-nez v13, :cond_16

    goto/16 :goto_b

    .line 277
    :cond_16
    check-cast v10, Lorg/jf/dexlib2/iface/reference/StringReference;

    invoke-interface {v10}, Lorg/jf/dexlib2/iface/reference/StringReference;->getString()Ljava/lang/String;

    move-result-object v10

    .line 278
    new-instance v13, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    sget-object v14, Lorg/jf/dexlib2/Opcode;->CONST_STRING:Lorg/jf/dexlib2/Opcode;

    new-instance v15, Lorg/jf/dexlib2/immutable/reference/ImmutableStringReference;

    .line 279
    invoke-static {v10}, Lcn/mhook/protect/DexStringEncrypt;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v15, v10}, Lorg/jf/dexlib2/immutable/reference/ImmutableStringReference;-><init>(Ljava/lang/String;)V

    invoke-direct {v13, v14, v11, v15}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 278
    invoke-virtual {v8, v13}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 280
    new-instance v10, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;

    sget-object v13, Lorg/jf/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lorg/jf/dexlib2/Opcode;

    invoke-static {}, Lcn/mhook/protect/DexStringEncrypt;->dec()Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object v14

    invoke-direct {v10, v13, v11, v12, v14}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v8, v10}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 281
    new-instance v10, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v13, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT_OBJECT:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v10, v13, v11}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v8, v10}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_c

    :cond_17
    if-eqz p3, :cond_1a

    .line 283
    invoke-interface {v10}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v11

    sget-object v14, Lorg/jf/dexlib2/Opcode;->CONST_4:Lorg/jf/dexlib2/Opcode;

    if-eq v11, v14, :cond_18

    invoke-interface {v10}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v11

    sget-object v14, Lorg/jf/dexlib2/Opcode;->CONST_16:Lorg/jf/dexlib2/Opcode;

    if-eq v11, v14, :cond_18

    .line 284
    invoke-interface {v10}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v11

    sget-object v14, Lorg/jf/dexlib2/Opcode;->CONST:Lorg/jf/dexlib2/Opcode;

    if-ne v11, v14, :cond_1a

    :cond_18
    instance-of v11, v10, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    if-eqz v11, :cond_1a

    move-object v11, v10

    check-cast v11, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    .line 285
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result v14

    if-eqz v14, :cond_1a

    .line 286
    invoke-static {v10}, Lcn/mhook/protect/DexStringEncrypt;->regA(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result v10

    .line 287
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result v11

    .line 288
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v13

    const-wide v15, 0x405f800000000000L    # 126.0

    mul-double/2addr v13, v15

    double-to-int v13, v13

    add-int/2addr v13, v12

    xor-int/2addr v11, v13

    const/16 v14, -0x8000

    if-lt v11, v14, :cond_19

    const/16 v14, 0x7fff

    if-gt v11, v14, :cond_19

    .line 291
    new-instance v14, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21s;

    sget-object v15, Lorg/jf/dexlib2/Opcode;->CONST_16:Lorg/jf/dexlib2/Opcode;

    int-to-short v11, v11

    invoke-direct {v14, v15, v10, v11}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21s;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v8, v14}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    goto :goto_a

    .line 293
    :cond_19
    new-instance v14, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31i;

    sget-object v15, Lorg/jf/dexlib2/Opcode;->CONST:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v14, v15, v10, v11}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31i;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v8, v14}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 295
    :goto_a
    new-instance v11, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22b;

    sget-object v14, Lorg/jf/dexlib2/Opcode;->XOR_INT_LIT8:Lorg/jf/dexlib2/Opcode;

    int-to-byte v13, v13

    invoke-direct {v11, v14, v10, v10, v13}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22b;-><init>(Lorg/jf/dexlib2/Opcode;III)V

    invoke-virtual {v8, v11}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 296
    aget v10, p5, v6

    add-int/2addr v10, v12

    aput v10, p5, v6

    goto :goto_c

    .line 298
    :cond_1a
    invoke-static {v10, v13, v8}, Lcn/mhook/protect/DexStringEncrypt;->convert(Lorg/jf/dexlib2/iface/instruction/Instruction;ILorg/jf/dexlib2/builder/MethodImplementationBuilder;)Lorg/jf/dexlib2/builder/BuilderInstruction;

    move-result-object v10

    if-nez v10, :cond_1b

    :goto_b
    return-object p0

    .line 300
    :cond_1b
    invoke-virtual {v8, v10}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    :goto_c
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_9

    .line 303
    :cond_1c
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    .line 304
    :cond_1d
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/TryBlock;

    .line 305
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/TryBlock;->getStartCodeAddress()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    move-result-object v2

    .line 306
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/TryBlock;->getStartCodeAddress()I

    move-result v4

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/TryBlock;->getCodeUnitCount()I

    move-result v7

    add-int/2addr v4, v7

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v3}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    move-result-object v3

    .line 307
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/ExceptionHandler;

    .line 308
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v4}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getHandlerCodeAddress()I

    move-result v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getLabel(Ljava/lang/String;)Lorg/jf/dexlib2/builder/Label;

    move-result-object v7

    .line 309
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/ExceptionHandler;->getExceptionType()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1f

    .line 310
    invoke-virtual {v8, v2, v3, v7}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addCatch(Lorg/jf/dexlib2/builder/Label;Lorg/jf/dexlib2/builder/Label;Lorg/jf/dexlib2/builder/Label;)V

    goto :goto_d

    .line 311
    :cond_1f
    invoke-virtual {v8, v4, v2, v3, v7}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addCatch(Ljava/lang/String;Lorg/jf/dexlib2/builder/Label;Lorg/jf/dexlib2/builder/Label;Lorg/jf/dexlib2/builder/Label;)V

    goto :goto_d

    .line 314
    :cond_20
    invoke-virtual {v8}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getMethodImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->of(Lorg/jf/dexlib2/iface/MethodImplementation;)Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    move-result-object v21

    .line 315
    new-instance v13, Lorg/jf/dexlib2/immutable/ImmutableMethod;

    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v14

    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v16

    .line 316
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v17

    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v18

    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getAnnotations()Ljava/util/Set;

    move-result-object v19

    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object v20

    invoke-direct/range {v13 .. v21}, Lorg/jf/dexlib2/immutable/ImmutableMethod;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Lorg/jf/dexlib2/iface/MethodImplementation;)V

    .line 317
    aget v0, p4, v6

    add-int/2addr v0, v9

    aput v0, p4, v6

    if-eqz v5, :cond_21

    .line 318
    aget v0, p5, v6

    add-int/2addr v0, v12

    aput v0, p5, v6

    :cond_21
    return-object v13
.end method

.method private static safe(Lcn/mhook/protect/DexStringEncrypt$Throwing;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/mhook/protect/DexStringEncrypt$Throwing<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 497
    :try_start_0
    invoke-interface {p0}, Lcn/mhook/protect/DexStringEncrypt$Throwing;->get()Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static setKey([B)V
    .locals 2

    if-eqz p0, :cond_0

    .line 117
    array-length v0, p0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    sput-object p0, Lcn/mhook/protect/DexStringEncrypt;->KEY:[B

    :cond_0
    return-void
.end method

.method private static split(Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 406
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_0

    goto :goto_1

    .line 408
    :cond_0
    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 409
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 410
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-object v0
.end method

.method private static writeEntry(Ljava/util/zip/ZipOutputStream;Lcn/mhook/protect/ProtectEngine$CountingOutputStream;Ljava/util/zip/ZipEntry;Ljava/lang/String;[B[BLjava/util/zip/ZipFile;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 509
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p3}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p4, :cond_0

    .line 511
    invoke-virtual {v0, v2}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    goto :goto_0

    .line 512
    :cond_0
    invoke-virtual {p2}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v3

    if-nez v3, :cond_1

    .line 513
    invoke-virtual {v0, v1}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 514
    invoke-virtual {p2}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 515
    invoke-virtual {p2}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 516
    invoke-virtual {p2}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    goto :goto_0

    .line 518
    :cond_1
    invoke-virtual {v0, v2}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 520
    :goto_0
    invoke-virtual {p1}, Lcn/mhook/protect/ProtectEngine$CountingOutputStream;->count()J

    move-result-wide v2

    invoke-static {v2, v3, v0, p3}, Lcn/mhook/protect/ProtectEngine;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;)V

    .line 521
    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    if-eqz p4, :cond_2

    .line 523
    invoke-virtual {p0, p4}, Ljava/util/zip/ZipOutputStream;->write([B)V

    goto :goto_2

    .line 525
    :cond_2
    invoke-virtual {p6, p2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p1

    .line 527
    :goto_1
    :try_start_0
    invoke-virtual {p1, p5}, Ljava/io/InputStream;->read([B)I

    move-result p2

    const/4 p3, -0x1

    if-eq p2, p3, :cond_3

    invoke-virtual {p0, p5, v1, p2}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_3
    if-eqz p1, :cond_4

    .line 528
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 530
    :cond_4
    :goto_2
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    return-void

    :catchall_0
    move-exception p0

    if-eqz p1, :cond_5

    .line 525
    :try_start_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_3
    throw p0
.end method

.method private static writeRaw(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 534
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    const/16 p1, 0x8

    .line 535
    invoke-virtual {v0, p1}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 536
    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 537
    invoke-virtual {p0, p2}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 538
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    return-void
.end method
