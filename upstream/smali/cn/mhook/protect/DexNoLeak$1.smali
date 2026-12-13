.class Lcn/mhook/protect/DexNoLeak$1;
.super Lorg/jf/dexlib2/rewriter/RewriterModule;
.source "DexNoLeak.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/protect/DexNoLeak;->rewriteDex([B[I)[B
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$count:[I


# direct methods
.method constructor <init>([I)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcn/mhook/protect/DexNoLeak$1;->val$count:[I

    invoke-direct {p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;-><init>()V

    return-void
.end method

.method static synthetic lambda$getInstructionRewriter$0([ILorg/jf/dexlib2/iface/instruction/Instruction;)Lorg/jf/dexlib2/iface/instruction/Instruction;
    .locals 13

    .line 56
    instance-of v0, p1, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 57
    :cond_0
    move-object v0, p1

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v0

    .line 58
    instance-of v1, v0, Lorg/jf/dexlib2/iface/reference/FieldReference;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 59
    check-cast v0, Lorg/jf/dexlib2/iface/reference/FieldReference;

    .line 60
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v1

    sget-object v3, Lorg/jf/dexlib2/Opcode;->SGET_OBJECT:Lorg/jf/dexlib2/Opcode;

    if-ne v1, v3, :cond_4

    const-string v1, "Ljava/lang/System;"

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 61
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object v1

    const-string v3, "Ljava/io/PrintStream;"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "out"

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "err"

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 62
    :cond_1
    aget v1, p0, v2

    add-int/lit8 v1, v1, 0x1

    aput v1, p0, v2

    .line 63
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result p0

    .line 64
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    sget-object v1, Lorg/jf/dexlib2/Opcode;->SGET_OBJECT:Lorg/jf/dexlib2/Opcode;

    new-instance v2, Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;

    sget-object v4, Lcn/mhook/protect/DexNoLeak;->NOLEAK_CLASS:Ljava/lang/String;

    .line 65
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v4, v0, v3}, Lorg/jf/dexlib2/immutable/reference/ImmutableFieldReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p1, v1, p0, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    return-object p1

    .line 69
    :cond_2
    instance-of v1, v0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    if-eqz v1, :cond_4

    .line 70
    check-cast v0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 71
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v1

    const-string v3, "Ljava/lang/Throwable;"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "printStackTrace"

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 72
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "V"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 73
    aget v0, p0, v2

    add-int/lit8 v0, v0, 0x1

    aput v0, p0, v2

    .line 74
    new-instance v12, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    sget-object p0, Lcn/mhook/protect/DexNoLeak;->NOLEAK_CLASS:Ljava/lang/String;

    const-string/jumbo v0, "tr"

    .line 75
    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v12, p0, v0, v2, v1}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    .line 76
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object p0

    .line 77
    iget-object v0, p0, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    sget-object v1, Lorg/jf/dexlib2/Format;->Format35c:Lorg/jf/dexlib2/Format;

    if-ne v0, v1, :cond_3

    .line 78
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;

    .line 79
    new-instance v4, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v5, Lorg/jf/dexlib2/Opcode;->INVOKE_STATIC:Lorg/jf/dexlib2/Opcode;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterCount()I

    move-result v6

    .line 80
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v7

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v8

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v9

    .line 81
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result v10

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result v11

    invoke-direct/range {v4 .. v12}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    return-object v4

    .line 83
    :cond_3
    iget-object p0, p0, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    sget-object v0, Lorg/jf/dexlib2/Format;->Format3rc:Lorg/jf/dexlib2/Format;

    if-ne p0, v0, :cond_4

    .line 84
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;

    .line 85
    new-instance p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;

    sget-object v0, Lorg/jf/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lorg/jf/dexlib2/Opcode;

    .line 86
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result v1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getRegisterCount()I

    move-result p1

    invoke-direct {p0, v0, v1, p1, v12}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    return-object p0

    :cond_4
    :goto_0
    return-object p1
.end method


# virtual methods
.method public getInstructionRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/rewriter/Rewriters;",
            ")",
            "Lorg/jf/dexlib2/rewriter/Rewriter<",
            "Lorg/jf/dexlib2/iface/instruction/Instruction;",
            ">;"
        }
    .end annotation

    .line 55
    iget-object p1, p0, Lcn/mhook/protect/DexNoLeak$1;->val$count:[I

    new-instance v0, Lcn/mhook/protect/DexNoLeak$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcn/mhook/protect/DexNoLeak$1$$ExternalSyntheticLambda0;-><init>([I)V

    return-object v0
.end method
