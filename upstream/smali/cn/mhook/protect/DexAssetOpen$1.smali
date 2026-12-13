.class Lcn/mhook/protect/DexAssetOpen$1;
.super Lorg/jf/dexlib2/rewriter/RewriterModule;
.source "DexAssetOpen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/protect/DexAssetOpen;->rewriteDex([B[I)[B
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

    .line 48
    iput-object p1, p0, Lcn/mhook/protect/DexAssetOpen$1;->val$count:[I

    invoke-direct {p0}, Lorg/jf/dexlib2/rewriter/RewriterModule;-><init>()V

    return-void
.end method

.method static synthetic lambda$getInstructionRewriter$0([ILorg/jf/dexlib2/iface/instruction/Instruction;)Lorg/jf/dexlib2/iface/instruction/Instruction;
    .locals 17

    move-object/from16 v0, p1

    .line 52
    instance-of v1, v0, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    if-nez v1, :cond_0

    goto/16 :goto_0

    .line 53
    :cond_0
    move-object v1, v0

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v1

    .line 54
    instance-of v2, v1, Lorg/jf/dexlib2/iface/reference/MethodReference;

    if-nez v2, :cond_1

    goto/16 :goto_0

    .line 55
    :cond_1
    check-cast v1, Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 56
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Landroid/content/res/AssetManager;"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v4, "open"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto/16 :goto_0

    .line 57
    :cond_2
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v5, 0x1

    if-ne v2, v5, :cond_5

    .line 58
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v2

    const/4 v6, 0x0

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    const-string v7, "Ljava/lang/String;"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 59
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Ljava/io/InputStream;"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    .line 60
    :cond_3
    aget v1, p0, v6

    add-int/2addr v1, v5

    aput v1, p0, v6

    .line 61
    new-instance v1, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    sget-object v8, Lcn/mhook/protect/DexAssetOpen;->LOADER_CLASS:Ljava/lang/String;

    const/4 v9, 0x2

    new-array v9, v9, [Ljava/lang/String;

    aput-object v3, v9, v6

    aput-object v7, v9, v5

    .line 62
    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v1, v8, v4, v3, v2}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    .line 63
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v2

    .line 64
    iget-object v3, v2, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    sget-object v4, Lorg/jf/dexlib2/Format;->Format35c:Lorg/jf/dexlib2/Format;

    if-ne v3, v4, :cond_4

    .line 65
    check-cast v0, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;

    .line 66
    new-instance v8, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v9, Lorg/jf/dexlib2/Opcode;->INVOKE_STATIC:Lorg/jf/dexlib2/Opcode;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterCount()I

    move-result v10

    .line 67
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v11

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v12

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v13

    .line 68
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result v14

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result v15

    move-object/from16 v16, v1

    invoke-direct/range {v8 .. v16}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    return-object v8

    .line 70
    :cond_4
    iget-object v2, v2, Lorg/jf/dexlib2/Opcode;->format:Lorg/jf/dexlib2/Format;

    sget-object v3, Lorg/jf/dexlib2/Format;->Format3rc:Lorg/jf/dexlib2/Format;

    if-ne v2, v3, :cond_5

    .line 71
    check-cast v0, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;

    .line 72
    new-instance v2, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;

    sget-object v3, Lorg/jf/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lorg/jf/dexlib2/Opcode;

    .line 73
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result v4

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/RegisterRangeInstruction;->getRegisterCount()I

    move-result v0

    invoke-direct {v2, v3, v4, v0, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    return-object v2

    :cond_5
    :goto_0
    return-object v0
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

    .line 51
    iget-object p1, p0, Lcn/mhook/protect/DexAssetOpen$1;->val$count:[I

    new-instance v0, Lcn/mhook/protect/DexAssetOpen$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcn/mhook/protect/DexAssetOpen$1$$ExternalSyntheticLambda0;-><init>([I)V

    return-object v0
.end method
