.class Lcn/mhook/protect/DexLogKill$1;
.super Lorg/jf/dexlib2/rewriter/RewriterModule;
.source "DexLogKill.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/protect/DexLogKill;->rewriteDex([B[I)[B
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
    iput-object p1, p0, Lcn/mhook/protect/DexLogKill$1;->val$count:[I

    invoke-direct {p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;-><init>()V

    return-void
.end method

.method static synthetic lambda$getInstructionRewriter$0([ILorg/jf/dexlib2/iface/instruction/Instruction;)Lorg/jf/dexlib2/iface/instruction/Instruction;
    .locals 12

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
    instance-of v1, v0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    if-nez v1, :cond_1

    goto/16 :goto_0

    .line 59
    :cond_1
    check-cast v0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 60
    const-string v1, "Landroid/util/Log;"

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {}, Lcn/mhook/protect/DexLogKill;->-$$Nest$sfgetNAMES()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    .line 61
    aget v2, p0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, p0, v1

    .line 62
    new-instance v11, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    sget-object p0, Lcn/mhook/protect/DexLogKill;->KILL_CLASS:Ljava/lang/String;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v1

    .line 63
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v2

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v11, p0, v1, v2, v0}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    .line 64
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v4

    .line 65
    iget-object p0, v4, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    sget-object v0, Lorg/jf/dexlib2/Format;->Format35c:Lorg/jf/dexlib2/Format;

    if-ne p0, v0, :cond_3

    .line 66
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;

    .line 67
    new-instance v3, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterCount()I

    move-result v5

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v6

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v7

    .line 68
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v8

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result v9

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result v10

    invoke-direct/range {v3 .. v11}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    return-object v3

    .line 70
    :cond_3
    iget-object p0, v4, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    sget-object v0, Lorg/jf/dexlib2/Format;->Format3rc:Lorg/jf/dexlib2/Format;

    if-ne p0, v0, :cond_4

    .line 71
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;

    .line 72
    new-instance p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getRegisterCount()I

    move-result p1

    invoke-direct {p0, v4, v0, p1, v11}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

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
    iget-object p1, p0, Lcn/mhook/protect/DexLogKill$1;->val$count:[I

    new-instance v0, Lcn/mhook/protect/DexLogKill$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcn/mhook/protect/DexLogKill$1$$ExternalSyntheticLambda0;-><init>([I)V

    return-object v0
.end method
