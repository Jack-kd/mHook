.class public final Lcn/mhook/protect/DexVmp;
.super Ljava/lang/Object;
.source "DexVmp.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/protect/DexVmp$Result;
    }
.end annotation


# static fields
.field private static final OP_ADD:I = 0x3

.field private static final OP_ADD64:I = 0x61

.field private static final OP_ADD_LIT:I = 0x50

.field private static final OP_AGET:I = 0x71

.field private static final OP_AND:I = 0x6

.field private static final OP_AND64:I = 0x64

.field private static final OP_AND_LIT:I = 0x54

.field private static final OP_APUT:I = 0x72

.field private static final OP_ARRAYLEN:I = 0x73

.field private static final OP_CALL:I = 0x82

.field private static final OP_CMP_LONG:I = 0x6c

.field private static final OP_CONST:I = 0x1

.field private static final OP_CONST_STR:I = 0x90

.field private static final OP_END:I = 0x0

.field private static final OP_FILLARRAY:I = 0x81

.field private static final OP_GOTO:I = 0x26

.field private static final OP_IF_EQ:I = 0x40

.field private static final OP_IF_EQZ:I = 0x20

.field private static final OP_IF_GE:I = 0x43

.field private static final OP_IF_GEZ:I = 0x23

.field private static final OP_IF_GT:I = 0x44

.field private static final OP_IF_GTZ:I = 0x24

.field private static final OP_IF_LE:I = 0x45

.field private static final OP_IF_LEZ:I = 0x25

.field private static final OP_IF_LT:I = 0x42

.field private static final OP_IF_LTZ:I = 0x22

.field private static final OP_IF_NE:I = 0x41

.field private static final OP_IF_NEZ:I = 0x21

.field private static final OP_INT_PARSE:I = 0x95

.field private static final OP_INT_TO_BYTE:I = 0x74

.field private static final OP_INT_TO_CHAR:I = 0x75

.field private static final OP_INT_TO_LONG:I = 0x6d

.field private static final OP_INT_TO_SHORT:I = 0x76

.field private static final OP_INVOKE_BUILTIN:I = 0x80

.field private static final OP_LONG_TO_INT:I = 0x6e

.field private static final OP_MOVE:I = 0x2

.field private static final OP_MUL:I = 0x5

.field private static final OP_MUL64:I = 0x63

.field private static final OP_MUL_LIT:I = 0x53

.field private static final OP_NEG:I = 0x9

.field private static final OP_NEG64:I = 0x6a

.field private static final OP_NEWARRAY:I = 0x70

.field private static final OP_NOT:I = 0x13

.field private static final OP_NOT64:I = 0x6b

.field private static final OP_OR:I = 0x7

.field private static final OP_OR64:I = 0x65

.field private static final OP_OR_LIT:I = 0x55

.field private static final OP_RET:I = 0x30

.field private static final OP_RET_LONG:I = 0x32

.field private static final OP_RET_VOID:I = 0x31

.field private static final OP_RSUB_LIT:I = 0x52

.field private static final OP_SHL:I = 0xa

.field private static final OP_SHL64:I = 0x67

.field private static final OP_SHL_LIT:I = 0x57

.field private static final OP_SHR:I = 0xb

.field private static final OP_SHR64:I = 0x68

.field private static final OP_SHR_LIT:I = 0x58

.field private static final OP_STR_CAT:I = 0x93

.field private static final OP_STR_CHARAT:I = 0x94

.field private static final OP_STR_CMP:I = 0x97

.field private static final OP_STR_EQ:I = 0x92

.field private static final OP_STR_LEN:I = 0x91

.field private static final OP_STR_VALOF:I = 0x96

.field private static final OP_SUB:I = 0x4

.field private static final OP_SUB64:I = 0x62

.field private static final OP_SUB_LIT:I = 0x51

.field private static final OP_USHR:I = 0xc

.field private static final OP_USHR64:I = 0x69

.field private static final OP_USHR_LIT:I = 0x59

.field private static final OP_XOR:I = 0x8

.field private static final OP_XOR64:I = 0x66

.field private static final OP_XOR_LIT:I = 0x56

.field private static final VMP:Ljava/lang/String; = "Lcn/mhook/protect/rt/Vmp;"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static allowed(Ljava/lang/String;ZLjava/util/List;Ljava/util/List;)Z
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

    if-eqz p0, :cond_3

    .line 765
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 766
    :cond_0
    const-string v1, "Landroid/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "Ljava/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "Ldalvik/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "Lorg/"

    .line 767
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "Lkotlin/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "Lcom/android/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "Landroidx/"

    .line 768
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "Lcn/mhook/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 769
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x2f

    const/16 v3, 0x2e

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    if-nez p1, :cond_2

    .line 770
    invoke-static {p0, p2}, Lcn/mhook/protect/DexVmp;->matchPrefix(Ljava/lang/String;Ljava/util/List;)Z

    move-result p1

    if-nez p1, :cond_2

    return v0

    .line 771
    :cond_2
    invoke-static {p0, p3}, Lcn/mhook/protect/DexVmp;->matchPrefix(Ljava/lang/String;Ljava/util/List;)Z

    move-result p0

    xor-int/2addr p0, v2

    return p0

    :cond_3
    :goto_0
    return v0
.end method

