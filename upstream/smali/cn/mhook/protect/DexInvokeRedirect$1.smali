.class Lcn/mhook/protect/DexInvokeRedirect$1;
.super Lorg/jf/dexlib2/rewriter/RewriterModule;
.source "DexInvokeRedirect.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/protect/DexInvokeRedirect;->rewriteDex([BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[I)[B
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$count:[I

.field final synthetic val$fromClass:Ljava/lang/String;

.field final synthetic val$fromName:Ljava/lang/String;

.field final synthetic val$toClass:Ljava/lang/String;

.field final synthetic val$toName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcn/mhook/protect/DexInvokeRedirect$1;->val$fromClass:Ljava/lang/String;

    iput-object p2, p0, Lcn/mhook/protect/DexInvokeRedirect$1;->val$fromName:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/protect/DexInvokeRedirect$1;->val$count:[I

    iput-object p4, p0, Lcn/mhook/protect/DexInvokeRedirect$1;->val$toClass:Ljava/lang/String;

    iput-object p5, p0, Lcn/mhook/protect/DexInvokeRedirect$1;->val$toName:Ljava/lang/String;

    invoke-direct {p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;-><init>()V

    return-void
.end method

.method static synthetic lambda$getInstructionRewriter$0(Ljava/lang/String;Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;Lorg/jf/dexlib2/iface/instruction/Instruction;)Lorg/jf/dexlib2/iface/instruction/Instruction;
    .locals 10

    .line 45
    instance-of v0, p5, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 46
    :cond_0
    move-object v0, p5

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v0

    .line 47
    instance-of v1, v0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    if-nez v1, :cond_1

    goto :goto_0

    .line 48
    :cond_1
    check-cast v0, Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 49
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    .line 50
    aget p1, p2, p0

    add-int/lit8 p1, p1, 0x1

    aput p1, p2, p0

    .line 51
    new-instance v9, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    .line 52
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object p0

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v9, p3, p4, p0, p1}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    .line 53
    invoke-interface {p5}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v2

    .line 54
    iget-object p0, v2, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    sget-object p1, Lorg/jf/dexlib2/Format;->Format35c:Lorg/jf/dexlib2/Format;

    if-ne p0, p1, :cond_3

    .line 55
    check-cast p5, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;

    .line 56
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    invoke-interface {p5}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterCount()I

    move-result v3

    invoke-interface {p5}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v4

    invoke-interface {p5}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v5

    .line 57
    invoke-interface {p5}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v6

    invoke-interface {p5}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result v7

    invoke-interface {p5}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result v8

    invoke-direct/range {v1 .. v9}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    return-object v1

    .line 59
    :cond_3
    iget-object p0, v2, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    sget-object p1, Lorg/jf/dexlib2/Format;->Format3rc:Lorg/jf/dexlib2/Format;

    if-ne p0, p1, :cond_4

    .line 60
    check-cast p5, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;

    .line 61
    new-instance p0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;

    invoke-interface {p5}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result p1

    invoke-interface {p5}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getRegisterCount()I

    move-result p2

    invoke-direct {p0, v2, p1, p2, v9}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    return-object p0

    :cond_4
    :goto_0
    return-object p5
.end method


# virtual methods
.method public getInstructionRewriter(Lorg/jf/dexlib2/rewriter/Rewriters;)Lorg/jf/dexlib2/rewriter/Rewriter;
    .locals 6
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

    .line 44
    iget-object v1, p0, Lcn/mhook/protect/DexInvokeRedirect$1;->val$fromClass:Ljava/lang/String;

    iget-object v2, p0, Lcn/mhook/protect/DexInvokeRedirect$1;->val$fromName:Ljava/lang/String;

    iget-object v3, p0, Lcn/mhook/protect/DexInvokeRedirect$1;->val$count:[I

    iget-object v4, p0, Lcn/mhook/protect/DexInvokeRedirect$1;->val$toClass:Ljava/lang/String;

    iget-object v5, p0, Lcn/mhook/protect/DexInvokeRedirect$1;->val$toName:Ljava/lang/String;

    new-instance v0, Lcn/mhook/protect/DexInvokeRedirect$1$$ExternalSyntheticLambda0;

    invoke-direct/range {v0 .. v5}, Lcn/mhook/protect/DexInvokeRedirect$1$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Ljava/lang/String;[ILjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
