.class public final Lcn/mhook/npatch/ShellStubGenerator;
.super Ljava/lang/Object;
.source "ShellStubGenerator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/npatch/ShellStubGenerator$StubMethod;
    }
.end annotation


# static fields
.field private static final SHELL_TYPE_PREFIXES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x5

    .line 54
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Lcom/stub/"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "Lcom/qihoo/util/"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "Lcom/tencent/StubShell/"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "Lcom/secneo/apkwrapper/"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "Lcom/SecShell/"

    aput-object v2, v0, v1

    sput-object v0, Lcn/mhook/npatch/ShellStubGenerator;->SHELL_TYPE_PREFIXES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static emptyImpl(Lcn/mhook/npatch/ShellStubGenerator$StubMethod;)Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;
    .locals 20

    move-object/from16 v0, p0

    .line 306
    iget-object v1, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->params:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-boolean v2, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->isStatic:Z

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    add-int v9, v1, v2

    .line 309
    iget-object v1, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->ret:Ljava/lang/String;

    const-string v2, "Ljava/util/Enumeration;"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->params:Ljava/util/List;

    .line 310
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v1, v3, :cond_1

    iget-object v1, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->params:Ljava/util/List;

    .line 311
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v6, "Ldalvik/system/DexFile;"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 312
    invoke-static {v9, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    sub-int v3, v1, v9

    .line 314
    iget-boolean v0, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->isStatic:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    :goto_0
    move v10, v3

    .line 315
    new-instance v0, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-direct {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;-><init>(I)V

    .line 316
    new-instance v7, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v8, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v15, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    const-string v1, "entries"

    .line 318
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-direct {v15, v6, v1, v3, v2}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v9, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v7 .. v15}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 316
    invoke-virtual {v0, v7}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 319
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT_OBJECT:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v1, v2, v5}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 320
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->RETURN_OBJECT:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v1, v2, v5}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 321
    invoke-virtual {v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getMethodImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->of(Lorg/jf/dexlib2/iface/MethodImplementation;)Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    move-result-object v0

    return-object v0

    .line 326
    :cond_1
    iget-object v1, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->ret:Ljava/lang/String;

    const-string v2, "V"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v6, "permission"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 327
    iget-object v1, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->params:Ljava/util/List;

    const-string v6, "Landroid/app/Activity;"

    invoke-interface {v1, v6}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    .line 328
    iget-object v7, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->params:Ljava/util/List;

    const-string v8, "[Ljava/lang/String;"

    invoke-interface {v7, v8}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v7

    if-ltz v1, :cond_4

    if-ltz v7, :cond_4

    add-int/lit8 v10, v9, 0x1

    sub-int v11, v10, v9

    .line 333
    iget-boolean v12, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->isStatic:Z

    if-eqz v12, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    :goto_1
    add-int/2addr v1, v11

    .line 334
    iget-boolean v0, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->isStatic:Z

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 v7, v7, 0x1

    :goto_2
    add-int/2addr v11, v7

    .line 335
    new-instance v0, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-direct {v0, v10}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;-><init>(I)V

    .line 336
    new-instance v7, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;

    sget-object v10, Lorg/jf/dexlib2/Opcode;->CONST_4:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v7, v10, v9, v5}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v0, v7}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 337
    new-instance v7, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    move v10, v5

    sget-object v5, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v12, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    new-array v4, v4, [Ljava/lang/String;

    aput-object v8, v4, v10

    const-string v8, "I"

    aput-object v8, v4, v3

    .line 340
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, "requestPermissions"

    invoke-direct {v12, v6, v4, v3, v2}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v6, 0x3

    const/4 v10, 0x0

    move v8, v11

    const/4 v11, 0x0

    move-object v4, v7

    move v7, v1

    invoke-direct/range {v4 .. v12}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 337
    invoke-virtual {v0, v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 341
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->RETURN_VOID:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v1, v2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lorg/jf/dexlib2/Opcode;)V

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 342
    invoke-virtual {v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getMethodImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->of(Lorg/jf/dexlib2/iface/MethodImplementation;)Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    move-result-object v0

    return-object v0

    :cond_4
    move v10, v5

    .line 348
    iget-object v1, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->ret:Ljava/lang/String;

    const-string v5, "["

    const-string v6, "L"

    if-eqz v1, :cond_8

    iget-object v1, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->ret:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->ret:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    :cond_5
    move v1, v10

    .line 349
    :goto_3
    iget-object v7, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->params:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v1, v7, :cond_8

    .line 350
    iget-object v7, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->ret:Ljava/lang/String;

    iget-object v8, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->params:Ljava/util/List;

    invoke-interface {v8, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 351
    invoke-static {v9, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    sub-int v3, v2, v9

    .line 352
    iget-boolean v0, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->isStatic:Z

    if-eqz v0, :cond_6

    goto :goto_4

    :cond_6
    add-int/lit8 v1, v1, 0x1

    :goto_4
    add-int/2addr v3, v1

    .line 353
    new-instance v0, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-direct {v0, v2}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;-><init>(I)V

    .line 354
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->RETURN_OBJECT:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v1, v2, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 355
    invoke-virtual {v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getMethodImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->of(Lorg/jf/dexlib2/iface/MethodImplementation;)Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    move-result-object v0

    return-object v0

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 359
    :cond_8
    const-string v1, "J"

    iget-object v7, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->ret:Ljava/lang/String;

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    const-string v1, "D"

    iget-object v7, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->ret:Ljava/lang/String;

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_5

    :cond_9
    move v1, v10

    goto :goto_6

    :cond_a
    :goto_5
    move v1, v3

    :goto_6
    if-eqz v1, :cond_b

    move v3, v4

    .line 360
    :cond_b
    invoke-static {v9, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 362
    new-instance v4, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-direct {v4, v3}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;-><init>(I)V

    .line 363
    iget-boolean v7, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->isCtor:Z

    if-eqz v7, :cond_c

    sub-int v14, v3, v9

    .line 365
    new-instance v11, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v12, Lorg/jf/dexlib2/Opcode;->INVOKE_DIRECT:Lorg/jf/dexlib2/Opcode;

    new-instance v0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v3, "Ljava/lang/Object;"

    const-string v5, "<init>"

    invoke-direct {v0, v3, v5, v1, v2}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v13, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v19, v0

    invoke-direct/range {v11 .. v19}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v4, v11}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 369
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v1, Lorg/jf/dexlib2/Opcode;->RETURN_VOID:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lorg/jf/dexlib2/Opcode;)V

    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    goto :goto_7

    .line 370
    :cond_c
    iget-object v3, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->ret:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 371
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v1, Lorg/jf/dexlib2/Opcode;->RETURN_VOID:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lorg/jf/dexlib2/Opcode;)V

    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    goto :goto_7

    :cond_d
    if-eqz v1, :cond_e

    .line 373
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21s;

    sget-object v1, Lorg/jf/dexlib2/Opcode;->CONST_WIDE_16:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v1, v10, v10}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21s;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 374
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v1, Lorg/jf/dexlib2/Opcode;->RETURN_WIDE:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v1, v10}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    goto :goto_7

    .line 375
    :cond_e
    iget-object v1, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->ret:Ljava/lang/String;

    if-eqz v1, :cond_f

    iget-object v1, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->ret:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_10

    :cond_f
    iget-object v1, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->ret:Ljava/lang/String;

    if-eqz v1, :cond_11

    iget-object v0, v0, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->ret:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 376
    :cond_10
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;

    sget-object v1, Lorg/jf/dexlib2/Opcode;->CONST_4:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v1, v10, v10}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 377
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v1, Lorg/jf/dexlib2/Opcode;->RETURN_OBJECT:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v1, v10}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    goto :goto_7

    .line 379
    :cond_11
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;

    sget-object v1, Lorg/jf/dexlib2/Opcode;->CONST_4:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v1, v10, v10}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11n;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 380
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v1, Lorg/jf/dexlib2/Opcode;->RETURN:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v1, v10}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 382
    :goto_7
    invoke-virtual {v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getMethodImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->of(Lorg/jf/dexlib2/iface/MethodImplementation;)Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    move-result-object v0

    return-object v0
.end method

.method public static ensureDefaultApplication(Ljava/io/File;Ljava/util/function/Consumer;)Z
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 244
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 246
    :cond_0
    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 247
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 248
    array-length v3, v0

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v0, v4

    .line 249
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, ".dex"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 251
    :cond_2
    invoke-static {v2}, Lcn/mhook/npatch/DexScanner;->findApplicationHierarchy(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 252
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    if-eqz p1, :cond_3

    .line 253
    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5df2\u6709 Application \u5019\u9009 "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u4e2a\uff0c\u65e0\u9700\u6ce8\u5165\u9ed8\u8ba4 Application"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_3
    return v1

    .line 259
    :cond_4
    new-instance v0, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;-><init>(I)V

    .line 260
    new-instance v2, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v3, Lorg/jf/dexlib2/Opcode;->INVOKE_DIRECT:Lorg/jf/dexlib2/Opcode;

    new-instance v10, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const-string v5, "V"

    const-string v6, "Landroid/app/Application;"

    const-string v7, "<init>"

    invoke-direct {v10, v6, v7, v4, v5}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v10}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v0, v2}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 264
    new-instance v2, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v3, Lorg/jf/dexlib2/Opcode;->RETURN_VOID:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v2, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lorg/jf/dexlib2/Opcode;)V

    invoke-virtual {v0, v2}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 265
    invoke-virtual {v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getMethodImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->of(Lorg/jf/dexlib2/iface/MethodImplementation;)Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    move-result-object v10

    .line 266
    new-instance v2, Lorg/jf/dexlib2/immutable/ImmutableMethod;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    sget-object v0, Lorg/jf/dexlib2/AccessFlags;->PUBLIC:Lorg/jf/dexlib2/AccessFlags;

    .line 268
    invoke-virtual {v0}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v0

    sget-object v3, Lorg/jf/dexlib2/AccessFlags;->CONSTRUCTOR:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v3}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v3

    or-int v7, v0, v3

    const/4 v8, 0x0

    move-object v0, v8

    check-cast v0, Ljava/util/Set;

    const-string v3, "Lmhook/bridge/DefaultApp;"

    const-string v4, "<init>"

    const-string v6, "V"

    move-object v9, v8

    invoke-direct/range {v2 .. v10}, Lorg/jf/dexlib2/immutable/ImmutableMethod;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Lorg/jf/dexlib2/iface/MethodImplementation;)V

    .line 273
    new-instance v3, Lorg/jf/dexlib2/immutable/ImmutableClassDef;

    sget-object v0, Lorg/jf/dexlib2/AccessFlags;->PUBLIC:Lorg/jf/dexlib2/AccessFlags;

    .line 275
    invoke-virtual {v0}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v0

    or-int/lit8 v5, v0, 0x20

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 282
    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v12

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    const-string v4, "Lmhook/bridge/DefaultApp;"

    const-string v6, "Landroid/app/Application;"

    const/4 v9, 0x0

    invoke-direct/range {v3 .. v13}, Lorg/jf/dexlib2/immutable/ImmutableClassDef;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/util/Collection;Ljava/lang/String;Ljava/util/Collection;Ljava/lang/Iterable;Ljava/lang/Iterable;Ljava/lang/Iterable;Ljava/lang/Iterable;)V

    .line 285
    new-instance v0, Ljava/io/File;

    const-string v2, "classes_stub.dex"

    invoke-direct {v0, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 286
    new-instance p0, Lorg/jf/dexlib2/writer/pool/DexPool;

    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/jf/dexlib2/writer/pool/DexPool;-><init>(Lorg/jf/dexlib2/Opcodes;)V

    .line 287
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 289
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v2

    .line 290
    new-instance v4, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v5

    invoke-direct {v4, v5, v2}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[B)V

    .line 291
    invoke-virtual {v4}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/ClassDef;

    .line 292
    invoke-virtual {p0, v4}, Lorg/jf/dexlib2/writer/pool/DexPool;->internClass(Lorg/jf/dexlib2/iface/ClassDef;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 297
    :catchall_0
    :cond_5
    invoke-virtual {p0, v3}, Lorg/jf/dexlib2/writer/pool/DexPool;->internClass(Lorg/jf/dexlib2/iface/ClassDef;)V

    .line 298
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 299
    :try_start_1
    new-instance v3, Lorg/jf/dexlib2/writer/io/FileDataStore;

    invoke-direct {v3, v0}, Lorg/jf/dexlib2/writer/io/FileDataStore;-><init>(Ljava/io/File;)V

    invoke-virtual {p0, v3}, Lorg/jf/dexlib2/writer/pool/DexPool;->writeTo(Lorg/jf/dexlib2/writer/io/DexDataStore;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 300
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    if-eqz p1, :cond_6

    .line 301
    const-string p0, "dump \u5185\u65e0\u771f\u5b9e Application\uff1a\u6ce8\u5165\u9ed8\u8ba4 Application \u5b50\u7c7b mhook.bridge.DefaultApp"

    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_6
    return v1

    :catchall_1
    move-exception v0

    move-object p0, v0

    .line 298
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
.end method

.method public static generate(Ljava/io/File;Ljava/util/function/Consumer;)I
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p1

    .line 99
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 101
    :cond_0
    invoke-static {v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 103
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 104
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 106
    array-length v5, v1

    move v6, v2

    :goto_0
    const-string v7, "classes_stub.dex"

    if-ge v6, v5, :cond_f

    aget-object v9, v1, v6

    .line 107
    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v10

    if-eqz v10, :cond_e

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, ".dex"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_1

    goto/16 :goto_7

    .line 108
    :cond_1
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    goto/16 :goto_7

    .line 111
    :cond_2
    :try_start_0
    invoke-virtual {v9}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v7

    invoke-static {v7}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v7

    .line 117
    new-instance v9, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v10

    invoke-direct {v9, v10, v7}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 121
    invoke-virtual {v9}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/jf/dexlib2/iface/ClassDef;

    .line 122
    invoke-interface {v10}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v3, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 124
    :cond_3
    invoke-virtual {v9}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_e

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/jf/dexlib2/iface/ClassDef;

    .line 125
    invoke-interface {v9}, Lorg/jf/dexlib2/iface/ClassDef;->getMethods()Ljava/lang/Iterable;

    move-result-object v9

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_5
    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/jf/dexlib2/iface/Method;

    .line 126
    invoke-interface {v10}, Lorg/jf/dexlib2/iface/Method;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v10

    if-nez v10, :cond_6

    goto :goto_2

    .line 128
    :cond_6
    invoke-interface {v10}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v10

    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_7
    :goto_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_5

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 129
    instance-of v12, v11, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    if-nez v12, :cond_8

    goto :goto_3

    .line 130
    :cond_8
    move-object v12, v11

    check-cast v12, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {v12}, Lorg/jf/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v12

    .line 131
    instance-of v13, v12, Lorg/jf/dexlib2/iface/reference/MethodReference;

    if-eqz v13, :cond_d

    .line 132
    check-cast v12, Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 133
    invoke-interface {v12}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v13

    .line 134
    invoke-static {v13}, Lcn/mhook/npatch/ShellStubGenerator;->isShellType(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_9

    goto :goto_3

    .line 135
    :cond_9
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v11

    .line 136
    sget-object v14, Lorg/jf/dexlib2/Opcode;->INVOKE_STATIC:Lorg/jf/dexlib2/Opcode;

    if-eq v11, v14, :cond_b

    sget-object v14, Lorg/jf/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lorg/jf/dexlib2/Opcode;

    if-ne v11, v14, :cond_a

    goto :goto_4

    :cond_a
    move/from16 v19, v2

    goto :goto_5

    :cond_b
    :goto_4
    const/16 v19, 0x1

    .line 137
    :goto_5
    const-string v11, "<init>"

    invoke-interface {v12}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v20

    .line 138
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 139
    invoke-interface {v12}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_6
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_c

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/CharSequence;

    invoke-virtual {v15}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-interface {v11, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 140
    :cond_c
    new-instance v15, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;

    invoke-interface {v12}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v16

    invoke-interface {v12}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v18

    move-object/from16 v17, v11

    invoke-direct/range {v15 .. v20}, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;ZZ)V

    .line 141
    new-instance v11, Lcn/mhook/npatch/ShellStubGenerator$$ExternalSyntheticLambda0;

    invoke-direct {v11}, Lcn/mhook/npatch/ShellStubGenerator$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v4, v13, v11}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map;

    invoke-virtual {v15}, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->sig()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v11, v12, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_3

    .line 142
    :cond_d
    instance-of v11, v12, Lorg/jf/dexlib2/iface/reference/TypeReference;

    if-eqz v11, :cond_7

    .line 143
    check-cast v12, Lorg/jf/dexlib2/iface/reference/TypeReference;

    invoke-interface {v12}, Lorg/jf/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object v11

    .line 144
    invoke-static {v11}, Lcn/mhook/npatch/ShellStubGenerator;->isShellType(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_7

    .line 145
    new-instance v12, Lcn/mhook/npatch/ShellStubGenerator$$ExternalSyntheticLambda1;

    invoke-direct {v12}, Lcn/mhook/npatch/ShellStubGenerator$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v4, v11, v12}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    goto/16 :goto_3

    :catchall_0
    :cond_e
    :goto_7
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 154
    :cond_f
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 155
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_11

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 156
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_10

    goto :goto_8

    .line 157
    :cond_10
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    invoke-interface {v1, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 159
    :cond_11
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_12

    return v2

    .line 163
    :cond_12
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 165
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v5, v2

    :goto_9
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 166
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    move-object v11, v9

    check-cast v11, Ljava/lang/String;

    .line 167
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 168
    new-instance v20, Ljava/util/ArrayList;

    invoke-direct/range {v20 .. v20}, Ljava/util/ArrayList;-><init>()V

    .line 170
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v10, v2

    :goto_a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_18

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;

    .line 171
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 172
    iget-object v14, v12, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->params:Ljava/util/List;

    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_b
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_13

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    new-instance v2, Lorg/jf/dexlib2/immutable/ImmutableMethodParameter;

    const/4 v8, 0x0

    move-object/from16 v16, v8

    check-cast v16, Ljava/util/Set;

    invoke-direct {v2, v15, v8, v8}, Lorg/jf/dexlib2/immutable/ImmutableMethodParameter;-><init>(Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;)V

    invoke-interface {v13, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    goto :goto_b

    .line 175
    :cond_13
    iget-boolean v2, v12, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->isCtor:Z

    if-eqz v2, :cond_14

    .line 176
    sget-object v2, Lorg/jf/dexlib2/AccessFlags;->PUBLIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v2}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v2

    sget-object v8, Lorg/jf/dexlib2/AccessFlags;->CONSTRUCTOR:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v8}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v8

    or-int/2addr v2, v8

    move v15, v2

    const/4 v2, 0x1

    goto :goto_d

    .line 178
    :cond_14
    iget-boolean v2, v12, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->isStatic:Z

    if-eqz v2, :cond_15

    .line 179
    sget-object v2, Lorg/jf/dexlib2/AccessFlags;->PUBLIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v2}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v2

    sget-object v8, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v8}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v8

    or-int/2addr v2, v8

    goto :goto_c

    .line 181
    :cond_15
    sget-object v2, Lorg/jf/dexlib2/AccessFlags;->PUBLIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v2}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v2

    :goto_c
    move v15, v2

    move v2, v10

    .line 183
    :goto_d
    new-instance v10, Lorg/jf/dexlib2/immutable/ImmutableMethod;

    iget-object v8, v12, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->name:Ljava/lang/String;

    iget-object v14, v12, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->ret:Ljava/lang/String;

    const/16 v16, 0x0

    move-object/from16 v17, v16

    check-cast v17, Ljava/util/Set;

    .line 187
    invoke-static {v12}, Lcn/mhook/npatch/ShellStubGenerator;->emptyImpl(Lcn/mhook/npatch/ShellStubGenerator$StubMethod;)Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    move-result-object v18

    move-object/from16 v17, v16

    move/from16 v19, v2

    move-object v2, v12

    move-object v12, v8

    move-object/from16 v8, v20

    invoke-direct/range {v10 .. v18}, Lorg/jf/dexlib2/immutable/ImmutableMethod;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Lorg/jf/dexlib2/iface/MethodImplementation;)V

    .line 188
    iget-boolean v12, v2, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->isStatic:Z

    if-nez v12, :cond_17

    iget-boolean v2, v2, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;->isCtor:Z

    if-eqz v2, :cond_16

    goto :goto_e

    .line 189
    :cond_16
    invoke-interface {v8, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 188
    :cond_17
    :goto_e
    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_f
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v20, v8

    move/from16 v10, v19

    const/4 v2, 0x0

    goto/16 :goto_a

    :cond_18
    move-object/from16 v8, v20

    if-nez v10, :cond_19

    .line 194
    new-instance v10, Lorg/jf/dexlib2/immutable/ImmutableMethod;

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    sget-object v2, Lorg/jf/dexlib2/AccessFlags;->PUBLIC:Lorg/jf/dexlib2/AccessFlags;

    .line 196
    invoke-virtual {v2}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v2

    sget-object v6, Lorg/jf/dexlib2/AccessFlags;->CONSTRUCTOR:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v6}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v6

    or-int v15, v2, v6

    const/16 v16, 0x0

    move-object/from16 v2, v16

    check-cast v2, Ljava/util/Set;

    new-instance v21, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;

    new-instance v23, Ljava/util/ArrayList;

    invoke-direct/range {v23 .. v23}, Ljava/util/ArrayList;-><init>()V

    const/16 v25, 0x0

    const/16 v26, 0x1

    const-string v22, "<init>"

    const-string v24, "V"

    invoke-direct/range {v21 .. v26}, Lcn/mhook/npatch/ShellStubGenerator$StubMethod;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;ZZ)V

    .line 199
    invoke-static/range {v21 .. v21}, Lcn/mhook/npatch/ShellStubGenerator;->emptyImpl(Lcn/mhook/npatch/ShellStubGenerator$StubMethod;)Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    move-result-object v18

    const-string v12, "<init>"

    const-string v14, "V"

    move-object/from16 v17, v16

    invoke-direct/range {v10 .. v18}, Lorg/jf/dexlib2/immutable/ImmutableMethod;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Lorg/jf/dexlib2/iface/MethodImplementation;)V

    .line 194
    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    .line 202
    :cond_19
    new-instance v10, Lorg/jf/dexlib2/immutable/ImmutableClassDef;

    sget-object v2, Lorg/jf/dexlib2/AccessFlags;->PUBLIC:Lorg/jf/dexlib2/AccessFlags;

    .line 204
    invoke-virtual {v2}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v2

    or-int/lit8 v12, v2, 0x20

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    new-instance v17, Ljava/util/ArrayList;

    invoke-direct/range {v17 .. v17}, Ljava/util/ArrayList;-><init>()V

    new-instance v18, Ljava/util/ArrayList;

    invoke-direct/range {v18 .. v18}, Ljava/util/ArrayList;-><init>()V

    const-string v13, "Ljava/lang/Object;"

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v20, v8

    move-object/from16 v19, v9

    invoke-direct/range {v10 .. v20}, Lorg/jf/dexlib2/immutable/ImmutableClassDef;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/util/Collection;Ljava/lang/String;Ljava/util/Collection;Ljava/lang/Iterable;Ljava/lang/Iterable;Ljava/lang/Iterable;Ljava/lang/Iterable;)V

    .line 213
    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    goto/16 :goto_9

    .line 217
    :cond_1a
    new-instance v2, Ljava/io/File;

    move-object/from16 v4, p0

    invoke-direct {v2, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 218
    new-instance v4, Lorg/jf/dexlib2/writer/pool/DexPool;

    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v6

    invoke-direct {v4, v6}, Lorg/jf/dexlib2/writer/pool/DexPool;-><init>(Lorg/jf/dexlib2/Opcodes;)V

    .line 219
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_10
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1b

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/jf/dexlib2/immutable/ImmutableClassDef;

    .line 220
    invoke-virtual {v4, v7}, Lorg/jf/dexlib2/writer/pool/DexPool;->internClass(Lorg/jf/dexlib2/iface/ClassDef;)V

    goto :goto_10

    .line 222
    :cond_1b
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 223
    :try_start_1
    new-instance v7, Lorg/jf/dexlib2/writer/io/FileDataStore;

    invoke-direct {v7, v2}, Lorg/jf/dexlib2/writer/io/FileDataStore;-><init>(Ljava/io/File;)V

    invoke-virtual {v4, v7}, Lorg/jf/dexlib2/writer/pool/DexPool;->writeTo(Lorg/jf/dexlib2/writer/io/DexDataStore;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 224
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    if-eqz v0, :cond_1c

    .line 227
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u58f3\u6869\u7a7a\u5b9e\u73b0\uff1a"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 228
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u4e2a\u7c7b / "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u4e2a\u65b9\u6cd5 -> classes_stub.dex"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 231
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 232
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "  \u6869\u7c7b "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string/jumbo v6, "\uff1a"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u65b9\u6cd5"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_11

    :cond_1c
    return v5

    :catchall_1
    move-exception v0

    move-object v1, v0

    .line 222
    :try_start_2
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_12

    :catchall_2
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_12
    throw v1
.end method

.method private static isShellType(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 87
    :cond_0
    sget-object v1, Lcn/mhook/npatch/ShellStubGenerator;->SHELL_TYPE_PREFIXES:[Ljava/lang/String;

    array-length v2, v1

    :goto_0
    if-ge v0, v2, :cond_2

    aget-object v3, v1, v0

    .line 88
    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 90
    :cond_2
    const-string v0, "/StubApp;"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$generate$0(Ljava/lang/String;)Ljava/util/Map;
    .locals 0

    .line 141
    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$generate$1(Ljava/lang/String;)Ljava/util/Map;
    .locals 0

    .line 145
    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    return-object p0
.end method