.method private static argRegisters(Lorg/jf/dexlib2/iface/instruction/Instruction;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/iface/instruction/Instruction;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 435
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 436
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    iget-object v1, v1, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    sget-object v2, Lorg/jf/dexlib2/Format;->Format35c:Lorg/jf/dexlib2/Format;

    if-ne v1, v2, :cond_4

    .line 437
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;

    .line 438
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterCount()I

    move-result v1

    if-lez v1, :cond_0

    .line 439
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const/4 v2, 0x1

    if-le v1, v2, :cond_1

    .line 440
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    const/4 v2, 0x2

    if-le v1, v2, :cond_2

    .line 441
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    const/4 v2, 0x3

    if-le v1, v2, :cond_3

    .line 442
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    const/4 v2, 0x4

    if-le v1, v2, :cond_5

    .line 443
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 444
    :cond_4
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    iget-object v1, v1, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    sget-object v2, Lorg/jf/dexlib2/Format;->Format3rc:Lorg/jf/dexlib2/Format;

    if-ne v1, v2, :cond_5

    .line 445
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;

    const/4 v1, 0x0

    .line 446
    :goto_0
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getRegisterCount()I

    move-result v2

    if-ge v1, v2, :cond_5

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result v2

    add-int/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return-object v0
.end method

.method private static builtinId(Lorg/jf/dexlib2/iface/instruction/Instruction;)I
    .locals 7

    .line 409
    instance-of v0, p0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 410
    :cond_0
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    .line 411
    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_STATIC:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v2, :cond_1

    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v2, :cond_1

    return v1

    .line 412
    :cond_1
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p0

    .line 413
    instance-of v0, p0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    if-nez v0, :cond_2

    return v1

    .line 414
    :cond_2
    check-cast p0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 415
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object p0

    .line 416
    const-string v3, "Ljava/lang/Math;"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 417
    const-string v3, "I"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "max"

    const-string v5, "min"

    const-string v6, "abs"

    if-eqz v3, :cond_5

    .line 418
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 p0, 0x0

    return p0

    .line 419
    :cond_3
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 p0, 0x1

    return p0

    .line 420
    :cond_4
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const/4 p0, 0x2

    return p0

    .line 422
    :cond_5
    const-string v3, "J"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 423
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    const/4 p0, 0x3

    return p0

    .line 424
    :cond_6
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const/4 p0, 0x4

    return p0

    .line 425
    :cond_7
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x5

    return p0

    .line 428
    :cond_8
    const-string p0, "Ljava/lang/Integer;"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const-string v3, "bitCount"

    if-eqz p0, :cond_9

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    const/4 p0, 0x6

    return p0

    .line 429
    :cond_9
    const-string p0, "Ljava/lang/Long;"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    const/4 p0, 0x7

    return p0

    .line 430
    :cond_a
    const-string p0, "Ljava/lang/System;"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const-string p0, "arraycopy"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/16 p0, 0x8

    return p0

    :cond_b
    return v1
.end method

.method private static eligibleTarget(Lorg/jf/dexlib2/iface/instruction/Instruction;Ljava/util/Set;Ljava/util/Map;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/iface/instruction/Instruction;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 207
    instance-of v0, p0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 208
    :cond_0
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    .line 209
    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_STATIC:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v2, :cond_1

    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v2, :cond_1

    return-object v1

    .line 210
    :cond_1
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p0

    .line 211
    instance-of v0, p0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    if-nez v0, :cond_2

    return-object v1

    .line 212
    :cond_2
    check-cast p0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 213
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x7c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0x28

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 214
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x2c

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_3
    const/16 v2, 0x29

    .line 215
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 217
    invoke-interface {p2, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    return-object p0

    :cond_4
    return-object v1
.end method

.method private static emitBuiltin(Lorg/jf/dexlib2/iface/instruction/Instruction;ILjava/io/ByteArrayOutputStream;)I
    .locals 2

    .line 754
    invoke-static {p0}, Lcn/mhook/protect/DexVmp;->builtinId(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result v0

    .line 755
    invoke-static {p0}, Lcn/mhook/protect/DexVmp;->argRegisters(Lorg/jf/dexlib2/iface/instruction/Instruction;)Ljava/util/List;

    move-result-object p0

    const/16 v1, 0x80

    .line 756
    invoke-virtual {p2, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 v0, v0, 0xff

    .line 757
    invoke-virtual {p2, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 p1, p1, 0xff

    .line 758
    invoke-virtual {p2, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 759
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p2, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 760
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p2, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_0

    .line 761
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    add-int/lit8 p0, p0, 0x4

    return p0
.end method

.method private static emitCall(Lorg/jf/dexlib2/iface/instruction/Instruction;IILjava/io/ByteArrayOutputStream;)I
    .locals 1

    .line 306
    invoke-static {p0}, Lcn/mhook/protect/DexVmp;->argRegisters(Lorg/jf/dexlib2/iface/instruction/Instruction;)Ljava/util/List;

    move-result-object p0

    const/16 v0, 0x82

    .line 307
    invoke-virtual {p3, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 p1, p1, 0xff

    .line 308
    invoke-virtual {p3, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 p1, p2, 0xff

    .line 309
    invoke-virtual {p3, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 310
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p3, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 311
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    and-int/lit16 p2, p2, 0xff

    invoke-virtual {p3, p2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_0

    .line 312
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    add-int/lit8 p0, p0, 0x4

    return p0
.end method

.method private static emitConstStr(Lorg/jf/dexlib2/iface/instruction/Instruction;Ljava/io/ByteArrayOutputStream;)I
    .locals 2

    .line 369
    :try_start_0
    move-object v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v0

    .line 370
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/reference/StringReference;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/StringReference;->getString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    const/16 v1, 0x90

    .line 371
    invoke-virtual {p1, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 v0, v0, 0xff

    .line 372
    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 373
    array-length v0, p0

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 374
    array-length v0, p0

    shr-int/lit8 v0, v0, 0x8

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 375
    invoke-virtual {p1, p0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 376
    array-length p0, p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 p0, p0, 0x4

    return p0

    :catchall_0
    const/4 p0, -0x1

    return p0
.end method

.method private static emitFill(Lorg/jf/dexlib2/iface/instruction/Instruction;Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;Ljava/io/ByteArrayOutputStream;)I
    .locals 8

    .line 391
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result p0

    .line 392
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;->getArrayElements()Ljava/util/List;

    move-result-object v0

    .line 393
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 394
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;->getElementWidth()I

    move-result p1

    const/16 v2, 0x81

    .line 395
    invoke-virtual {p2, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 p0, p0, 0xff

    .line 396
    invoke-virtual {p2, p0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 p0, v1, 0xff

    .line 397
    invoke-virtual {p2, p0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 p0, v1, 0x8

    and-int/lit16 p0, p0, 0xff

    .line 398
    invoke-virtual {p2, p0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 p0, p1, 0xff

    .line 399
    invoke-virtual {p2, p0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 400
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    const/16 v0, 0x8

    if-eqz p1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    .line 401
    instance-of v2, p1, Ljava/lang/Number;

    if-eqz v2, :cond_1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    goto :goto_0

    .line 402
    :cond_1
    instance-of v2, p1, Ljava/lang/Character;

    if-eqz v2, :cond_2

    check-cast p1, Ljava/lang/Character;

    invoke-virtual {p1}, Ljava/lang/Character;->charValue()C

    move-result p1

    int-to-long v2, p1

    goto :goto_0

    :cond_2
    const-wide/16 v2, 0x0

    :goto_0
    const/4 p1, 0x0

    :goto_1
    if-ge p1, v0, :cond_0

    mul-int/lit8 v4, p1, 0x8

    shr-long v4, v2, v4

    const-wide/16 v6, 0xff

    and-long/2addr v4, v6

    long-to-int v4, v4

    .line 403
    invoke-virtual {p2, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_3
    mul-int/2addr v1, v0

    add-int/lit8 v1, v1, 0x5

    return v1
.end method

.method private static emitStr(IILjava/util/List;Ljava/io/ByteArrayOutputStream;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/io/ByteArrayOutputStream;",
            ")I"
        }
    .end annotation

    .line 383
    invoke-static {p0}, Lcn/mhook/protect/DexVmp;->strArgCount(I)I

    move-result v0

    .line 384
    invoke-virtual {p3, p0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 p0, p1, 0xff

    .line 385
    invoke-virtual {p3, p0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/4 p0, 0x0

    :goto_0
    if-ge p0, v0, :cond_0

    .line 386
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge p0, p1, :cond_0

    invoke-interface {p2, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p3, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, 0x2

    return v0
.end method

.method private static encode(Lorg/jf/dexlib2/iface/instruction/Instruction;IILjava/util/Map;Ljava/io/ByteArrayOutputStream;)I
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/iface/instruction/Instruction;",
            "II",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/io/ByteArrayOutputStream;",
            ")I"
        }
    .end annotation

    move-object/from16 v0, p3

    move-object/from16 v1, p4

    .line 527
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v2

    .line 529
    sget-object v3, Lcn/mhook/protect/DexVmp$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-virtual {v2}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result v4

    aget v3, v3, v4

    const/16 v6, 0x30

    const/16 v7, 0x7fff

    const/16 v8, -0x8000

    const/16 v9, 0xa

    const/4 v10, 0x5

    const/4 v11, 0x2

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x4

    const/4 v15, -0x1

    const-wide/16 v16, 0xff

    const/16 v4, 0x8

    const/4 v5, 0x3

    packed-switch v3, :pswitch_data_0

    return v15

    :pswitch_0
    const/16 v0, 0x31

    .line 746
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return v13

    :pswitch_1
    const/16 v0, 0x73

    .line 655
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 656
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 657
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return v5

    :pswitch_2
    const/16 v0, 0x72

    .line 648
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 649
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterB()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 650
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterC()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 651
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterA()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return v14

    :pswitch_3
    const/16 v0, 0x71

    .line 641
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 642
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterA()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 643
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterB()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 644
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterC()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return v14

    .line 630
    :pswitch_4
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    .line 631
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/reference/TypeReference;

    .line 632
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object v0

    .line 633
    const-string v2, "[I"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "[J"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "[S"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "[C"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "[B"

    .line 634
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "[Z"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return v15

    :cond_0
    const/16 v0, 0x70

    .line 635
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 636
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterA()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 637
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return v5

    .line 623
    :pswitch_5
    sget-object v0, Lorg/jf/dexlib2/Opcode;->INT_TO_BYTE:Lorg/jf/dexlib2/Opcode;

    if-ne v2, v0, :cond_1

    const/16 v0, 0x74

    goto :goto_0

    :cond_1
    sget-object v0, Lorg/jf/dexlib2/Opcode;->INT_TO_CHAR:Lorg/jf/dexlib2/Opcode;

    if-ne v2, v0, :cond_2

    const/16 v0, 0x75

    goto :goto_0

    :cond_2
    const/16 v0, 0x76

    .line 624
    :goto_0
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 625
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 626
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return v5

    .line 726
    :pswitch_6
    move-object/from16 v2, p0

    check-cast v2, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result v2

    add-int v2, p1, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_3

    return v15

    .line 728
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sub-int v0, v0, p2

    if-lt v0, v8, :cond_5

    if-le v0, v7, :cond_4

    goto :goto_1

    :cond_4
    const/16 v2, 0x26

    .line 730
    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 v2, v0, 0xff

    .line 731
    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/2addr v0, v4

    and-int/lit16 v0, v0, 0xff

    .line 732
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return v5

    :cond_5
    :goto_1
    return v15

    .line 706
    :pswitch_7
    sget-object v0, Lcn/mhook/protect/DexVmp$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-virtual {v2}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result v2

    aget v0, v0, v2

    packed-switch v0, :pswitch_data_1

    const/16 v0, 0x59

    goto :goto_2

    :pswitch_8
    const/16 v0, 0x58

    goto :goto_2

    :pswitch_9
    const/16 v0, 0x57

    goto :goto_2

    :pswitch_a
    const/16 v0, 0x56

    goto :goto_2

    :pswitch_b
    const/16 v0, 0x55

    goto :goto_2

    :pswitch_c
    const/16 v0, 0x54

    goto :goto_2

    :pswitch_d
    const/16 v0, 0x53

    goto :goto_2

    :pswitch_e
    const/16 v0, 0x52

    goto :goto_2

    :pswitch_f
    const/16 v0, 0x50

    .line 717
    :goto_2
    move-object/from16 v2, p0

    check-cast v2, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result v2

    .line 718
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 719
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterA()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 720
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 v0, v2, 0xff

    .line 721
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v0, v2, 0x8

    and-int/lit16 v0, v0, 0xff

    .line 722
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return v10

    .line 682
    :pswitch_10
    sget-object v3, Lcn/mhook/protect/DexVmp$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-virtual {v2}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result v2

    aget v2, v3, v2

    packed-switch v2, :pswitch_data_2

    const/16 v2, 0x45

    goto :goto_3

    :pswitch_11
    const/16 v2, 0x44

    goto :goto_3

    :pswitch_12
    const/16 v2, 0x43

    goto :goto_3

    :pswitch_13
    const/16 v2, 0x42

    goto :goto_3

    :pswitch_14
    const/16 v2, 0x41

    goto :goto_3

    :pswitch_15
    const/16 v2, 0x40

    .line 690
    :goto_3
    move-object/from16 v3, p0

    check-cast v3, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result v3

    add-int v3, p1, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_6

    return v15

    .line 692
    :cond_6
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sub-int v0, v0, p2

    if-lt v0, v8, :cond_8

    if-le v0, v7, :cond_7

    goto :goto_4

    .line 694
    :cond_7
    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 695
    move-object/from16 v2, p0

    check-cast v2, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterA()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 696
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 v2, v0, 0xff

    .line 697
    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/2addr v0, v4

    and-int/lit16 v0, v0, 0xff

    .line 698
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return v10

    :cond_8
    :goto_4
    return v15

    .line 662
    :pswitch_16
    sget-object v3, Lcn/mhook/protect/DexVmp$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-virtual {v2}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result v2

    aget v2, v3, v2

    packed-switch v2, :pswitch_data_3

    const/16 v2, 0x25

    goto :goto_5

    :pswitch_17
    const/16 v2, 0x24

    goto :goto_5

    :pswitch_18
    const/16 v2, 0x23

    goto :goto_5

    :pswitch_19
    const/16 v2, 0x22

    goto :goto_5

    :pswitch_1a
    const/16 v2, 0x21

    goto :goto_5

    :pswitch_1b
    const/16 v2, 0x20

    .line 670
    :goto_5
    move-object/from16 v3, p0

    check-cast v3, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result v3

    add-int v3, p1, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_9

    return v15

    .line 672
    :cond_9
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sub-int v0, v0, p2

    if-lt v0, v8, :cond_b

    if-le v0, v7, :cond_a

    goto :goto_6

    .line 674
    :cond_a
    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 675
    move-object/from16 v2, p0

    check-cast v2, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 v2, v0, 0xff

    .line 676
    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/2addr v0, v4

    and-int/lit16 v0, v0, 0xff

    .line 677
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return v14

    :cond_b
    :goto_6
    return v15

    :pswitch_1c
    const/16 v0, 0x32

    .line 741
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 742
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return v11

    .line 736
    :pswitch_1d
    invoke-virtual {v1, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 737
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return v11

    .line 559
    :pswitch_1e
    sget-object v0, Lcn/mhook/protect/DexVmp$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-virtual {v2}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result v2

    aget v0, v0, v2

    packed-switch v0, :pswitch_data_4

    const/16 v0, 0x6c

    goto :goto_7

    :pswitch_1f
    const/16 v0, 0x69

    goto :goto_7

    :pswitch_20
    const/16 v0, 0x68

    goto :goto_7

    :pswitch_21
    const/16 v0, 0x67

    goto :goto_7

    :pswitch_22
    const/16 v0, 0x66

    goto :goto_7

    :pswitch_23
    const/16 v0, 0x65

    goto :goto_7

    :pswitch_24
    const/16 v0, 0x64

    goto :goto_7

    :pswitch_25
    const/16 v0, 0x63

    goto :goto_7

    :pswitch_26
    const/16 v0, 0x62

    goto :goto_7

    :pswitch_27
    const/16 v0, 0x61

    .line 571
    :goto_7
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 572
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterA()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 573
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterB()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 574
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterC()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return v14

    .line 579
    :pswitch_28
    sget-object v0, Lcn/mhook/protect/DexVmp$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-virtual {v2}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result v2

    aget v0, v0, v2

    packed-switch v0, :pswitch_data_5

    const/16 v0, 0x6e

    goto :goto_8

    :pswitch_29
    const/16 v0, 0x6d

    goto :goto_8

    :pswitch_2a
    const/16 v0, 0x6b

    goto :goto_8

    :pswitch_2b
    const/16 v0, 0x6a

    .line 585
    :goto_8
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 586
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 587
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return v5

    :pswitch_2c
    const/16 v0, 0x13

    .line 617
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 618
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 619
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return v5

    :pswitch_2d
    const/16 v0, 0x9

    .line 611
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 612
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 613
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return v5

    .line 593
    :pswitch_2e
    sget-object v0, Lcn/mhook/protect/DexVmp$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-virtual {v2}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result v2

    aget v0, v0, v2

    packed-switch v0, :pswitch_data_6

    const/16 v9, 0xc

    goto :goto_9

    :pswitch_2f
    const/16 v9, 0xb

    goto :goto_9

    :pswitch_30
    move v9, v4

    goto :goto_9

    :pswitch_31
    const/4 v9, 0x7

    goto :goto_9

    :pswitch_32
    const/4 v9, 0x6

    goto :goto_9

    :pswitch_33
    move v9, v10

    goto :goto_9

    :pswitch_34
    move v9, v14

    goto :goto_9

    :pswitch_35
    move v9, v5

    .line 604
    :goto_9
    :pswitch_36
    invoke-virtual {v1, v9}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 605
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterA()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 606
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterB()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 607
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterC()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return v14

    .line 547
    :pswitch_37
    sget-object v0, Lorg/jf/dexlib2/Opcode;->CONST_WIDE:Lorg/jf/dexlib2/Opcode;

    if-ne v2, v0, :cond_c

    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/WideLiteralInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/WideLiteralInstruction;->getWideLiteral()J

    move-result-wide v2

    goto :goto_b

    .line 548
    :cond_c
    sget-object v0, Lorg/jf/dexlib2/Opcode;->CONST_WIDE_16:Lorg/jf/dexlib2/Opcode;

    if-ne v2, v0, :cond_d

    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result v0

    int-to-short v0, v0

    :goto_a
    int-to-long v2, v0

    goto :goto_b

    .line 549
    :cond_d
    sget-object v0, Lorg/jf/dexlib2/Opcode;->CONST_WIDE_32:Lorg/jf/dexlib2/Opcode;

    if-ne v2, v0, :cond_e

    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result v0

    goto :goto_a

    .line 550
    :cond_e
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result v0

    int-to-short v0, v0

    int-to-long v2, v0

    shl-long/2addr v2, v6

    .line 551
    :goto_b
    invoke-virtual {v1, v13}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 552
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    :goto_c
    if-ge v12, v4, :cond_f

    mul-int/lit8 v0, v12, 0x8

    shr-long v5, v2, v0

    and-long v5, v5, v16

    long-to-int v0, v5

    .line 553
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_c

    :cond_f
    return v9

    .line 539
    :pswitch_38
    invoke-virtual {v1, v13}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 540
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 541
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result v0

    int-to-long v2, v0

    :goto_d
    if-ge v12, v4, :cond_10

    mul-int/lit8 v0, v12, 0x8

    shr-long v5, v2, v0

    and-long v5, v5, v16

    long-to-int v0, v5

    .line 542
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_d

    :cond_10
    return v9

    .line 533
    :pswitch_39
    invoke-virtual {v1, v11}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 534
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 535
    move-object/from16 v0, p0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return v5

    :pswitch_3a
    return v12

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3a
        :pswitch_39
        :pswitch_39
        :pswitch_39
        :pswitch_39
        :pswitch_39
        :pswitch_39
        :pswitch_39
        :pswitch_38
        :pswitch_38
        :pswitch_38
        :pswitch_37
        :pswitch_37
        :pswitch_37
        :pswitch_37
        :pswitch_2e
        :pswitch_2e
        :pswitch_2e
        :pswitch_2e
        :pswitch_2e
        :pswitch_2e
        :pswitch_2e
        :pswitch_2e
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_28
        :pswitch_28
        :pswitch_28
        :pswitch_28
        :pswitch_1e
        :pswitch_1e
        :pswitch_1e
        :pswitch_1e
        :pswitch_1e
        :pswitch_1e
        :pswitch_1e
        :pswitch_1e
        :pswitch_1e
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_16
        :pswitch_16
        :pswitch_16
        :pswitch_16
        :pswitch_16
        :pswitch_16
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x37
        :pswitch_f
        :pswitch_f
        :pswitch_e
        :pswitch_e
        :pswitch_d
        :pswitch_d
        :pswitch_c
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x31
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x2b
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x1f
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x1b
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0x10
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_36
        :pswitch_2f
    .end packed-switch
.end method

.method private static encodedLen(Lorg/jf/dexlib2/iface/instruction/Instruction;)I
    .locals 4

    .line 495
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object p0

    .line 496
    sget-object v0, Lcn/mhook/protect/DexVmp$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-virtual {p0}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x5

    const/4 v1, 0x2

    const/4 v2, 0x4

    const/4 v3, 0x3

    packed-switch p0, :pswitch_data_0

    const/4 p0, -0x1

    return p0

    :pswitch_0
    const/4 p0, 0x1

    return p0

    :pswitch_1
    return v3

    :pswitch_2
    return v2

    :pswitch_3
    return v3

    :pswitch_4
    return v0

    :pswitch_5
    return v2

    :pswitch_6
    return v1

    :pswitch_7
    return v2

    :pswitch_8
    return v3

    :pswitch_9
    return v2

    :pswitch_a
    const/16 p0, 0xa

    return p0

    :pswitch_b
    return v3

    :pswitch_c
    const/4 p0, 0x0

    return p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_a
        :pswitch_a
        :pswitch_a
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static instrLen(Lorg/jf/dexlib2/iface/instruction/Instruction;Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;Ljava/util/Set;Ljava/util/Map;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/iface/instruction/Instruction;",
            "Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;)I"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 316
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;->getArrayElements()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    mul-int/lit8 p0, p0, 0x8

    add-int/lit8 p0, p0, 0x5

    return p0

    .line 317
    :cond_0
    invoke-static {p0}, Lcn/mhook/protect/DexVmp;->builtinId(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p1

    if-ltz p1, :cond_1

    invoke-static {p0}, Lcn/mhook/protect/DexVmp;->argRegisters(Lorg/jf/dexlib2/iface/instruction/Instruction;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    add-int/lit8 p0, p0, 0x4

    return p0

    .line 318
    :cond_1
    invoke-static {p0, p2, p3}, Lcn/mhook/protect/DexVmp;->eligibleTarget(Lorg/jf/dexlib2/iface/instruction/Instruction;Ljava/util/Set;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-static {p0}, Lcn/mhook/protect/DexVmp;->argRegisters(Lorg/jf/dexlib2/iface/instruction/Instruction;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    add-int/lit8 p0, p0, 0x4

    return p0

    .line 319
    :cond_2
    invoke-static {p0}, Lcn/mhook/protect/DexVmp;->isConstString(Lorg/jf/dexlib2/iface/instruction/Instruction;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-static {p0}, Lcn/mhook/protect/DexVmp;->utf8Len(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p0

    if-gez p0, :cond_3

    const/4 p0, -0x1

    return p0

    :cond_3
    add-int/lit8 p0, p0, 0x4

    return p0

    .line 320
    :cond_4
    invoke-static {p0}, Lcn/mhook/protect/DexVmp;->strOpId(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p1

    if-ltz p1, :cond_5

    .line 321
    invoke-static {p1}, Lcn/mhook/protect/DexVmp;->strArgCount(I)I

    move-result p0

    add-int/lit8 p0, p0, 0x2

    return p0

    .line 322
    :cond_5
    invoke-static {p0}, Lcn/mhook/protect/DexVmp;->encodedLen(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result p0

    return p0
.end method

.method private static isConstString(Lorg/jf/dexlib2/iface/instruction/Instruction;)Z
    .locals 1

    .line 326
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object p0

    .line 327
    sget-object v0, Lorg/jf/dexlib2/Opcode;->CONST_STRING:Lorg/jf/dexlib2/Opcode;

    if-eq p0, v0, :cond_1

    sget-object v0, Lorg/jf/dexlib2/Opcode;->CONST_STRING_JUMBO:Lorg/jf/dexlib2/Opcode;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static key(Lorg/jf/dexlib2/iface/Method;)Ljava/lang/String;
    .locals 4

    .line 179
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x7c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 180
    invoke-static {p0}, Lcn/mhook/protect/DexVmp;->paramTypes(Lorg/jf/dexlib2/iface/Method;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x2c

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const/16 v1, 0x29

    .line 181
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static matchPrefix(Ljava/lang/String;Ljava/util/List;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 775
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static methodAllowed(Lorg/jf/dexlib2/iface/Method;ZLjava/util/List;Ljava/util/List;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/iface/Method;",
            "Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 191
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v0

    sget-object v1, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v1}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v1

    and-int/2addr v0, v1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 192
    :cond_0
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v0

    sget-object v2, Lorg/jf/dexlib2/AccessFlags;->NATIVE:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v2}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v2

    and-int/2addr v0, v2

    if-eqz v0, :cond_1

    return v1

    .line 193
    :cond_1
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v0

    .line 194
    const-string v2, "<"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 195
    :cond_2
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1, p2, p3}, Lcn/mhook/protect/DexVmp;->allowed(Ljava/lang/String;ZLjava/util/List;Ljava/util/List;)Z

    move-result p1

    if-nez p1, :cond_3

    return v1

    .line 196
    :cond_3
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object p1

    .line 197
    const-string p2, "I"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const-string v0, "Z"

    if-nez p3, :cond_4

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_4

    const-string p3, "V"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_4

    const-string p3, "J"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    return v1

    .line 198
    :cond_4
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/jf/dexlib2/iface/MethodParameter;

    .line 199
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/MethodParameter;->getType()Ljava/lang/String;

    move-result-object p1

    .line 200
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_5

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    return v1

    :cond_6
    const/4 p0, 0x1

    return p0
.end method

.method private static paramTypes(Lorg/jf/dexlib2/iface/Method;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/iface/Method;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 185
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 186
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/MethodParameter;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/MethodParameter;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static rewriteDex([BZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;[I)Lcn/mhook/protect/DexVmp$Result;
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 87
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v1

    move-object/from16 v2, p0

    invoke-direct {v0, v1, v2}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[B)V

    .line 88
    invoke-static/range {p2 .. p2}, Lcn/mhook/protect/DexVmp;->split(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-static/range {p3 .. p3}, Lcn/mhook/protect/DexVmp;->split(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 89
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 90
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 91
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jf/dexlib2/iface/ClassDef;

    .line 92
    invoke-interface {v6}, Lorg/jf/dexlib2/iface/ClassDef;->getMethods()Ljava/lang/Iterable;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jf/dexlib2/iface/Method;

    .line 93
    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    invoke-static {v7}, Lcn/mhook/protect/DexVmp;->key(Lorg/jf/dexlib2/iface/Method;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 98
    :cond_1
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    const/4 v6, 0x1

    move v7, v6

    :goto_1
    const/4 v8, 0x0

    const/4 v9, 0x0

    if-eqz v7, :cond_6

    .line 102
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_2
    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/jf/dexlib2/iface/Method;

    .line 103
    invoke-static {v10}, Lcn/mhook/protect/DexVmp;->key(Lorg/jf/dexlib2/iface/Method;)Ljava/lang/String;

    move-result-object v11

    .line 104
    invoke-interface {v5, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_3

    move/from16 v12, p1

    goto :goto_2

    :cond_3
    move/from16 v12, p1

    .line 105
    invoke-static {v10, v12, v1, v2}, Lcn/mhook/protect/DexVmp;->methodAllowed(Lorg/jf/dexlib2/iface/Method;ZLjava/util/List;Ljava/util/List;)Z

    move-result v13

    if-nez v13, :cond_4

    goto :goto_2

    .line 106
    :cond_4
    invoke-static {v10, v8, v5, v3, v8}, Lcn/mhook/protect/DexVmp;->translateInternal(Lorg/jf/dexlib2/iface/Method;Ljava/util/Map;Ljava/util/Set;Ljava/util/Map;[I)[B

    move-result-object v10

    if-eqz v10, :cond_2

    .line 107
    invoke-interface {v5, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move v9, v6

    goto :goto_2

    :cond_5
    move/from16 v12, p1

    move v7, v9

    goto :goto_1

    .line 112
    :cond_6
    invoke-interface {v5}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    return-object v8

    .line 113
    :cond_7
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 115
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v7, v9

    :cond_8
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/jf/dexlib2/iface/Method;

    .line 116
    invoke-static {v10}, Lcn/mhook/protect/DexVmp;->key(Lorg/jf/dexlib2/iface/Method;)Ljava/lang/String;

    move-result-object v10

    .line 117
    invoke-interface {v5, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    add-int/lit8 v11, v7, 0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v10, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v7, v11

    goto :goto_3

    .line 120
    :cond_9
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 121
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 122
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/jf/dexlib2/iface/Method;

    .line 123
    invoke-static {v10}, Lcn/mhook/protect/DexVmp;->key(Lorg/jf/dexlib2/iface/Method;)Ljava/lang/String;

    move-result-object v11

    .line 124
    invoke-interface {v5, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_a

    goto :goto_4

    .line 125
    :cond_a
    invoke-static {v10, v1, v5, v3, v8}, Lcn/mhook/protect/DexVmp;->translateInternal(Lorg/jf/dexlib2/iface/Method;Ljava/util/Map;Ljava/util/Set;Ljava/util/Map;[I)[B

    move-result-object v10

    .line 126
    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 128
    :cond_b
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    invoke-virtual {v2, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 129
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 130
    array-length v7, v4

    and-int/lit16 v8, v7, 0xff

    .line 131
    invoke-virtual {v2, v8}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    .line 132
    invoke-virtual {v2, v8}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v8, v7, 0x10

    and-int/lit16 v8, v8, 0xff

    .line 133
    invoke-virtual {v2, v8}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v7, v7, 0x18

    and-int/lit16 v7, v7, 0xff

    .line 134
    invoke-virtual {v2, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 135
    invoke-virtual {v2, v4}, Ljava/io/ByteArrayOutputStream;->write([B)V

    goto :goto_5

    .line 138
    :cond_c
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 140
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v7, v9

    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_10

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/jf/dexlib2/iface/ClassDef;

    .line 141
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 143
    invoke-interface {v8}, Lorg/jf/dexlib2/iface/ClassDef;->getMethods()Ljava/lang/Iterable;

    move-result-object v11

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    move v12, v9

    :goto_7
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_e

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lorg/jf/dexlib2/iface/Method;

    .line 144
    invoke-static {v13}, Lcn/mhook/protect/DexVmp;->key(Lorg/jf/dexlib2/iface/Method;)Ljava/lang/String;

    move-result-object v14

    .line 145
    invoke-interface {v5, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_d

    .line 146
    invoke-interface {v1, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    move-object/from16 v14, p4

    invoke-static {v13, v14, v12}, Lcn/mhook/protect/DexVmp;->stub(Lorg/jf/dexlib2/iface/Method;Ljava/lang/String;I)Lorg/jf/dexlib2/iface/Method;

    move-result-object v12

    invoke-interface {v10, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    move v12, v6

    goto :goto_7

    :cond_d
    move-object/from16 v14, p4

    .line 150
    invoke-interface {v10, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_e
    move-object/from16 v14, p4

    if-eqz v12, :cond_f

    move-object/from16 v18, v10

    .line 154
    new-instance v10, Lorg/jf/dexlib2/immutable/ImmutableClassDef;

    invoke-interface {v8}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v8}, Lorg/jf/dexlib2/iface/ClassDef;->getAccessFlags()I

    move-result v12

    invoke-interface {v8}, Lorg/jf/dexlib2/iface/ClassDef;->getSuperclass()Ljava/lang/String;

    move-result-object v13

    .line 155
    invoke-interface {v8}, Lorg/jf/dexlib2/iface/ClassDef;->getInterfaces()Ljava/util/List;

    move-result-object v14

    invoke-interface {v8}, Lorg/jf/dexlib2/iface/ClassDef;->getSourceFile()Ljava/lang/String;

    move-result-object v15

    invoke-interface {v8}, Lorg/jf/dexlib2/iface/ClassDef;->getAnnotations()Ljava/util/Set;

    move-result-object v16

    invoke-interface {v8}, Lorg/jf/dexlib2/iface/ClassDef;->getFields()Ljava/lang/Iterable;

    move-result-object v17

    invoke-direct/range {v10 .. v18}, Lorg/jf/dexlib2/immutable/ImmutableClassDef;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/util/Collection;Ljava/lang/String;Ljava/util/Collection;Ljava/lang/Iterable;Ljava/lang/Iterable;)V

    .line 154
    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 157
    :cond_f
    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 160
    :cond_10
    new-instance v1, Lcn/mhook/protect/DexVmp$Result;

    invoke-direct {v1}, Lcn/mhook/protect/DexVmp$Result;-><init>()V

    .line 161
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    iput-object v2, v1, Lcn/mhook/protect/DexVmp$Result;->bundle:[B

    .line 162
    iput v7, v1, Lcn/mhook/protect/DexVmp$Result;->count:I

    .line 163
    const-string/jumbo v2, "vmp"

    const-string v4, ".dex"

    invoke-static {v2, v4}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 165
    :try_start_0
    new-instance v4, Lorg/jf/dexlib2/immutable/ImmutableDexFile;

    .line 166
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getOpcodes()Lorg/jf/dexlib2/Opcodes;

    move-result-object v0

    invoke-direct {v4, v0, v3}, Lorg/jf/dexlib2/immutable/ImmutableDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;Ljava/util/Collection;)V

    .line 167
    new-instance v0, Lorg/jf/dexlib2/writer/pool/DexPool;

    invoke-interface {v4}, Lorg/jf/dexlib2/iface/DexFile;->getOpcodes()Lorg/jf/dexlib2/Opcodes;

    move-result-object v3

    invoke-direct {v0, v3}, Lorg/jf/dexlib2/writer/pool/DexPool;-><init>(Lorg/jf/dexlib2/Opcodes;)V

    .line 168
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/DexFile;->getClasses()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_11

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/ClassDef;

    invoke-virtual {v0, v4}, Lorg/jf/dexlib2/writer/pool/DexPool;->internClass(Lorg/jf/dexlib2/iface/ClassDef;)V

    goto :goto_8

    .line 169
    :cond_11
    new-instance v3, Lorg/jf/dexlib2/writer/io/FileDataStore;

    invoke-direct {v3, v2}, Lorg/jf/dexlib2/writer/io/FileDataStore;-><init>(Ljava/io/File;)V

    invoke-virtual {v0, v3}, Lorg/jf/dexlib2/writer/pool/DexPool;->writeTo(Lorg/jf/dexlib2/writer/io/DexDataStore;)V

    .line 170
    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v0

    iput-object v0, v1, Lcn/mhook/protect/DexVmp$Result;->dex:[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 172
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    if-eqz p5, :cond_12

    .line 174
    aput v7, p5, v9

    :cond_12
    return-object v1

    :catchall_0
    move-exception v0

    .line 172
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 173
    throw v0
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

    .line 780
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_0

    goto :goto_1

    .line 782
    :cond_0
    const-string v1, "[,\\s;]+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-object v0
.end method

.method private static strArgCount(I)I
    .locals 1

    const/16 v0, 0x91

    if-eq p0, v0, :cond_1

    const/16 v0, 0x95

    if-eq p0, v0, :cond_1

    const/16 v0, 0x96

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x2

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static strOpId(Lorg/jf/dexlib2/iface/instruction/Instruction;)I
    .locals 4

    .line 340
    instance-of v0, p0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 341
    :cond_0
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    .line 342
    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v2, :cond_1

    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL_RANGE:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v2, :cond_1

    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_STATIC:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v2, :cond_1

    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v2, :cond_1

    return v1

    .line 344
    :cond_1
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p0

    .line 345
    instance-of v0, p0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    if-nez v0, :cond_2

    return v1

    .line 346
    :cond_2
    check-cast p0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 347
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object p0

    .line 348
    const-string v2, "Ljava/lang/String;"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/16 v3, 0x96

    if-eqz v2, :cond_8

    .line 349
    const-string v2, "length"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 p0, 0x91

    return p0

    .line 350
    :cond_3
    const-string v2, "equals"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 p0, 0x92

    return p0

    .line 351
    :cond_4
    const-string v2, "compareTo"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    const/16 p0, 0x97

    return p0

    .line 352
    :cond_5
    const-string v2, "concat"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    const/16 p0, 0x93

    return p0

    .line 353
    :cond_6
    const-string v2, "charAt"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    const/16 p0, 0x94

    return p0

    .line 354
    :cond_7
    const-string/jumbo v2, "valueOf"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    return v3

    .line 356
    :cond_8
    const-string v2, "Ljava/lang/Integer;"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 357
    const-string v0, "parseInt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const/16 p0, 0x95

    return p0

    .line 358
    :cond_9
    const-string/jumbo v0, "toString"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    return v3

    :cond_a
    return v1
.end method

.method private static stub(Lorg/jf/dexlib2/iface/Method;Ljava/lang/String;I)Lorg/jf/dexlib2/iface/Method;
    .locals 22

    move/from16 v0, p2

    .line 452
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v1

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v1

    .line 454
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/dexlib2/iface/MethodParameter;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v1, v1, 0x8

    sub-int v2, v1, v4

    .line 458
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v5

    .line 459
    new-instance v6, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-direct {v6, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;-><init>(I)V

    .line 460
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21s;

    sget-object v7, Lorg/jf/dexlib2/Opcode;->CONST_16:Lorg/jf/dexlib2/Opcode;

    const/4 v8, 0x1

    invoke-direct {v1, v7, v8, v4}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21s;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v6, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 461
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22c;

    sget-object v7, Lorg/jf/dexlib2/Opcode;->NEW_ARRAY:Lorg/jf/dexlib2/Opcode;

    new-instance v9, Lorg/jf/dexlib2/immutable/reference/ImmutableTypeReference;

    const-string v10, "[I"

    invoke-direct {v9, v10}, Lorg/jf/dexlib2/immutable/reference/ImmutableTypeReference;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v7, v3, v8, v9}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction22c;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v6, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    move v1, v3

    :goto_1
    if-ge v1, v4, :cond_1

    .line 463
    new-instance v7, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21s;

    sget-object v9, Lorg/jf/dexlib2/Opcode;->CONST_16:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v7, v9, v8, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21s;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v6, v7}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 464
    new-instance v7, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction23x;

    sget-object v9, Lorg/jf/dexlib2/Opcode;->APUT:Lorg/jf/dexlib2/Opcode;

    add-int v11, v2, v1

    invoke-direct {v7, v9, v11, v3, v8}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction23x;-><init>(Lorg/jf/dexlib2/Opcode;III)V

    invoke-virtual {v6, v7}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 466
    :cond_1
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->CONST_STRING:Lorg/jf/dexlib2/Opcode;

    new-instance v4, Lorg/jf/dexlib2/immutable/reference/ImmutableStringReference;

    move-object/from16 v7, p1

    invoke-direct {v4, v7}, Lorg/jf/dexlib2/immutable/reference/ImmutableStringReference;-><init>(Ljava/lang/String;)V

    const/4 v7, 0x2

    invoke-direct {v1, v2, v7, v4}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v6, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    const/4 v1, -0x8

    const/4 v2, 0x3

    if-lt v0, v1, :cond_2

    const/4 v1, 0x7

    if-gt v0, v1, :cond_2

    .line 468
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;

    sget-object v4, Lorg/jf/dexlib2/Opcode;->CONST_4:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v1, v4, v2, v0}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v6, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    goto :goto_2

    .line 470
    :cond_2
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21s;

    sget-object v4, Lorg/jf/dexlib2/Opcode;->CONST_16:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v1, v4, v2, v0}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21s;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v6, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 472
    :goto_2
    const-string v0, "J"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v4, "Ljava/lang/String;"

    const-string v9, "Lcn/mhook/protect/rt/Vmp;"

    const-string v11, "I"

    const/4 v12, 0x4

    if-eqz v1, :cond_3

    .line 473
    new-instance v13, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v14, Lorg/jf/dexlib2/Opcode;->INVOKE_STATIC:Lorg/jf/dexlib2/Opcode;

    new-instance v1, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    new-array v2, v2, [Ljava/lang/String;

    aput-object v4, v2, v3

    aput-object v11, v2, v8

    aput-object v10, v2, v7

    .line 475
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v3, "runL"

    invoke-direct {v1, v9, v3, v2, v0}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v15, 0x3

    const/16 v16, 0x2

    const/16 v17, 0x3

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v1

    invoke-direct/range {v13 .. v21}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 473
    invoke-virtual {v6, v13}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 476
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v1, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT_WIDE:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v1, v12}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v6, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 477
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v1, Lorg/jf/dexlib2/Opcode;->RETURN_WIDE:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v1, v12}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v6, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    goto :goto_3

    .line 479
    :cond_3
    new-instance v13, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v14, Lorg/jf/dexlib2/Opcode;->INVOKE_STATIC:Lorg/jf/dexlib2/Opcode;

    new-instance v0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    new-array v1, v2, [Ljava/lang/String;

    aput-object v4, v1, v3

    aput-object v11, v1, v8

    aput-object v10, v1, v7

    .line 481
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v2, "run"

    invoke-direct {v0, v9, v2, v1, v11}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v15, 0x3

    const/16 v16, 0x2

    const/16 v17, 0x3

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v0

    invoke-direct/range {v13 .. v21}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 479
    invoke-virtual {v6, v13}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 482
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v1, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v1, v12}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v6, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 483
    const-string v0, "V"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 484
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v1, Lorg/jf/dexlib2/Opcode;->RETURN_VOID:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lorg/jf/dexlib2/Opcode;)V

    invoke-virtual {v6, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    goto :goto_3

    .line 486
    :cond_4
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v1, Lorg/jf/dexlib2/Opcode;->RETURN:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v1, v12}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v6, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 489
    :goto_3
    invoke-virtual {v6}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getMethodImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->of(Lorg/jf/dexlib2/iface/MethodImplementation;)Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    move-result-object v9

    .line 490
    new-instance v1, Lorg/jf/dexlib2/immutable/ImmutableMethod;

    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v2

    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v4

    .line 491
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v5

    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v6

    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getAnnotations()Ljava/util/Set;

    move-result-object v7

    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object v8

    invoke-direct/range {v1 .. v9}, Lorg/jf/dexlib2/immutable/ImmutableMethod;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Lorg/jf/dexlib2/iface/MethodImplementation;)V

    return-object v1
.end method

.method private static translateInternal(Lorg/jf/dexlib2/iface/Method;Ljava/util/Map;Ljava/util/Set;Ljava/util/Map;[I)[B
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/iface/Method;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/jf/dexlib2/iface/Method;",
            ">;[I)[B"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    const/4 v3, 0x0

    .line 224
    :try_start_0
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v4

    if-nez v4, :cond_0

    return-object v3

    .line 226
    :cond_0
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/MethodImplementation;->getTryBlocks()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    return-object v3

    .line 228
    :cond_1
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v7, 0x0

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/jf/dexlib2/iface/MethodParameter;

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 229
    :cond_2
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    .line 230
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v5

    sub-int v7, v5, v7

    if-gez v7, :cond_3

    return-object v3

    .line 234
    :cond_3
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    .line 236
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 237
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 238
    new-instance v11, Ljava/util/HashMap;

    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    .line 239
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v12, 0x0

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    const/4 v14, 0x1

    if-eqz v13, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 240
    invoke-interface {v9, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 241
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v10, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 242
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v16

    add-int/lit8 v16, v16, -0x1

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v11, v15, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    invoke-interface {v13}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v13

    add-int/2addr v12, v13

    goto :goto_1

    .line 245
    :cond_4
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Z

    .line 246
    new-instance v13, Ljava/util/HashMap;

    invoke-direct {v13}, Ljava/util/HashMap;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 p4, v3

    const/4 v15, 0x0

    .line 247
    :goto_2
    :try_start_1
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v3

    if-ge v15, v3, :cond_b

    .line 248
    invoke-interface {v9, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v3

    move/from16 p0, v14

    sget-object v14, Lorg/jf/dexlib2/Opcode;->FILL_ARRAY_DATA:Lorg/jf/dexlib2/Opcode;

    if-ne v3, v14, :cond_7

    .line 249
    invoke-interface {v10, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v9, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;

    invoke-interface {v14}, Lorg/jf/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result v14

    add-int/2addr v3, v14

    .line 250
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v11, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_6

    .line 251
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v14

    invoke-interface {v9, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    instance-of v14, v14, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;

    if-nez v14, :cond_5

    goto :goto_3

    .line 252
    :cond_5
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-interface {v9, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;

    invoke-interface {v13, v14, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 253
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput-boolean p0, v4, v3

    goto :goto_4

    :cond_6
    :goto_3
    return-object p4

    .line 255
    :cond_7
    :goto_4
    invoke-interface {v9, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-static {v3}, Lcn/mhook/protect/DexVmp;->builtinId(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result v3

    if-gez v3, :cond_8

    invoke-interface {v9, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-static {v3}, Lcn/mhook/protect/DexVmp;->strOpId(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result v3

    if-gez v3, :cond_8

    .line 256
    invoke-interface {v9, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-static {v3, v1, v2}, Lcn/mhook/protect/DexVmp;->eligibleTarget(Lorg/jf/dexlib2/iface/instruction/Instruction;Ljava/util/Set;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_a

    :cond_8
    add-int/lit8 v3, v15, 0x1

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v6

    if-ge v3, v6, :cond_a

    .line 257
    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v6}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v6

    .line 258
    sget-object v14, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT:Lorg/jf/dexlib2/Opcode;

    if-eq v6, v14, :cond_9

    sget-object v14, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT_WIDE:Lorg/jf/dexlib2/Opcode;

    if-eq v6, v14, :cond_9

    sget-object v14, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT_OBJECT:Lorg/jf/dexlib2/Opcode;

    if-ne v6, v14, :cond_a

    .line 259
    :cond_9
    aput-boolean p0, v4, v3

    :cond_a
    add-int/lit8 v15, v15, 0x1

    move/from16 v14, p0

    goto/16 :goto_2

    :cond_b
    const/4 v3, 0x2

    move v11, v3

    const/4 v6, 0x0

    .line 263
    :goto_5
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v14

    if-ge v6, v14, :cond_e

    .line 264
    invoke-interface {v10, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v8, v14, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    aget-boolean v14, v4, v6

    if-eqz v14, :cond_c

    goto :goto_6

    .line 266
    :cond_c
    invoke-interface {v9, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v13, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;

    invoke-static {v14, v15, v1, v2}, Lcn/mhook/protect/DexVmp;->instrLen(Lorg/jf/dexlib2/iface/instruction/Instruction;Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;Ljava/util/Set;Ljava/util/Map;)I

    move-result v14

    if-gez v14, :cond_d

    return-object p4

    :cond_d
    add-int/2addr v11, v14

    :goto_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    .line 270
    :cond_e
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v8, v6, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    and-int/lit16 v5, v5, 0xff

    .line 273
    invoke-virtual {v6, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 v5, v7, 0xff

    .line 274
    invoke-virtual {v6, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/4 v5, 0x0

    .line 276
    :goto_7
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v7

    if-ge v5, v7, :cond_18

    .line 277
    aget-boolean v7, v4, v5

    if-eqz v7, :cond_f

    goto/16 :goto_b

    :cond_f
    add-int/lit8 v7, v5, 0x1

    .line 278
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v11

    if-ge v7, v11, :cond_10

    aget-boolean v11, v4, v7

    if-eqz v11, :cond_10

    .line 279
    invoke-interface {v9, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v7}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v7

    goto :goto_8

    :cond_10
    const/4 v7, 0x0

    .line 281
    :goto_8
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v13, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_11

    .line 282
    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v13, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;

    invoke-static {v7, v11, v6}, Lcn/mhook/protect/DexVmp;->emitFill(Lorg/jf/dexlib2/iface/instruction/Instruction;Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;Ljava/io/ByteArrayOutputStream;)I

    move-result v7

    goto/16 :goto_a

    .line 283
    :cond_11
    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-static {v11}, Lcn/mhook/protect/DexVmp;->builtinId(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result v11

    if-ltz v11, :cond_12

    .line 284
    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-static {v11, v7, v6}, Lcn/mhook/protect/DexVmp;->emitBuiltin(Lorg/jf/dexlib2/iface/instruction/Instruction;ILjava/io/ByteArrayOutputStream;)I

    move-result v7

    goto/16 :goto_a

    .line 285
    :cond_12
    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-static {v11, v1, v2}, Lcn/mhook/protect/DexVmp;->eligibleTarget(Lorg/jf/dexlib2/iface/instruction/Instruction;Ljava/util/Set;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_14

    if-eqz v0, :cond_13

    .line 286
    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-static {v11, v1, v2}, Lcn/mhook/protect/DexVmp;->eligibleTarget(Lorg/jf/dexlib2/iface/instruction/Instruction;Ljava/util/Set;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v0, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    goto :goto_9

    :cond_13
    const/4 v11, 0x0

    .line 287
    :goto_9
    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-static {v12, v11, v7, v6}, Lcn/mhook/protect/DexVmp;->emitCall(Lorg/jf/dexlib2/iface/instruction/Instruction;IILjava/io/ByteArrayOutputStream;)I

    move-result v7

    goto :goto_a

    .line 288
    :cond_14
    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-static {v11}, Lcn/mhook/protect/DexVmp;->isConstString(Lorg/jf/dexlib2/iface/instruction/Instruction;)Z

    move-result v11

    if-eqz v11, :cond_15

    .line 289
    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-static {v7, v6}, Lcn/mhook/protect/DexVmp;->emitConstStr(Lorg/jf/dexlib2/iface/instruction/Instruction;Ljava/io/ByteArrayOutputStream;)I

    move-result v7

    goto :goto_a

    .line 290
    :cond_15
    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-static {v11}, Lcn/mhook/protect/DexVmp;->strOpId(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result v11

    if-ltz v11, :cond_16

    .line 291
    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-static {v11}, Lcn/mhook/protect/DexVmp;->strOpId(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result v11

    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-static {v12}, Lcn/mhook/protect/DexVmp;->argRegisters(Lorg/jf/dexlib2/iface/instruction/Instruction;)Ljava/util/List;

    move-result-object v12

    invoke-static {v11, v7, v12, v6}, Lcn/mhook/protect/DexVmp;->emitStr(IILjava/util/List;Ljava/io/ByteArrayOutputStream;)I

    move-result v7

    goto :goto_a

    .line 293
    :cond_16
    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v10, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-static {v7, v11, v3, v8, v6}, Lcn/mhook/protect/DexVmp;->encode(Lorg/jf/dexlib2/iface/instruction/Instruction;IILjava/util/Map;Ljava/io/ByteArrayOutputStream;)I

    move-result v7

    :goto_a
    if-gez v7, :cond_17

    return-object p4

    :cond_17
    add-int/2addr v3, v7

    :goto_b
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_7

    :cond_18
    const/4 v0, 0x0

    .line 298
    invoke-virtual {v6, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 299
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object v0

    :catchall_0
    move-object/from16 p4, v3

    :catchall_1
    return-object p4
.end method

.method private static utf8Len(Lorg/jf/dexlib2/iface/instruction/Instruction;)I
    .locals 1

    .line 332
    :try_start_0
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p0

    check-cast p0, Lorg/jf/dexlib2/iface/reference/StringReference;

    .line 333
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/StringReference;->getString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    array-length p0, p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    const/4 p0, -0x1

    return p0
.end method
