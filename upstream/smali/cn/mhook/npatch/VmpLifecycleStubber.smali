.class public final Lcn/mhook/npatch/VmpLifecycleStubber;
.super Ljava/lang/Object;
.source "VmpLifecycleStubber.java"


# static fields
.field private static final LIFECYCLE:[Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$smisTarget(Lorg/jf/dexlib2/iface/Method;)Z
    .locals 0

    invoke-static {p0}, Lcn/mhook/npatch/VmpLifecycleStubber;->isTarget(Lorg/jf/dexlib2/iface/Method;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smlooksSplash(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcn/mhook/npatch/VmpLifecycleStubber;->looksSplash(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smsplashImpl(Lorg/jf/dexlib2/iface/Method;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;
    .locals 0

    invoke-static {p0, p1}, Lcn/mhook/npatch/VmpLifecycleStubber;->splashImpl(Lorg/jf/dexlib2/iface/Method;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smstubSuper(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;
    .locals 0

    invoke-static {p0}, Lcn/mhook/npatch/VmpLifecycleStubber;->stubSuper(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x1d

    .line 44
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "onCreate"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "onStart"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "onResume"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "onPause"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "onStop"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "onDestroy"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "onRestart"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "onNewIntent"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "onActivityResult"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "onRequestPermissionsResult"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "onSaveInstanceState"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "onRestoreInstanceState"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "onPostCreate"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "onPostResume"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "onConfigurationChanged"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "onWindowFocusChanged"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "onCreateOptionsMenu"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "onPrepareOptionsMenu"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "onOptionsItemSelected"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "onCreateView"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "onViewCreated"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "onAttach"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "onDetach"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "onDestroyView"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "onStartCommand"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "onBind"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "onHandleIntent"

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const-string v2, "onCreateContextMenu"

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    const-string v2, "onContextItemSelected"

    aput-object v2, v0, v1

    sput-object v0, Lcn/mhook/npatch/VmpLifecycleStubber;->LIFECYCLE:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static clamp(I)I
    .locals 1

    if-gez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/16 v0, 0xf

    if-le p0, v0, :cond_1

    return v0

    :cond_1
    return p0
.end method

.method private static emitInvokeSuper(Lorg/jf/dexlib2/builder/MethodImplementationBuilder;IILorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;)V
    .locals 10

    const/4 v0, 0x5

    if-gt p2, v0, :cond_0

    .line 357
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->INVOKE_SUPER:Lorg/jf/dexlib2/Opcode;

    .line 358
    invoke-static {p1}, Lcn/mhook/npatch/VmpLifecycleStubber;->clamp(I)I

    move-result v4

    add-int/lit8 v0, p1, 0x1

    invoke-static {v0}, Lcn/mhook/npatch/VmpLifecycleStubber;->clamp(I)I

    move-result v5

    add-int/lit8 v0, p1, 0x2

    invoke-static {v0}, Lcn/mhook/npatch/VmpLifecycleStubber;->clamp(I)I

    move-result v6

    add-int/lit8 v0, p1, 0x3

    invoke-static {v0}, Lcn/mhook/npatch/VmpLifecycleStubber;->clamp(I)I

    move-result v7

    add-int/lit8 p1, p1, 0x4

    invoke-static {p1}, Lcn/mhook/npatch/VmpLifecycleStubber;->clamp(I)I

    move-result v8

    move v3, p2

    move-object v9, p3

    invoke-direct/range {v1 .. v9}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 357
    invoke-virtual {p0, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    return-void

    :cond_0
    move v3, p2

    move-object v9, p3

    .line 360
    new-instance p2, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;

    sget-object p3, Lorg/jf/dexlib2/Opcode;->INVOKE_SUPER_RANGE:Lorg/jf/dexlib2/Opcode;

    invoke-direct {p2, p3, p1, v3, v9}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lorg/jf/dexlib2/Opcode;IILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {p0, p2}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    return-void
.end method

.method private static emitReturn(Lorg/jf/dexlib2/builder/MethodImplementationBuilder;Ljava/lang/String;I)V
    .locals 1

    .line 365
    const-string v0, "V"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 366
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object p2, Lorg/jf/dexlib2/Opcode;->RETURN_VOID:Lorg/jf/dexlib2/Opcode;

    invoke-direct {p1, p2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lorg/jf/dexlib2/Opcode;)V

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 367
    :cond_0
    const-string v0, "J"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "D"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 370
    :cond_1
    const-string v0, "L"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "["

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    .line 374
    :cond_2
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v0, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT:Lorg/jf/dexlib2/Opcode;

    invoke-direct {p1, v0, p2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 375
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v0, Lorg/jf/dexlib2/Opcode;->RETURN:Lorg/jf/dexlib2/Opcode;

    invoke-direct {p1, v0, p2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 371
    :cond_3
    :goto_0
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v0, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT_OBJECT:Lorg/jf/dexlib2/Opcode;

    invoke-direct {p1, v0, p2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 372
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v0, Lorg/jf/dexlib2/Opcode;->RETURN_OBJECT:Lorg/jf/dexlib2/Opcode;

    invoke-direct {p1, v0, p2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 368
    :cond_4
    :goto_1
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v0, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT_WIDE:Lorg/jf/dexlib2/Opcode;

    invoke-direct {p1, v0, p2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 369
    new-instance p1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v0, Lorg/jf/dexlib2/Opcode;->RETURN_WIDE:Lorg/jf/dexlib2/Opcode;

    invoke-direct {p1, v0, p2}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lorg/jf/dexlib2/Opcode;I)V

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    return-void
.end method

.method private static findMainType(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/Set;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p3, :cond_3

    .line 144
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 147
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    const/4 v0, 0x0

    const/high16 v1, -0x80000000

    :cond_0
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 148
    invoke-static {v2}, Lcn/mhook/npatch/VmpLifecycleStubber;->toType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 149
    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 150
    :cond_1
    invoke-static {v2, p4}, Lcn/mhook/npatch/VmpLifecycleStubber;->scoreMain(Ljava/lang/String;Ljava/util/Set;)I

    move-result v3

    if-le v3, v1, :cond_0

    move-object v0, v2

    move v1, v3

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_3

    return-object v0

    .line 158
    :cond_3
    invoke-static {p0, p1, p2}, Lcn/mhook/npatch/VmpLifecycleStubber;->findMainTypeFromDex(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static findMainTypeFromDex(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 189
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 190
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catchall_0
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/16 v2, 0x2f

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 192
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v1

    .line 193
    new-instance v3, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v4

    invoke-direct {v3, v4, v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[B)V

    .line 194
    invoke-virtual {v3}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/ClassDef;

    .line 195
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v3

    .line 196
    invoke-virtual {v3, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    .line 197
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 198
    const-string v5, "MainActivity"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 203
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    const/4 p2, 0x0

    if-eqz p0, :cond_3

    return-object p2

    :cond_3
    if-nez p1, :cond_4

    goto :goto_1

    :cond_4
    const/16 p0, 0x2e

    .line 204
    invoke-virtual {p1, p0, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p2

    .line 205
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    const-string v1, "L"

    if-eqz p1, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v2, "/HomePage/"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    if-eqz p2, :cond_5

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_6
    return-object p1

    :cond_7
    if-eqz p2, :cond_9

    .line 206
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_9

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    return-object p1

    :cond_9
    const/4 p0, 0x0

    .line 207
    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private static isLifecycle(Ljava/lang/String;)Z
    .locals 5

    .line 59
    sget-object v0, Lcn/mhook/npatch/VmpLifecycleStubber;->LIFECYCLE:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 60
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private static isTarget(Lorg/jf/dexlib2/iface/Method;)Z
    .locals 3

    .line 278
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v0

    sget-object v1, Lorg/jf/dexlib2/AccessFlags;->NATIVE:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v1}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v1

    and-int/2addr v0, v1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 279
    :cond_0
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v0

    sget-object v2, Lorg/jf/dexlib2/AccessFlags;->ABSTRACT:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v2}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v2

    and-int/2addr v0, v2

    if-eqz v0, :cond_1

    return v1

    .line 280
    :cond_1
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/npatch/VmpLifecycleStubber;->isLifecycle(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static looksSplash(Ljava/lang/String;)Z
    .locals 1

    .line 66
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 67
    const-string/jumbo v0, "splash"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "launch"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string/jumbo v0, "welcome"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "guide"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static patchAll(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/Set;Ljava/util/function/Consumer;)I
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 90
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 92
    :cond_0
    invoke-static {p0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 93
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 94
    array-length v2, p0

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, p0, v3

    .line 95
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, ".dex"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 97
    :cond_2
    invoke-static {p2}, Lcn/mhook/npatch/VmpLifecycleStubber;->toType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x1

    if-eqz p0, :cond_4

    .line 99
    invoke-static {p0}, Lcn/mhook/npatch/VmpLifecycleStubber;->looksSplash(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4

    const-string v3, "Splash"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    move v2, v0

    .line 101
    :cond_4
    :goto_1
    invoke-static {v1, p1, p0, p3, p4}, Lcn/mhook/npatch/VmpLifecycleStubber;->findMainType(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    if-eqz p5, :cond_8

    .line 103
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "VMP: \u5165\u53e3="

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p2, :cond_5

    goto :goto_2

    :cond_5
    const-string/jumbo p2, "\u672a\u8bc6\u522b"

    :goto_2
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    if-eqz v2, :cond_6

    .line 104
    const-string/jumbo p3, "\uff08\u6309\u542f\u52a8\u9875\u5904\u7406\uff09"

    goto :goto_3

    :cond_6
    const-string/jumbo p3, "\uff08\u6309\u4e3b\u9875\u5904\u7406\uff0c\u4e0d\u8df3\u8f6c\uff09"

    :goto_3
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string/jumbo p3, "\uff0c\u76ee\u6807\u4e3b\u9875="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    if-eqz p1, :cond_7

    move-object p3, p1

    goto :goto_4

    .line 105
    :cond_7
    const-string/jumbo p3, "\u672a\u627e\u5230"

    :goto_4
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 103
    invoke-interface {p5, p2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 108
    :cond_8
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_9
    :goto_5
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_a

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/io/File;

    .line 110
    :try_start_0
    invoke-static {p3, p1, p0, v2}, Lcn/mhook/npatch/VmpLifecycleStubber;->patchFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/2addr v0, p3

    goto :goto_5

    :catchall_0
    move-exception p4

    if-eqz p5, :cond_9

    .line 112
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "VMP \u8865\u4e01\u8df3\u8fc7 "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string/jumbo v1, "\uff1a"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p5, p3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_5

    :cond_a
    return v0
.end method

.method public static patchAll(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/function/Consumer;)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    .line 84
    invoke-static/range {v0 .. v5}, Lcn/mhook/npatch/VmpLifecycleStubber;->patchAll(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/Set;Ljava/util/function/Consumer;)I

    move-result p0

    return p0
.end method

.method public static patchAll(Ljava/io/File;Ljava/lang/String;Ljava/util/function/Consumer;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    const/4 v0, 0x0

    .line 72
    invoke-static {p0, p1, v0, v0, p2}, Lcn/mhook/npatch/VmpLifecycleStubber;->patchAll(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/function/Consumer;)I

    move-result p0

    return p0
.end method

.method private static patchFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Z)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 211
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v0

    .line 212
    const-string/jumbo v1, "vmplife_"

    const-string v2, ".dex"

    invoke-static {v1, v2}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 213
    invoke-virtual {v1}, Ljava/io/File;->deleteOnExit()V

    .line 215
    :try_start_0
    invoke-static {v0, v1, p1, p2, p3}, Lcn/mhook/npatch/VmpLifecycleStubber;->patchFromBytes([BLjava/io/File;Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p1

    if-lez p1, :cond_0

    .line 217
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p2

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/nio/file/CopyOption;

    sget-object v0, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    const/4 v2, 0x0

    aput-object v0, p3, v2

    invoke-static {p2, p0, p3}, Ljava/nio/file/Files;->copy(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 222
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    return p1

    :catchall_0
    move-exception p0

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 223
    throw p0
.end method

.method public static patchFromBytes([BLjava/io/File;Ljava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 227
    invoke-static {p0, p1, p2, v0, v1}, Lcn/mhook/npatch/VmpLifecycleStubber;->patchFromBytes([BLjava/io/File;Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p0

    return p0
.end method

.method public static patchFromBytes([BLjava/io/File;Ljava/lang/String;Ljava/lang/String;Z)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 232
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[B)V

    const/4 p0, 0x0

    .line 233
    filled-new-array {p0}, [I

    move-result-object v1

    .line 234
    new-instance v2, Lorg/jf/dexlib2/rewriter/DexRewriter;

    new-instance v3, Lcn/mhook/npatch/VmpLifecycleStubber$1;

    invoke-direct {v3, p3, p4, p2, v1}, Lcn/mhook/npatch/VmpLifecycleStubber$1;-><init>(Ljava/lang/String;ZLjava/lang/String;[I)V

    invoke-direct {v2, v3}, Lorg/jf/dexlib2/rewriter/DexRewriter;-><init>(Lorg/jf/dexlib2/rewriter/RewriterModule;)V

    .line 262
    invoke-virtual {v2}, Lorg/jf/dexlib2/rewriter/DexRewriter;->getDexFileRewriter()Lorg/jf/dexlib2/rewriter/Rewriter;

    move-result-object p2

    invoke-interface {p2, v0}, Lorg/jf/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/jf/dexlib2/iface/DexFile;

    .line 263
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 264
    invoke-interface {p2}, Lorg/jf/dexlib2/iface/DexFile;->getClasses()Ljava/util/Set;

    move-result-object p4

    invoke-interface {p4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_0
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/ClassDef;

    .line 265
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/ClassDef;->getMethods()Ljava/lang/Iterable;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/Method;

    goto :goto_1

    .line 266
    :cond_0
    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 268
    :cond_1
    aget p4, v1, p0

    if-nez p4, :cond_2

    return p0

    .line 269
    :cond_2
    new-instance p4, Lorg/jf/dexlib2/writer/pool/DexPool;

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/DexFile;->getOpcodes()Lorg/jf/dexlib2/Opcodes;

    move-result-object p2

    invoke-direct {p4, p2}, Lorg/jf/dexlib2/writer/pool/DexPool;-><init>(Lorg/jf/dexlib2/Opcodes;)V

    .line 270
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/jf/dexlib2/iface/ClassDef;

    .line 271
    invoke-virtual {p4, p3}, Lorg/jf/dexlib2/writer/pool/DexPool;->internClass(Lorg/jf/dexlib2/iface/ClassDef;)V

    goto :goto_2

    .line 273
    :cond_3
    new-instance p2, Lorg/jf/dexlib2/writer/io/FileDataStore;

    invoke-direct {p2, p1}, Lorg/jf/dexlib2/writer/io/FileDataStore;-><init>(Ljava/io/File;)V

    invoke-virtual {p4, p2}, Lorg/jf/dexlib2/writer/pool/DexPool;->writeTo(Lorg/jf/dexlib2/writer/io/DexDataStore;)V

    .line 274
    aget p0, v1, p0

    return p0
.end method

.method private static rebuild(Lorg/jf/dexlib2/iface/Method;Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;)Lorg/jf/dexlib2/iface/Method;
    .locals 11

    .line 384
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v0

    sget-object v1, Lorg/jf/dexlib2/AccessFlags;->NATIVE:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v1}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v1

    not-int v1, v1

    and-int v7, v0, v1

    .line 385
    new-instance v2, Lorg/jf/dexlib2/immutable/ImmutableMethod;

    .line 386
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v5

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v6

    .line 387
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAnnotations()Ljava/util/Set;

    move-result-object v8

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object v9

    move-object v10, p1

    invoke-direct/range {v2 .. v10}, Lorg/jf/dexlib2/immutable/ImmutableMethod;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Lorg/jf/dexlib2/iface/MethodImplementation;)V

    return-object v2
.end method

.method private static scoreMain(Ljava/lang/String;Ljava/util/Set;)I
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 162
    invoke-static {p0}, Lcn/mhook/npatch/VmpLifecycleStubber;->simpleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 163
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 165
    const-string v2, "MainActivity"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const/16 v0, 0x64

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    const/16 v3, 0x2e

    const/16 v4, 0x2f

    .line 166
    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    const-string v4, "/homepage/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    add-int/lit8 v0, v0, 0x3c

    :cond_1
    if-eqz p1, :cond_3

    .line 168
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 169
    invoke-static {v3}, Lcn/mhook/npatch/VmpLifecycleStubber;->toType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    add-int/lit8 v0, v0, 0x28

    .line 175
    :cond_3
    const-string p0, "home"

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_4

    const-string p0, "index"

    invoke-virtual {v1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5

    :cond_4
    add-int/lit8 v0, v0, 0x14

    :cond_5
    const/16 p0, 0xb

    .line 176
    new-array p1, p0, [Ljava/lang/String;

    const-string/jumbo v3, "setting"

    aput-object v3, p1, v2

    const-string v3, "about"

    const/4 v4, 0x1

    aput-object v3, p1, v4

    const/4 v3, 0x2

    const-string v4, "permission"

    aput-object v4, p1, v3

    const/4 v3, 0x3

    const-string/jumbo v4, "web"

    aput-object v4, p1, v3

    const/4 v3, 0x4

    const-string v4, "describe"

    aput-object v4, p1, v3

    const/4 v3, 0x5

    const-string v4, "manager"

    aput-object v4, p1, v3

    const/4 v3, 0x6

    const-string v4, "list"

    aput-object v4, p1, v3

    const/4 v3, 0x7

    const-string v4, "detail"

    aput-object v4, p1, v3

    const/16 v3, 0x8

    const-string/jumbo v4, "splash"

    aput-object v4, p1, v3

    const/16 v3, 0x9

    const-string v4, "loading"

    aput-object v4, p1, v3

    const/16 v3, 0xa

    const-string v4, "check"

    aput-object v4, p1, v3

    :goto_1
    if-ge v2, p0, :cond_7

    .line 178
    aget-object v3, p1, v2

    .line 179
    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    add-int/lit8 v0, v0, -0x50

    return v0

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_7
    return v0
.end method

.method private static simpleName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2f

    .line 124
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, 0x1

    if-ltz v0, :cond_0

    add-int/2addr v0, v1

    .line 125
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 126
    :cond_0
    const-string v0, "L"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 127
    :cond_1
    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_2
    return-object p0
.end method

.method private static splashImpl(Lorg/jf/dexlib2/iface/Method;Ljava/lang/String;)Lorg/jf/dexlib2/iface/Method;
    .locals 20

    .line 307
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v0

    .line 308
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/MethodParameter;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/MethodParameter;->getType()Ljava/lang/String;

    .line 309
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 310
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/MethodParameter;

    invoke-interface {v4}, Lorg/jf/dexlib2/iface/MethodParameter;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 311
    :cond_1
    new-instance v3, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    .line 312
    invoke-interface/range {p0 .. p0}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v4

    const-string v5, "onCreate"

    const-string v6, "V"

    invoke-direct {v3, v4, v5, v1, v6}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    .line 314
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v1, v0, 0x1

    add-int/lit8 v0, v0, 0x3

    sub-int v10, v0, v1

    .line 318
    new-instance v4, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-direct {v4, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;-><init>(I)V

    .line 321
    invoke-static {v4, v10, v1, v3}, Lcn/mhook/npatch/VmpLifecycleStubber;->emitInvokeSuper(Lorg/jf/dexlib2/builder/MethodImplementationBuilder;IILorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;)V

    .line 324
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    sget-object v1, Lorg/jf/dexlib2/Opcode;->NEW_INSTANCE:Lorg/jf/dexlib2/Opcode;

    new-instance v3, Lorg/jf/dexlib2/immutable/reference/ImmutableTypeReference;

    const-string v5, "Landroid/content/Intent;"

    invoke-direct {v3, v5}, Lorg/jf/dexlib2/immutable/reference/ImmutableTypeReference;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1, v2, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 326
    new-instance v11, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v12, Lorg/jf/dexlib2/Opcode;->INVOKE_DIRECT:Lorg/jf/dexlib2/Opcode;

    new-instance v0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v3, "<init>"

    invoke-direct {v0, v5, v3, v1, v6}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v13, 0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v19, v0

    invoke-direct/range {v11 .. v19}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v4, v11}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 330
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;

    sget-object v1, Lorg/jf/dexlib2/Opcode;->CONST_CLASS:Lorg/jf/dexlib2/Opcode;

    new-instance v3, Lorg/jf/dexlib2/immutable/reference/ImmutableTypeReference;

    move-object/from16 v7, p1

    invoke-direct {v3, v7}, Lorg/jf/dexlib2/immutable/reference/ImmutableTypeReference;-><init>(Ljava/lang/String;)V

    const/4 v7, 0x1

    invoke-direct {v0, v1, v7, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lorg/jf/dexlib2/Opcode;ILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    move v0, v7

    .line 333
    new-instance v7, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v8, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v15, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const-string v3, "Landroid/content/Context;"

    aput-object v3, v1, v2

    const-string v2, "Ljava/lang/Class;"

    aput-object v2, v1, v0

    .line 335
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string/jumbo v2, "setClass"

    invoke-direct {v15, v5, v2, v1, v5}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v9, 0x3

    move v11, v10

    const/4 v10, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x0

    invoke-direct/range {v7 .. v15}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    move v10, v11

    .line 333
    invoke-virtual {v4, v7}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 338
    new-instance v1, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31i;

    sget-object v2, Lorg/jf/dexlib2/Opcode;->CONST:Lorg/jf/dexlib2/Opcode;

    const/high16 v3, 0x10000000

    invoke-direct {v1, v2, v0, v3}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction31i;-><init>(Lorg/jf/dexlib2/Opcode;II)V

    invoke-virtual {v4, v1}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 340
    new-instance v11, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v12, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    const-string v1, "I"

    .line 342
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v2, "addFlags"

    invoke-direct {v0, v5, v2, v1, v5}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v13, 0x2

    const/4 v15, 0x1

    move-object/from16 v19, v0

    invoke-direct/range {v11 .. v19}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 340
    invoke-virtual {v4, v11}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 344
    new-instance v7, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v8, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v15, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    const-string/jumbo v0, "startActivity"

    .line 346
    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v2, "Landroid/app/Activity;"

    invoke-direct {v15, v2, v0, v1, v6}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v9, 0x2

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v7 .. v15}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    .line 344
    invoke-virtual {v4, v7}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 348
    new-instance v7, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v8, Lorg/jf/dexlib2/Opcode;->INVOKE_VIRTUAL:Lorg/jf/dexlib2/Opcode;

    new-instance v15, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "finish"

    invoke-direct {v15, v2, v1, v0, v6}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    const/4 v9, 0x1

    invoke-direct/range {v7 .. v15}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lorg/jf/dexlib2/Opcode;IIIIIILorg/jf/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v4, v7}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 351
    new-instance v0, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v1, Lorg/jf/dexlib2/Opcode;->RETURN_VOID:Lorg/jf/dexlib2/Opcode;

    invoke-direct {v0, v1}, Lorg/jf/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lorg/jf/dexlib2/Opcode;)V

    invoke-virtual {v4, v0}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->addInstruction(Lorg/jf/dexlib2/builder/BuilderInstruction;)V

    .line 352
    invoke-virtual {v4}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getMethodImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->of(Lorg/jf/dexlib2/iface/MethodImplementation;)Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    move-result-object v0

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lcn/mhook/npatch/VmpLifecycleStubber;->rebuild(Lorg/jf/dexlib2/iface/Method;Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;)Lorg/jf/dexlib2/iface/Method;

    move-result-object v0

    return-object v0
.end method

.method private static stubSuper(Lorg/jf/dexlib2/iface/Method;)Lorg/jf/dexlib2/iface/Method;
    .locals 11

    .line 285
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v0

    .line 286
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 287
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result v2

    sget-object v3, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v3}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v3

    and-int/2addr v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    xor-int/lit8 v5, v2, 0x1

    add-int/2addr v5, v1

    add-int/lit8 v6, v5, 0x1

    sub-int v5, v6, v5

    .line 292
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 293
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/jf/dexlib2/iface/MethodParameter;

    invoke-interface {v8}, Lorg/jf/dexlib2/iface/MethodParameter;->getType()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 294
    :cond_1
    new-instance v0, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;

    .line 295
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v8

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v8, v9, v7, v10}, Lorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    .line 297
    new-instance v7, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;

    invoke-direct {v7, v6}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;-><init>(I)V

    xor-int/2addr v2, v4

    add-int/2addr v1, v2

    .line 299
    invoke-static {v7, v5, v1, v0}, Lcn/mhook/npatch/VmpLifecycleStubber;->emitInvokeSuper(Lorg/jf/dexlib2/builder/MethodImplementationBuilder;IILorg/jf/dexlib2/immutable/reference/ImmutableMethodReference;)V

    .line 300
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0, v3}, Lcn/mhook/npatch/VmpLifecycleStubber;->emitReturn(Lorg/jf/dexlib2/builder/MethodImplementationBuilder;Ljava/lang/String;I)V

    .line 301
    invoke-virtual {v7}, Lorg/jf/dexlib2/builder/MethodImplementationBuilder;->getMethodImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v0

    invoke-static {v0}, Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;->of(Lorg/jf/dexlib2/iface/MethodImplementation;)Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;

    move-result-object v0

    invoke-static {p0, v0}, Lcn/mhook/npatch/VmpLifecycleStubber;->rebuild(Lorg/jf/dexlib2/iface/Method;Lorg/jf/dexlib2/immutable/ImmutableMethodImplementation;)Lorg/jf/dexlib2/iface/Method;

    move-result-object p0

    return-object p0
.end method

.method private static toType(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-eqz p0, :cond_1

    .line 119
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 120
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "L"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x2e

    const/16 v2, 0x2f

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method
