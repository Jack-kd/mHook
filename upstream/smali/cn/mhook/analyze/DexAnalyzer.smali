.class public Lcn/mhook/analyze/DexAnalyzer;
.super Ljava/lang/Object;
.source "DexAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/analyze/DexAnalyzer$Result;,
        Lcn/mhook/analyze/DexAnalyzer$State;,
        Lcn/mhook/analyze/DexAnalyzer$Val;,
        Lcn/mhook/analyze/DexAnalyzer$Sim;,
        Lcn/mhook/analyze/DexAnalyzer$HookReg;,
        Lcn/mhook/analyze/DexAnalyzer$AppConfig;,
        Lcn/mhook/analyze/DexAnalyzer$HookPoint;
    }
.end annotation


# static fields
.field static final MAX_DEPTH:I = 0x6

.field static final MAX_STEPS:I = 0x30d40


# direct methods
.method public static synthetic $r8$lambda$HiHV2v1ZIzQ9SwsI9mpcjdHg7nY(II)I
    .locals 0

    invoke-static {p0, p1}, Ljava/lang/Integer;->sum(II)I

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static analyzeApk(Ljava/io/File;)Lcn/mhook/analyze/DexAnalyzer$Result;
    .locals 4

    .line 124
    new-instance v0, Lcn/mhook/analyze/DexAnalyzer$Result;

    invoke-direct {v0}, Lcn/mhook/analyze/DexAnalyzer$Result;-><init>()V

    .line 125
    new-instance v1, Lcn/mhook/analyze/DexAnalyzer$State;

    invoke-direct {v1}, Lcn/mhook/analyze/DexAnalyzer$State;-><init>()V

    .line 127
    :try_start_0
    invoke-static {v1, p0}, Lcn/mhook/analyze/DexAnalyzer;->loadDex(Lcn/mhook/analyze/DexAnalyzer$State;Ljava/io/File;)V

    .line 128
    iget-object p0, v1, Lcn/mhook/analyze/DexAnalyzer$State;->dex:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    iget-object p0, v0, Lcn/mhook/analyze/DexAnalyzer$Result;->warnings:Ljava/util/List;

    const-string/jumbo v1, "\u672a\u627e\u5230 dex \u6587\u4ef6"

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 129
    :cond_0
    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->indexClasses(Lcn/mhook/analyze/DexAnalyzer$State;)V

    .line 130
    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->buildFieldTable(Lcn/mhook/analyze/DexAnalyzer$State;)V

    .line 131
    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->scanAll(Lcn/mhook/analyze/DexAnalyzer$State;)V

    .line 132
    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->attachResults(Lcn/mhook/analyze/DexAnalyzer$State;)V

    .line 133
    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->assignPkgs(Lcn/mhook/analyze/DexAnalyzer$State;)V

    .line 134
    invoke-static {v1, v0}, Lcn/mhook/analyze/DexAnalyzer;->assemble(Lcn/mhook/analyze/DexAnalyzer$State;Lcn/mhook/analyze/DexAnalyzer$Result;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    .line 136
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 137
    iget-object v1, v0, Lcn/mhook/analyze/DexAnalyzer$Result;->warnings:Ljava/util/List;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u5206\u6790\u5f02\u5e38: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method static argRegs(Lorg/jf/dexlib2/iface/instruction/Instruction;)[I
    .locals 6

    .line 439
    instance-of v0, p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 440
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;

    .line 441
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterCount()I

    move-result v0

    .line 442
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterC()I

    move-result v2

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterD()I

    move-result v3

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterE()I

    move-result v4

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterF()I

    move-result v5

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getRegisterG()I

    move-result p0

    filled-new-array {v2, v3, v4, v5, p0}, [I

    move-result-object p0

    .line 443
    new-array v2, v0, [I

    .line 444
    invoke-static {p0, v1, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2

    .line 447
    :cond_0
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;

    .line 448
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;->getRegisterCount()I

    move-result v0

    new-array v2, v0, [I

    :goto_0
    if-ge v1, v0, :cond_1

    .line 449
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;->getStartRegister()I

    move-result v3

    add-int/2addr v3, v1

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v2
.end method

.method static arrayPayloadData(Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;)[B
    .locals 6

    .line 967
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;->getElementWidth()I

    move-result v0

    .line 968
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;->getArrayElements()Ljava/util/List;

    move-result-object p0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    .line 970
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [B

    .line 971
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_0

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->byteValue()B

    move-result v1

    aput-byte v1, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0

    .line 974
    :cond_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    new-array v0, v0, [B

    .line 975
    :goto_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_2

    .line 976
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    mul-int/lit8 v3, v2, 0x4

    int-to-byte v4, v1

    .line 977
    aput-byte v4, v0, v3

    add-int/lit8 v4, v3, 0x1

    shr-int/lit8 v5, v1, 0x8

    int-to-byte v5, v5

    .line 978
    aput-byte v5, v0, v4

    add-int/lit8 v4, v3, 0x2

    shr-int/lit8 v5, v1, 0x10

    int-to-byte v5, v5

    .line 979
    aput-byte v5, v0, v4

    add-int/lit8 v3, v3, 0x3

    shr-int/lit8 v1, v1, 0x18

    int-to-byte v1, v1

    .line 980
    aput-byte v1, v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return-object v0
.end method

.method static assemble(Lcn/mhook/analyze/DexAnalyzer$State;Lcn/mhook/analyze/DexAnalyzer$Result;)V
    .locals 10

    .line 1335
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1336
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 1338
    iget-object v2, p0, Lcn/mhook/analyze/DexAnalyzer$State;->regs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;

    .line 1339
    iget-boolean v4, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->hasResult:Z

    const-string v5, "#"

    if-eqz v4, :cond_6

    iget-object v4, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->className:Ljava/lang/String;

    if-eqz v4, :cond_6

    iget-object v4, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->methodName:Ljava/lang/String;

    if-nez v4, :cond_1

    goto/16 :goto_2

    .line 1345
    :cond_1
    iget-object v4, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->resultVal:Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->resultToType(Lcn/mhook/analyze/DexAnalyzer$Val;)[Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_2

    .line 1347
    iget-object v4, p0, Lcn/mhook/analyze/DexAnalyzer$State;->warnings:Ljava/util/List;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v7, "\u8df3\u8fc7\u65e0\u6cd5\u89e3\u6790\u8fd4\u56de\u503c: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->className:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v3, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->methodName:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1350
    :cond_2
    iget-object v6, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->pkg:Ljava/lang/String;

    if-eqz v6, :cond_3

    iget-object v6, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->pkg:Ljava/lang/String;

    goto :goto_1

    :cond_3
    const-string v6, ""

    .line 1351
    :goto_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string/jumbo v8, "|"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->sourceClass:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1352
    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcn/mhook/analyze/DexAnalyzer$AppConfig;

    if-nez v8, :cond_4

    .line 1354
    new-instance v8, Lcn/mhook/analyze/DexAnalyzer$AppConfig;

    invoke-direct {v8}, Lcn/mhook/analyze/DexAnalyzer$AppConfig;-><init>()V

    .line 1355
    iput-object v6, v8, Lcn/mhook/analyze/DexAnalyzer$AppConfig;->packageName:Ljava/lang/String;

    .line 1356
    iget-object v6, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->sourceClass:Ljava/lang/String;

    invoke-static {v6}, Lcn/mhook/analyze/DexAnalyzer;->simpleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v8, Lcn/mhook/analyze/DexAnalyzer$AppConfig;->appName:Ljava/lang/String;

    .line 1357
    const-string v6, "XP\u6a21\u5757\u5206\u6790"

    iput-object v6, v8, Lcn/mhook/analyze/DexAnalyzer$AppConfig;->description:Ljava/lang/String;

    .line 1358
    invoke-interface {v0, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1359
    iget-object v6, p1, Lcn/mhook/analyze/DexAnalyzer$Result;->apps:Ljava/util/List;

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1360
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v1, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1362
    :cond_4
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->className:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->methodName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v6, 0x0

    aget-object v9, v4, v6

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1363
    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Set;

    invoke-interface {v7, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    goto/16 :goto_0

    .line 1364
    :cond_5
    new-instance v5, Lcn/mhook/analyze/DexAnalyzer$HookPoint;

    invoke-direct {v5}, Lcn/mhook/analyze/DexAnalyzer$HookPoint;-><init>()V

    .line 1365
    iget-object v7, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->className:Ljava/lang/String;

    iput-object v7, v5, Lcn/mhook/analyze/DexAnalyzer$HookPoint;->className:Ljava/lang/String;

    .line 1366
    iget-object v7, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->methodName:Ljava/lang/String;

    iput-object v7, v5, Lcn/mhook/analyze/DexAnalyzer$HookPoint;->methodName:Ljava/lang/String;

    .line 1367
    aget-object v6, v4, v6

    iput-object v6, v5, Lcn/mhook/analyze/DexAnalyzer$HookPoint;->resultData:Ljava/lang/String;

    const/4 v6, 0x1

    .line 1368
    aget-object v4, v4, v6

    iput-object v4, v5, Lcn/mhook/analyze/DexAnalyzer$HookPoint;->returnType:Ljava/lang/String;

    .line 1369
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->sourceClass:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "->"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v3, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->sourceMethod:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Lcn/mhook/analyze/DexAnalyzer$HookPoint;->source:Ljava/lang/String;

    .line 1370
    iget-object v3, v8, Lcn/mhook/analyze/DexAnalyzer$AppConfig;->hooks:Ljava/util/List;

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 1340
    :cond_6
    :goto_2
    iget-object v4, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->className:Ljava/lang/String;

    if-eqz v4, :cond_0

    .line 1341
    iget-object v4, p0, Lcn/mhook/analyze/DexAnalyzer$State;->warnings:Ljava/util/List;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v7, "\u8df3\u8fc7\u65e0\u8fd4\u56de\u503c\u914d\u7f6e: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->className:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v3, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->methodName:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 1373
    :cond_7
    iget-object p0, p1, Lcn/mhook/analyze/DexAnalyzer$Result;->apps:Ljava/util/List;

    new-instance p1, Lcn/mhook/analyze/DexAnalyzer$$ExternalSyntheticLambda5;

    invoke-direct {p1}, Lcn/mhook/analyze/DexAnalyzer$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {p1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-void
.end method

.method static assignPkgs(Lcn/mhook/analyze/DexAnalyzer$State;)V
    .locals 5

    .line 1324
    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$State;->regs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/mhook/analyze/DexAnalyzer$HookReg;

    .line 1325
    iget-object v2, v1, Lcn/mhook/analyze/DexAnalyzer$HookReg;->pkg:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, v1, Lcn/mhook/analyze/DexAnalyzer$HookReg;->pkg:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 1326
    :cond_1
    iget-object v2, p0, Lcn/mhook/analyze/DexAnalyzer$State;->classPkgChecks:Ljava/util/Map;

    iget-object v3, v1, Lcn/mhook/analyze/DexAnalyzer$HookReg;->sourceClass:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    .line 1327
    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v4

    if-ne v4, v3, :cond_2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, v1, Lcn/mhook/analyze/DexAnalyzer$HookReg;->pkg:Ljava/lang/String;

    goto :goto_0

    .line 1328
    :cond_2
    iget-object v2, p0, Lcn/mhook/analyze/DexAnalyzer$State;->classEdges:Ljava/util/Map;

    iget-object v4, v1, Lcn/mhook/analyze/DexAnalyzer$HookReg;->sourceClass:Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    if-eqz v2, :cond_0

    .line 1329
    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v4

    if-ne v4, v3, :cond_0

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, v1, Lcn/mhook/analyze/DexAnalyzer$HookReg;->pkg:Ljava/lang/String;

    goto :goto_0

    :cond_3
    return-void
.end method

.method static attachResults(Lcn/mhook/analyze/DexAnalyzer$State;)V
    .locals 10

    .line 1286
    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$State;->regs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/mhook/analyze/DexAnalyzer$HookReg;

    .line 1287
    iget-object v3, v1, Lcn/mhook/analyze/DexAnalyzer$HookReg;->constret:Lcn/mhook/analyze/DexAnalyzer$Val;

    if-eqz v3, :cond_1

    iget-object v3, v1, Lcn/mhook/analyze/DexAnalyzer$HookReg;->constret:Lcn/mhook/analyze/DexAnalyzer$Val;

    iput-object v3, v1, Lcn/mhook/analyze/DexAnalyzer$HookReg;->resultVal:Lcn/mhook/analyze/DexAnalyzer$Val;

    iput-boolean v2, v1, Lcn/mhook/analyze/DexAnalyzer$HookReg;->hasResult:Z

    goto :goto_0

    .line 1288
    :cond_1
    iget-object v3, v1, Lcn/mhook/analyze/DexAnalyzer$HookReg;->anonClass:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 1289
    iget-object v3, p0, Lcn/mhook/analyze/DexAnalyzer$State;->classSetResults:Ljava/util/Map;

    iget-object v4, v1, Lcn/mhook/analyze/DexAnalyzer$HookReg;->anonClass:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_0

    .line 1290
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    .line 1291
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v2

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcn/mhook/analyze/DexAnalyzer$Val;

    iput-object v3, v1, Lcn/mhook/analyze/DexAnalyzer$HookReg;->resultVal:Lcn/mhook/analyze/DexAnalyzer$Val;

    .line 1292
    iput-boolean v2, v1, Lcn/mhook/analyze/DexAnalyzer$HookReg;->hasResult:Z

    goto :goto_0

    .line 1296
    :cond_2
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1297
    iget-object v1, p0, Lcn/mhook/analyze/DexAnalyzer$State;->regs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;

    .line 1298
    iget-boolean v4, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->hasResult:Z

    if-nez v4, :cond_3

    iget-object v4, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->anonClass:Ljava/lang/String;

    if-nez v4, :cond_3

    iget-object v4, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->constret:Lcn/mhook/analyze/DexAnalyzer$Val;

    if-nez v4, :cond_3

    .line 1299
    iget-object v3, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->sourceClass:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Lcn/mhook/analyze/DexAnalyzer$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lcn/mhook/analyze/DexAnalyzer$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v3, v4, v5}, Ljava/util/Map;->merge(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    goto :goto_1

    .line 1302
    :cond_4
    iget-object v1, p0, Lcn/mhook/analyze/DexAnalyzer$State;->regs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;

    .line 1303
    iget-boolean v4, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->hasResult:Z

    if-nez v4, :cond_5

    iget-object v4, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->anonClass:Ljava/lang/String;

    if-nez v4, :cond_5

    iget-object v4, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->constret:Lcn/mhook/analyze/DexAnalyzer$Val;

    if-eqz v4, :cond_6

    goto :goto_2

    .line 1304
    :cond_6
    iget-object v4, p0, Lcn/mhook/analyze/DexAnalyzer$State;->classSetResults:Ljava/util/Map;

    iget-object v5, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->sourceClass:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    if-eqz v4, :cond_5

    .line 1305
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_7

    goto :goto_2

    .line 1306
    :cond_7
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x0

    if-ne v5, v2, :cond_8

    .line 1307
    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcn/mhook/analyze/DexAnalyzer$Val;

    iput-object v4, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->resultVal:Lcn/mhook/analyze/DexAnalyzer$Val;

    .line 1308
    iput-boolean v2, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->hasResult:Z

    goto :goto_2

    .line 1310
    :cond_8
    iget-object v5, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->sourceClass:Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-eqz v5, :cond_5

    .line 1311
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    if-ne v5, v7, :cond_5

    .line 1313
    iget-object v5, p0, Lcn/mhook/analyze/DexAnalyzer$State;->regs:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_9
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcn/mhook/analyze/DexAnalyzer$HookReg;

    if-ne v7, v3, :cond_a

    goto :goto_4

    .line 1315
    :cond_a
    iget-object v8, v7, Lcn/mhook/analyze/DexAnalyzer$HookReg;->sourceClass:Ljava/lang/String;

    iget-object v9, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->sourceClass:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9

    iget-boolean v8, v7, Lcn/mhook/analyze/DexAnalyzer$HookReg;->hasResult:Z

    if-nez v8, :cond_9

    iget-object v8, v7, Lcn/mhook/analyze/DexAnalyzer$HookReg;->anonClass:Ljava/lang/String;

    if-nez v8, :cond_9

    iget-object v7, v7, Lcn/mhook/analyze/DexAnalyzer$HookReg;->constret:Lcn/mhook/analyze/DexAnalyzer$Val;

    if-nez v7, :cond_9

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 1317
    :cond_b
    :goto_4
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-ge v6, v5, :cond_5

    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcn/mhook/analyze/DexAnalyzer$Val;

    iput-object v4, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->resultVal:Lcn/mhook/analyze/DexAnalyzer$Val;

    iput-boolean v2, v3, Lcn/mhook/analyze/DexAnalyzer$HookReg;->hasResult:Z

    goto/16 :goto_2

    :cond_c
    return-void
.end method

.method static buildFieldTable(Lcn/mhook/analyze/DexAnalyzer$State;)V
    .locals 9

    const-wide/16 v0, -0x1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x8

    if-ge v3, v4, :cond_4

    .line 192
    iget-object v4, p0, Lcn/mhook/analyze/DexAnalyzer$State;->classes:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/dexlib2/iface/ClassDef;

    .line 193
    invoke-interface {v5}, Lorg/jf/dexlib2/iface/ClassDef;->getMethods()Ljava/lang/Iterable;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jf/dexlib2/iface/Method;

    .line 194
    invoke-interface {v6}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "<clinit>"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 195
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0, v6, v7, v2}, Lcn/mhook/analyze/DexAnalyzer;->interpret(Lcn/mhook/analyze/DexAnalyzer$State;Lorg/jf/dexlib2/iface/Method;Ljava/util/List;I)Lcn/mhook/analyze/DexAnalyzer$Val;

    goto :goto_1

    .line 199
    :cond_2
    iget-object v4, p0, Lcn/mhook/analyze/DexAnalyzer$State;->fields:Ljava/util/Map;

    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->fieldFingerprint(Ljava/util/Map;)J

    move-result-wide v4

    cmp-long v0, v4, v0

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 v3, v3, 0x1

    move-wide v0, v4

    goto :goto_0

    :cond_4
    :goto_2
    return-void
.end method

.method static classEq(Lcn/mhook/analyze/DexAnalyzer$Val;Lcn/mhook/analyze/DexAnalyzer$Val;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 372
    :cond_0
    iget-object v1, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string/jumbo v2, "symc"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    invoke-static {p1}, Lcn/mhook/analyze/DexAnalyzer;->isVoidOrUnit(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result p0

    :goto_0
    xor-int/2addr p0, v3

    return p0

    .line 373
    :cond_1
    iget-object v1, p1, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {p0}, Lcn/mhook/analyze/DexAnalyzer;->isVoidOrUnit(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result p0

    goto :goto_0

    .line 374
    :cond_2
    iget-object v1, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v2, "class"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p1, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    if-eqz v1, :cond_3

    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    iget-object p1, p1, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    return v3

    :cond_3
    :goto_1
    return v0
.end method

.method static cmp(Lorg/jf/dexlib2/Opcode;II)Z
    .locals 2

    .line 409
    sget-object v0, Lcn/mhook/analyze/DexAnalyzer$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-virtual {p0}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p0, :pswitch_data_0

    return v1

    :pswitch_0
    if-gt p1, p2, :cond_0

    return v0

    :cond_0
    return v1

    :pswitch_1
    if-le p1, p2, :cond_1

    return v0

    :cond_1
    return v1

    :pswitch_2
    if-lt p1, p2, :cond_2

    return v0

    :cond_2
    return v1

    :pswitch_3
    if-ge p1, p2, :cond_3

    return v0

    :cond_3
    return v1

    :pswitch_4
    if-eq p1, p2, :cond_4

    return v0

    :cond_4
    return v1

    :pswitch_5
    if-ne p1, p2, :cond_5

    return v0

    :cond_5
    return v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static cmp0(Lorg/jf/dexlib2/Opcode;I)Z
    .locals 2

    .line 421
    sget-object v0, Lcn/mhook/analyze/DexAnalyzer$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-virtual {p0}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p0, :pswitch_data_0

    return v1

    :pswitch_0
    if-gtz p1, :cond_0

    return v0

    :cond_0
    return v1

    :pswitch_1
    if-lez p1, :cond_1

    return v0

    :cond_1
    return v1

    :pswitch_2
    if-ltz p1, :cond_2

    return v0

    :cond_2
    return v1

    :pswitch_3
    if-gez p1, :cond_3

    return v0

    :cond_3
    return v1

    :pswitch_4
    if-eqz p1, :cond_4

    return v0

    :cond_4
    return v1

    :pswitch_5
    if-nez p1, :cond_5

    return v0

    :cond_5
    return v1

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static codeOffset(Lorg/jf/dexlib2/iface/instruction/Instruction;)I
    .locals 1

    .line 433
    instance-of v0, p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction10t;

    if-eqz v0, :cond_0

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction10t;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction10t;->getCodeOffset()I

    move-result p0

    return p0

    .line 434
    :cond_0
    instance-of v0, p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction20t;

    if-eqz v0, :cond_1

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction20t;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction20t;->getCodeOffset()I

    move-result p0

    return p0

    .line 435
    :cond_1
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction30t;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction30t;->getCodeOffset()I

    move-result p0

    return p0
.end method

.method static collectPayloads(Lorg/jf/dexlib2/iface/MethodImplementation;Lcn/mhook/analyze/DexAnalyzer$Sim;)V
    .locals 2

    .line 356
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 357
    instance-of v1, v0, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;

    if-eqz v1, :cond_1

    iget-object v1, p1, Lcn/mhook/analyze/DexAnalyzer$Sim;->arr:Ljava/util/List;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 358
    :cond_1
    instance-of v1, v0, Lorg/jf/dexlib2/iface/instruction/SwitchPayload;

    if-eqz v1, :cond_0

    iget-object v1, p1, Lcn/mhook/analyze/DexAnalyzer$Sim;->sw:Ljava/util/List;

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/SwitchPayload;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-void
.end method

.method static countParamRegs(Ljava/util/List;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/iface/MethodParameter;",
            ">;)I"
        }
    .end annotation

    .line 460
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/MethodParameter;

    .line 461
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/MethodParameter;->getType()Ljava/lang/String;

    move-result-object v1

    .line 462
    const-string v2, "J"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "D"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x1

    goto :goto_2

    :cond_1
    :goto_1
    const/4 v1, 0x2

    :goto_2
    add-int/2addr v0, v1

    goto :goto_0

    :cond_2
    return v0
.end method

.method static describeVal(Lcn/mhook/analyze/DexAnalyzer$Val;)Ljava/lang/String;
    .locals 4

    if-nez p0, :cond_0

    .line 986
    const-string p0, "null"

    return-object p0

    .line 987
    :cond_0
    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string/jumbo v1, "str"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "s:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 988
    :cond_1
    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v1, "int"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v1, "long"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_2

    .line 989
    :cond_2
    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v1, "bytes"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 990
    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p0, [B

    .line 991
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "bytes:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 992
    :goto_0
    array-length v2, p0

    const/16 v3, 0x10

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v1, v2, :cond_3

    aget-byte v2, p0, v1

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%02x"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 993
    :cond_3
    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length p0, p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ")"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 994
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 996
    :cond_4
    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v2, "array"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 997
    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    .line 998
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "array("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "):"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 999
    :goto_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x8

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v1, v2, :cond_5

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-static {v2}, Lcn/mhook/analyze/DexAnalyzer;->describeVal(Lcn/mhook/analyze/DexAnalyzer$Val;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3b

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 1000
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1002
    :cond_6
    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    return-object p0

    .line 988
    :cond_7
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static fieldFingerprint(Ljava/util/Map;)J
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcn/mhook/analyze/DexAnalyzer$Val;",
            ">;)J"
        }
    .end annotation

    .line 207
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v0, 0x0

    move-wide v2, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    const-wide/16 v5, 0x1f

    mul-long/2addr v2, v5

    .line 208
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v7

    int-to-long v7, v7

    add-long/2addr v2, v7

    .line 209
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcn/mhook/analyze/DexAnalyzer$Val;

    if-eqz v4, :cond_2

    .line 212
    iget-object v7, v4, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v7

    mul-int/lit16 v7, v7, 0x83

    int-to-long v7, v7

    .line 213
    iget-object v9, v4, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    if-eqz v9, :cond_3

    .line 214
    iget-object v9, v4, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v10, "bytes"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    iget-object v4, v4, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v4, [B

    invoke-static {v4}, Ljava/util/Arrays;->hashCode([B)I

    move-result v4

    :goto_1
    int-to-long v9, v4

    add-long/2addr v7, v9

    goto :goto_2

    .line 215
    :cond_0
    iget-object v9, v4, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v10, "array"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    iget-object v4, v4, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    goto :goto_1

    .line 216
    :cond_1
    iget-object v4, v4, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v4

    goto :goto_1

    :cond_2
    move-wide v7, v0

    :cond_3
    :goto_2
    mul-long/2addr v2, v5

    add-long/2addr v2, v7

    goto :goto_0

    :cond_4
    return-wide v2
.end method

.method static findMethod(Lcn/mhook/analyze/DexAnalyzer$State;Ljava/lang/String;Ljava/lang/String;I)Lorg/jf/dexlib2/iface/Method;
    .locals 2

    .line 1006
    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$State;->methodIndex:Ljava/util/Map;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "->"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return-object p1

    .line 1008
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/jf/dexlib2/iface/Method;

    .line 1009
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->countParamRegs(Ljava/util/List;)I

    move-result v0

    if-ne v0, p3, :cond_1

    return-object p2

    :cond_2
    return-object p1
.end method

.method static indexClasses(Lcn/mhook/analyze/DexAnalyzer$State;)V
    .locals 8

    .line 177
    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$State;->dex:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 178
    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/ClassDef;

    .line 179
    iget-object v3, p0, Lcn/mhook/analyze/DexAnalyzer$State;->classes:Ljava/util/Map;

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/ClassDef;->getMethods()Ljava/lang/Iterable;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/Method;

    .line 181
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "->"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v4}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 182
    iget-object v6, p0, Lcn/mhook/analyze/DexAnalyzer$State;->methodIndex:Ljava/util/Map;

    new-instance v7, Lcn/mhook/analyze/DexAnalyzer$$ExternalSyntheticLambda6;

    invoke-direct {v7}, Lcn/mhook/analyze/DexAnalyzer$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {v6, v5, v7}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-void
.end method

.method static intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 402
    iget-object v1, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    if-nez v1, :cond_0

    goto :goto_0

    .line 403
    :cond_0
    iget-object v1, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v2, "int"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 404
    :cond_1
    iget-object v1, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v2, "long"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->intValue()I

    move-result p0

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method static interpret(Lcn/mhook/analyze/DexAnalyzer$State;Lorg/jf/dexlib2/iface/Method;Ljava/util/List;I)Lcn/mhook/analyze/DexAnalyzer$Val;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/mhook/analyze/DexAnalyzer$State;",
            "Lorg/jf/dexlib2/iface/Method;",
            "Ljava/util/List<",
            "Lcn/mhook/analyze/DexAnalyzer$Val;",
            ">;I)",
            "Lcn/mhook/analyze/DexAnalyzer$Val;"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v4, p3

    const/4 v1, 0x6

    const/4 v6, 0x0

    if-le v4, v1, :cond_0

    return-object v6

    .line 238
    :cond_0
    invoke-interface/range {p1 .. p1}, Lorg/jf/dexlib2/iface/Method;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v1

    if-nez v1, :cond_1

    return-object v6

    .line 240
    :cond_1
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v2

    .line 241
    new-instance v3, Lcn/mhook/analyze/DexAnalyzer$Sim;

    invoke-direct {v3, v0, v2}, Lcn/mhook/analyze/DexAnalyzer$Sim;-><init>(Lcn/mhook/analyze/DexAnalyzer$State;I)V

    .line 242
    invoke-static {v1, v3}, Lcn/mhook/analyze/DexAnalyzer;->collectPayloads(Lorg/jf/dexlib2/iface/MethodImplementation;Lcn/mhook/analyze/DexAnalyzer$Sim;)V

    .line 244
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface/range {p1 .. p1}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v7

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 245
    invoke-static {v5}, Lcn/mhook/analyze/DexAnalyzer;->countParamRegs(Ljava/util/List;)I

    move-result v7

    sub-int/2addr v2, v7

    const/4 v7, 0x0

    move v8, v7

    .line 247
    :goto_0
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v9

    const/4 v10, 0x1

    if-ge v8, v9, :cond_8

    .line 248
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/jf/dexlib2/iface/MethodParameter;

    invoke-interface {v9}, Lorg/jf/dexlib2/iface/MethodParameter;->getType()Ljava/lang/String;

    move-result-object v9

    .line 249
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v11

    if-ge v8, v11, :cond_2

    move-object/from16 v11, p2

    invoke-interface {v11, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcn/mhook/analyze/DexAnalyzer$Val;

    goto :goto_1

    :cond_2
    move-object/from16 v11, p2

    move-object v12, v6

    :goto_1
    if-nez v12, :cond_3

    .line 250
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v12

    .line 251
    :cond_3
    invoke-virtual {v3, v2, v12}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    .line 252
    const-string v13, "J"

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const-string v15, "D"

    if-nez v14, :cond_4

    invoke-virtual {v9, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_5

    :cond_4
    add-int/lit8 v14, v2, 0x1

    invoke-virtual {v3, v14, v12}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    .line 253
    :cond_5
    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_6

    invoke-virtual {v9, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    :cond_6
    const/4 v10, 0x2

    :cond_7
    add-int/2addr v2, v10

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_8
    move-object/from16 v11, p2

    if-lez v4, :cond_b

    .line 257
    invoke-static/range {p1 .. p1}, Lcn/mhook/analyze/DexAnalyzer;->isStatic(Lorg/jf/dexlib2/iface/Method;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 258
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-interface/range {p1 .. p1}, Lorg/jf/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "->"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface/range {p1 .. p1}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 259
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_9

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcn/mhook/analyze/DexAnalyzer$Val;

    const/16 v9, 0x7c

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {v8}, Lcn/mhook/analyze/DexAnalyzer;->describeVal(Lcn/mhook/analyze/DexAnalyzer$Val;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 260
    :cond_9
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 261
    iget-object v5, v0, Lcn/mhook/analyze/DexAnalyzer$State;->interpretMemo:Ljava/util/Map;

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcn/mhook/analyze/DexAnalyzer$Val;

    if-eqz v5, :cond_a

    return-object v5

    :cond_a
    move-object v5, v2

    goto :goto_3

    :cond_b
    move-object v5, v6

    .line 265
    :goto_3
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 266
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 267
    :cond_c
    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    move v1, v7

    move v2, v1

    .line 269
    :goto_5
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v11

    if-ge v1, v11, :cond_d

    .line 270
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v9, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 271
    invoke-interface {v8, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v11}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v11

    add-int/2addr v2, v11

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_d
    move v11, v7

    .line 275
    :goto_6
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v1

    if-ge v11, v1, :cond_35

    .line 276
    iget v1, v3, Lcn/mhook/analyze/DexAnalyzer$Sim;->steps:I

    add-int/2addr v1, v10

    iput v1, v3, Lcn/mhook/analyze/DexAnalyzer$Sim;->steps:I

    const v2, 0x30d40

    if-le v1, v2, :cond_e

    return-object v6

    .line 277
    :cond_e
    invoke-interface {v8, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 278
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v2

    move v12, v7

    move v13, v12

    :goto_7
    if-ge v12, v11, :cond_f

    .line 280
    invoke-interface {v8, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/jf/dexlib2/iface/instruction/Instruction;

    invoke-interface {v14}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v14

    add-int/2addr v13, v14

    add-int/lit8 v12, v12, 0x1

    goto :goto_7

    .line 282
    :cond_f
    invoke-static {v3, v1}, Lcn/mhook/analyze/DexAnalyzer;->pureOp(Lcn/mhook/analyze/DexAnalyzer$Sim;Lorg/jf/dexlib2/iface/instruction/Instruction;)Z

    move-result v12

    if-eqz v12, :cond_10

    add-int/lit8 v11, v11, 0x1

    goto :goto_6

    .line 284
    :cond_10
    sget-object v12, Lorg/jf/dexlib2/Opcode;->RETURN_VOID:Lorg/jf/dexlib2/Opcode;

    if-ne v2, v12, :cond_11

    return-object v6

    .line 285
    :cond_11
    sget-object v12, Lorg/jf/dexlib2/Opcode;->RETURN:Lorg/jf/dexlib2/Opcode;

    if-eq v2, v12, :cond_32

    sget-object v12, Lorg/jf/dexlib2/Opcode;->RETURN_WIDE:Lorg/jf/dexlib2/Opcode;

    if-eq v2, v12, :cond_32

    sget-object v12, Lorg/jf/dexlib2/Opcode;->RETURN_OBJECT:Lorg/jf/dexlib2/Opcode;

    if-ne v2, v12, :cond_12

    goto/16 :goto_14

    .line 291
    :cond_12
    sget-object v12, Lorg/jf/dexlib2/Opcode;->GOTO:Lorg/jf/dexlib2/Opcode;

    if-eq v2, v12, :cond_30

    sget-object v12, Lorg/jf/dexlib2/Opcode;->GOTO_16:Lorg/jf/dexlib2/Opcode;

    if-eq v2, v12, :cond_30

    sget-object v12, Lorg/jf/dexlib2/Opcode;->GOTO_32:Lorg/jf/dexlib2/Opcode;

    if-ne v2, v12, :cond_13

    goto/16 :goto_12

    .line 297
    :cond_13
    sget-object v12, Lorg/jf/dexlib2/Opcode;->IF_EQ:Lorg/jf/dexlib2/Opcode;

    if-eq v2, v12, :cond_25

    sget-object v12, Lorg/jf/dexlib2/Opcode;->IF_NE:Lorg/jf/dexlib2/Opcode;

    if-eq v2, v12, :cond_25

    sget-object v12, Lorg/jf/dexlib2/Opcode;->IF_LT:Lorg/jf/dexlib2/Opcode;

    if-eq v2, v12, :cond_25

    sget-object v12, Lorg/jf/dexlib2/Opcode;->IF_GE:Lorg/jf/dexlib2/Opcode;

    if-eq v2, v12, :cond_25

    sget-object v12, Lorg/jf/dexlib2/Opcode;->IF_GT:Lorg/jf/dexlib2/Opcode;

    if-eq v2, v12, :cond_25

    sget-object v12, Lorg/jf/dexlib2/Opcode;->IF_LE:Lorg/jf/dexlib2/Opcode;

    if-ne v2, v12, :cond_14

    goto/16 :goto_d

    .line 314
    :cond_14
    sget-object v12, Lorg/jf/dexlib2/Opcode;->IF_EQZ:Lorg/jf/dexlib2/Opcode;

    if-eq v2, v12, :cond_22

    sget-object v12, Lorg/jf/dexlib2/Opcode;->IF_NEZ:Lorg/jf/dexlib2/Opcode;

    if-eq v2, v12, :cond_22

    sget-object v12, Lorg/jf/dexlib2/Opcode;->IF_LTZ:Lorg/jf/dexlib2/Opcode;

    if-eq v2, v12, :cond_22

    sget-object v12, Lorg/jf/dexlib2/Opcode;->IF_GEZ:Lorg/jf/dexlib2/Opcode;

    if-eq v2, v12, :cond_22

    sget-object v12, Lorg/jf/dexlib2/Opcode;->IF_GTZ:Lorg/jf/dexlib2/Opcode;

    if-eq v2, v12, :cond_22

    sget-object v12, Lorg/jf/dexlib2/Opcode;->IF_LEZ:Lorg/jf/dexlib2/Opcode;

    if-ne v2, v12, :cond_15

    goto/16 :goto_c

    .line 324
    :cond_15
    sget-object v12, Lorg/jf/dexlib2/Opcode;->PACKED_SWITCH:Lorg/jf/dexlib2/Opcode;

    if-eq v2, v12, :cond_1a

    sget-object v12, Lorg/jf/dexlib2/Opcode;->SPARSE_SWITCH:Lorg/jf/dexlib2/Opcode;

    if-ne v2, v12, :cond_16

    goto :goto_9

    .line 341
    :cond_16
    sget-object v12, Lorg/jf/dexlib2/Opcode;->THROW:Lorg/jf/dexlib2/Opcode;

    if-ne v2, v12, :cond_17

    return-object v6

    .line 343
    :cond_17
    instance-of v2, v1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;

    if-nez v2, :cond_19

    instance-of v2, v1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;

    if-eqz v2, :cond_18

    goto :goto_8

    :cond_18
    return-object v6

    .line 344
    :cond_19
    :goto_8
    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->argRegs(Lorg/jf/dexlib2/iface/instruction/Instruction;)[I

    move-result-object v2

    move-object/from16 v16, v3

    move-object v3, v1

    move-object/from16 v1, v16

    .line 345
    invoke-static {v3}, Lcn/mhook/analyze/DexAnalyzer;->refOf(Lorg/jf/dexlib2/iface/instruction/Instruction;)Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v3

    .line 346
    invoke-static/range {v0 .. v5}, Lcn/mhook/analyze/DexAnalyzer;->invoke(Lcn/mhook/analyze/DexAnalyzer$State;Lcn/mhook/analyze/DexAnalyzer$Sim;[ILorg/jf/dexlib2/iface/reference/Reference;ILjava/lang/String;)V

    goto/16 :goto_11

    :cond_1a
    :goto_9
    move-object/from16 v16, v3

    move-object v3, v1

    move-object/from16 v1, v16

    .line 325
    move-object v2, v3

    check-cast v2, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v2}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v2

    .line 326
    invoke-virtual {v1, v2}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v2

    .line 327
    invoke-static {v2}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v3

    if-nez v3, :cond_1b

    return-object v6

    .line 328
    :cond_1b
    iget v3, v1, Lcn/mhook/analyze/DexAnalyzer$Sim;->pSw:I

    iget-object v4, v1, Lcn/mhook/analyze/DexAnalyzer$Sim;->sw:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1c

    iget-object v3, v1, Lcn/mhook/analyze/DexAnalyzer$Sim;->sw:Ljava/util/List;

    iget v4, v1, Lcn/mhook/analyze/DexAnalyzer$Sim;->pSw:I

    add-int/lit8 v12, v4, 0x1

    iput v12, v1, Lcn/mhook/analyze/DexAnalyzer$Sim;->pSw:I

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/instruction/SwitchPayload;

    goto :goto_a

    :cond_1c
    move-object v3, v6

    :goto_a
    if-nez v3, :cond_1d

    return-object v6

    .line 330
    :cond_1d
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/SwitchPayload;->getSwitchElements()Ljava/util/List;

    move-result-object v3

    .line 332
    invoke-static {v2}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v2

    .line 333
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/instruction/SwitchElement;

    .line 334
    invoke-interface {v4}, Lorg/jf/dexlib2/iface/instruction/SwitchElement;->getKey()I

    move-result v12

    if-ne v12, v2, :cond_1e

    invoke-interface {v4}, Lorg/jf/dexlib2/iface/instruction/SwitchElement;->getOffset()I

    move-result v2

    goto :goto_b

    :cond_1f
    const/4 v2, -0x1

    :goto_b
    if-gez v2, :cond_20

    goto/16 :goto_11

    :cond_20
    add-int/2addr v13, v2

    .line 337
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v9, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_21

    return-object v6

    .line 339
    :cond_21
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v11

    goto/16 :goto_13

    :cond_22
    :goto_c
    move-object/from16 v16, v3

    move-object v3, v1

    move-object/from16 v1, v16

    .line 316
    check-cast v3, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21t;

    .line 317
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21t;->getRegisterA()I

    move-result v4

    invoke-virtual {v1, v4}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v4

    .line 318
    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v12

    if-nez v12, :cond_23

    return-object v6

    .line 319
    :cond_23
    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v4

    invoke-static {v2, v4}, Lcn/mhook/analyze/DexAnalyzer;->cmp0(Lorg/jf/dexlib2/Opcode;I)Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 320
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21t;->getCodeOffset()I

    move-result v2

    add-int/2addr v13, v2

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v9, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_24

    return-object v6

    :cond_24
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v11

    goto/16 :goto_13

    :cond_25
    :goto_d
    move-object/from16 v16, v3

    move-object v3, v1

    move-object/from16 v1, v16

    .line 299
    check-cast v3, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22t;

    .line 300
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22t;->getRegisterA()I

    move-result v4

    invoke-virtual {v1, v4}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v4

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22t;->getRegisterB()I

    move-result v12

    invoke-virtual {v1, v12}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v12

    .line 301
    sget-object v14, Lorg/jf/dexlib2/Opcode;->IF_EQ:Lorg/jf/dexlib2/Opcode;

    if-eq v2, v14, :cond_26

    sget-object v14, Lorg/jf/dexlib2/Opcode;->IF_NE:Lorg/jf/dexlib2/Opcode;

    if-ne v2, v14, :cond_27

    :cond_26
    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->isClassLike(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v14

    if-nez v14, :cond_2b

    invoke-static {v12}, Lcn/mhook/analyze/DexAnalyzer;->isClassLike(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v14

    if-eqz v14, :cond_27

    goto :goto_f

    .line 308
    :cond_27
    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v14

    if-eqz v14, :cond_2a

    invoke-static {v12}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v14

    if-nez v14, :cond_28

    goto :goto_e

    .line 309
    :cond_28
    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v4

    invoke-static {v12}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v12

    invoke-static {v2, v4, v12}, Lcn/mhook/analyze/DexAnalyzer;->cmp(Lorg/jf/dexlib2/Opcode;II)Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 310
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22t;->getCodeOffset()I

    move-result v2

    add-int/2addr v13, v2

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v9, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_29

    return-object v6

    :cond_29
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v11

    goto :goto_13

    :cond_2a
    :goto_e
    return-object v6

    .line 302
    :cond_2b
    :goto_f
    invoke-static {v4, v12}, Lcn/mhook/analyze/DexAnalyzer;->classEq(Lcn/mhook/analyze/DexAnalyzer$Val;Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v4

    .line 303
    sget-object v12, Lorg/jf/dexlib2/Opcode;->IF_EQ:Lorg/jf/dexlib2/Opcode;

    if-ne v2, v12, :cond_2c

    goto :goto_10

    :cond_2c
    if-nez v4, :cond_2d

    move v4, v10

    goto :goto_10

    :cond_2d
    move v4, v7

    :goto_10
    if-eqz v4, :cond_2f

    .line 304
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22t;->getCodeOffset()I

    move-result v2

    add-int/2addr v13, v2

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v9, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_2e

    return-object v6

    :cond_2e
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v11

    goto :goto_13

    :cond_2f
    :goto_11
    add-int/lit8 v11, v11, 0x1

    goto :goto_13

    :cond_30
    :goto_12
    move-object/from16 v16, v3

    move-object v3, v1

    move-object/from16 v1, v16

    .line 292
    invoke-static {v3}, Lcn/mhook/analyze/DexAnalyzer;->codeOffset(Lorg/jf/dexlib2/iface/instruction/Instruction;)I

    move-result v2

    add-int/2addr v13, v2

    .line 293
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v9, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_31

    return-object v6

    .line 295
    :cond_31
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v11

    :goto_13
    move/from16 v4, p3

    move-object v3, v1

    goto/16 :goto_6

    :cond_32
    :goto_14
    move-object/from16 v16, v3

    move-object v3, v1

    move-object/from16 v1, v16

    .line 286
    check-cast v3, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11x;

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11x;->getRegisterA()I

    move-result v3

    invoke-virtual {v1, v3}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    .line 287
    sget-object v3, Lorg/jf/dexlib2/Opcode;->RETURN:Lorg/jf/dexlib2/Opcode;

    if-ne v2, v3, :cond_33

    if-eqz v1, :cond_33

    iget-object v2, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v3, "long"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33

    iget-object v1, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    :cond_33
    if-eqz v5, :cond_34

    .line 288
    iget-object v0, v0, Lcn/mhook/analyze/DexAnalyzer$State;->interpretMemo:Ljava/util/Map;

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_34
    return-object v1

    :cond_35
    return-object v6
.end method

.method static intsToUtf8(Lcn/mhook/analyze/DexAnalyzer$Val;)Ljava/lang/String;
    .locals 3

    .line 956
    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v1, "bytes"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/String;

    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p0, [B

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0

    .line 957
    :cond_0
    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v1, "array"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 958
    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    .line 959
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 960
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-static {v2}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 961
    :cond_1
    new-instance p0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p0

    .line 963
    :cond_2
    const-string p0, ""

    return-object p0
.end method

.method static invoke(Lcn/mhook/analyze/DexAnalyzer$State;Lcn/mhook/analyze/DexAnalyzer$Sim;[ILorg/jf/dexlib2/iface/reference/Reference;ILjava/lang/String;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    .line 469
    instance-of v4, v3, Lorg/jf/dexlib2/iface/reference/MethodReference;

    const/4 v5, 0x0

    if-nez v4, :cond_0

    invoke-virtual {v1, v5}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    return-void

    .line 470
    :cond_0
    check-cast v3, Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 471
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v4

    .line 472
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v3

    .line 475
    const-string v6, "Ljava/lang/String;"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v8, ""

    const-string v9, "<init>"

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-eqz v7, :cond_4

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 476
    array-length v0, v2

    if-lt v0, v10, :cond_3

    .line 477
    aget v0, v2, v12

    invoke-virtual {v1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 478
    iget-object v3, v0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v4, "bytes"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    new-instance v3, Ljava/lang/String;

    iget-object v0, v0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v0, [B

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v0, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v3}, Lcn/mhook/analyze/DexAnalyzer$Val;->STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 479
    iget-object v3, v0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v4, "array"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->intsToUtf8(Lcn/mhook/analyze/DexAnalyzer$Val;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer$Val;->STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_0

    .line 480
    :cond_2
    invoke-static {v8}, Lcn/mhook/analyze/DexAnalyzer$Val;->STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_0

    .line 482
    :cond_3
    invoke-static {v8}, Lcn/mhook/analyze/DexAnalyzer$Val;->STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    :goto_0
    move-object v5, v0

    .line 484
    array-length v0, v2

    if-lt v0, v12, :cond_50

    aget v0, v2, v11

    invoke-virtual {v1, v0, v5}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    goto/16 :goto_2a

    .line 485
    :cond_4
    const-string v7, "Ljava/lang/Integer;"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    const-string v14, "I"

    const-string v15, "boxed"

    if-eqz v13, :cond_8

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_8

    .line 486
    array-length v0, v2

    if-le v0, v12, :cond_5

    aget v0, v2, v12

    invoke-virtual {v1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_1

    :cond_5
    move-object v0, v5

    .line 487
    :goto_1
    new-instance v3, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    :cond_6
    filled-new-array {v14, v5}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v3, v15, v0}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    .line 488
    array-length v0, v2

    if-lt v0, v12, :cond_7

    aget v0, v2, v11

    invoke-virtual {v1, v0, v3}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    :cond_7
    :goto_2
    move-object v5, v3

    goto/16 :goto_2a

    .line 489
    :cond_8
    const-string v13, "Ljava/lang/Long;"

    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    const-string v5, "J"

    if-eqz v16, :cond_b

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_b

    .line 490
    array-length v0, v2

    if-le v0, v12, :cond_9

    aget v0, v2, v12

    invoke-virtual {v1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_3

    :cond_9
    const/4 v0, 0x0

    .line 491
    :goto_3
    new-instance v3, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v0

    int-to-long v6, v0

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_4

    :cond_a
    const/4 v0, 0x0

    :goto_4
    filled-new-array {v5, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v3, v15, v0}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    .line 492
    array-length v0, v2

    if-lt v0, v12, :cond_7

    aget v0, v2, v11

    invoke-virtual {v1, v0, v3}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    goto :goto_2

    :cond_b
    move/from16 p3, v11

    .line 493
    const-string v11, "Ljava/lang/Boolean;"

    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    const-string v10, "Z"

    if-eqz v16, :cond_f

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_f

    .line 494
    array-length v0, v2

    if-le v0, v12, :cond_c

    aget v0, v2, v12

    invoke-virtual {v1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_5

    :cond_c
    const/4 v0, 0x0

    .line 495
    :goto_5
    new-instance v3, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v0

    if-eqz v0, :cond_d

    move v0, v12

    goto :goto_6

    :cond_d
    move/from16 v0, p3

    :goto_6
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    goto :goto_7

    :cond_e
    const/4 v5, 0x0

    :goto_7
    filled-new-array {v10, v5}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v3, v15, v0}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    .line 496
    array-length v0, v2

    if-lt v0, v12, :cond_7

    aget v0, v2, p3

    invoke-virtual {v1, v0, v3}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    goto/16 :goto_2

    .line 497
    :cond_f
    const-string v9, "Ljava/lang/StringBuilder;"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    const-string v12, "sb"

    if-eqz v16, :cond_11

    move-object/from16 v16, v8

    const-string v8, "append"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_12

    .line 498
    aget v0, v2, p3

    invoke-virtual {v1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    if-eqz v0, :cond_4f

    .line 499
    iget-object v3, v0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4f

    .line 500
    array-length v3, v2

    const/4 v4, 0x1

    if-le v3, v4, :cond_10

    aget v2, v2, v4

    invoke-virtual {v1, v2}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v5

    goto :goto_8

    :cond_10
    const/4 v5, 0x0

    .line 501
    :goto_8
    iget-object v2, v0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v2, Ljava/lang/StringBuilder;

    invoke-static {v5}, Lcn/mhook/analyze/DexAnalyzer;->strOfVal(Lcn/mhook/analyze/DexAnalyzer$Val;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_9
    move-object v5, v0

    goto/16 :goto_2a

    :cond_11
    move-object/from16 v16, v8

    .line 504
    :cond_12
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_13

    const-string/jumbo v8, "toString"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_13

    .line 505
    aget v0, v2, p3

    invoke-virtual {v1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    if-eqz v0, :cond_4f

    .line 506
    iget-object v2, v0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4f

    iget-object v0, v0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer$Val;->STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v5

    goto/16 :goto_2a

    .line 507
    :cond_13
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const-string/jumbo v9, "valueOf"

    if-eqz v8, :cond_15

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_15

    .line 508
    array-length v0, v2

    if-lez v0, :cond_14

    aget v0, v2, p3

    invoke-virtual {v1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v5

    goto :goto_a

    :cond_14
    const/4 v5, 0x0

    .line 509
    :goto_a
    invoke-static {v5}, Lcn/mhook/analyze/DexAnalyzer;->strOfVal(Lcn/mhook/analyze/DexAnalyzer$Val;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer$Val;->STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v5

    goto/16 :goto_2a

    .line 510
    :cond_15
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_18

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_18

    .line 511
    array-length v0, v2

    if-lez v0, :cond_16

    aget v0, v2, p3

    invoke-virtual {v1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_b

    :cond_16
    const/4 v0, 0x0

    .line 512
    :goto_b
    new-instance v2, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v3

    if-eqz v3, :cond_17

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    goto :goto_c

    :cond_17
    const/4 v5, 0x0

    :goto_c
    filled-new-array {v14, v5}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v2, v15, v0}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_d
    move-object v5, v2

    goto/16 :goto_2a

    .line 513
    :cond_18
    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1b

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1b

    .line 514
    array-length v0, v2

    if-lez v0, :cond_19

    aget v0, v2, p3

    invoke-virtual {v1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_e

    :cond_19
    const/4 v0, 0x0

    .line 515
    :goto_e
    new-instance v2, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v3

    if-eqz v3, :cond_1a

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v0

    int-to-long v3, v0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_f

    :cond_1a
    const/4 v0, 0x0

    :goto_f
    filled-new-array {v5, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v2, v15, v0}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_d

    .line 516
    :cond_1b
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1f

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1f

    .line 517
    array-length v0, v2

    if-lez v0, :cond_1c

    aget v0, v2, p3

    invoke-virtual {v1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_10

    :cond_1c
    const/4 v0, 0x0

    .line 518
    :goto_10
    new-instance v2, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v3

    if-eqz v3, :cond_1e

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v0

    if-eqz v0, :cond_1d

    const/4 v11, 0x1

    goto :goto_11

    :cond_1d
    move/from16 v11, p3

    :goto_11
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    goto :goto_12

    :cond_1e
    const/4 v5, 0x0

    :goto_12
    filled-new-array {v10, v5}, [Ljava/lang/Object;

    move-result-object v0

    invoke-direct {v2, v15, v0}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_d

    .line 519
    :cond_1f
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string/jumbo v7, "str"

    if-eqz v5, :cond_21

    const-string v5, "parseInt"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_21

    .line 520
    array-length v0, v2

    if-lez v0, :cond_20

    aget v0, v2, p3

    invoke-virtual {v1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_13

    :cond_20
    const/4 v0, 0x0

    :goto_13
    if-eqz v0, :cond_4f

    .line 521
    iget-object v2, v0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4f

    :try_start_0
    iget-object v0, v0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    int-to-long v2, v0

    invoke-static {v2, v3}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_2a

    .line 522
    :cond_21
    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_23

    const-string v5, "parseLong"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_23

    .line 523
    array-length v0, v2

    if-lez v0, :cond_22

    aget v0, v2, p3

    invoke-virtual {v1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_14

    :cond_22
    const/4 v0, 0x0

    :goto_14
    if-eqz v0, :cond_4f

    .line 524
    iget-object v2, v0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4f

    :try_start_1
    iget-object v0, v0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v2, v3}, Lcn/mhook/analyze/DexAnalyzer$Val;->LONG(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_2a

    .line 525
    :cond_23
    const-string v5, "Ljava/lang/Math;"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_28

    .line 526
    array-length v0, v2

    if-lez v0, :cond_24

    aget v0, v2, p3

    invoke-virtual {v1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_15

    :cond_24
    const/4 v0, 0x0

    .line 527
    :goto_15
    array-length v4, v2

    const/4 v5, 0x1

    if-le v4, v5, :cond_25

    aget v2, v2, v5

    invoke-virtual {v1, v2}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v2

    goto :goto_16

    :cond_25
    const/4 v2, 0x0

    .line 528
    :goto_16
    const-string v4, "abs"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_26

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v4

    if-eqz v4, :cond_26

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-long v2, v0

    invoke-static {v2, v3}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto/16 :goto_9

    .line 529
    :cond_26
    const-string v4, "max"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_27

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v4

    if-eqz v4, :cond_27

    invoke-static {v2}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v4

    if-eqz v4, :cond_27

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v0

    invoke-static {v2}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-long v2, v0

    invoke-static {v2, v3}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto/16 :goto_9

    .line 530
    :cond_27
    const-string v4, "min"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4f

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v3

    if-eqz v3, :cond_4f

    invoke-static {v2}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v3

    if-eqz v3, :cond_4f

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v0

    invoke-static {v2}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-long v2, v0

    invoke-static {v2, v3}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto/16 :goto_9

    .line 531
    :cond_28
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-wide/16 v8, 0x0

    if-eqz v5, :cond_48

    .line 532
    array-length v0, v2

    if-lez v0, :cond_29

    aget v0, v2, p3

    invoke-virtual {v1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_17

    :cond_29
    const/4 v0, 0x0

    :goto_17
    if-eqz v0, :cond_2a

    .line 533
    iget-object v4, v0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2a

    iget-object v0, v0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    goto :goto_18

    :cond_2a
    const/4 v0, 0x0

    :goto_18
    if-nez v0, :cond_2b

    goto/16 :goto_29

    .line 535
    :cond_2b
    const-string v4, "length"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2c

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    int-to-long v2, v0

    invoke-static {v2, v3}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto/16 :goto_9

    .line 536
    :cond_2c
    const-string/jumbo v4, "trim"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer$Val;->STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto/16 :goto_9

    .line 537
    :cond_2d
    const-string/jumbo v4, "toUpperCase"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer$Val;->STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto/16 :goto_9

    .line 538
    :cond_2e
    const-string/jumbo v4, "toLowerCase"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2f

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer$Val;->STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto/16 :goto_9

    .line 539
    :cond_2f
    const-string v4, "charAt"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_31

    array-length v3, v2

    const/4 v4, 0x1

    if-le v3, v4, :cond_30

    aget v2, v2, v4

    invoke-virtual {v1, v2}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v2

    goto :goto_19

    :cond_30
    const/4 v2, 0x0

    :goto_19
    invoke-static {v2}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v3

    if-eqz v3, :cond_4f

    invoke-static {v2}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v3

    if-ltz v3, :cond_4f

    invoke-static {v2}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_4f

    invoke-static {v2}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    int-to-long v2, v0

    invoke-static {v2, v3}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v5

    goto/16 :goto_2a

    .line 540
    :cond_31
    const-string/jumbo v4, "substring"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_34

    .line 541
    array-length v3, v2

    const/4 v4, 0x1

    if-le v3, v4, :cond_32

    aget v3, v2, v4

    invoke-virtual {v1, v3}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v3

    goto :goto_1a

    :cond_32
    const/4 v3, 0x0

    .line 542
    :goto_1a
    invoke-static {v3}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v4

    if-eqz v4, :cond_4f

    .line 544
    :try_start_2
    array-length v4, v2

    const/4 v5, 0x2

    if-le v4, v5, :cond_33

    aget v4, v2, v5

    invoke-virtual {v1, v4}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v4

    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v4

    if-eqz v4, :cond_33

    invoke-static {v3}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v3

    aget v2, v2, v5

    invoke-virtual {v1, v2}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v2

    invoke-static {v2}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v2

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer$Val;->STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto/16 :goto_9

    .line 545
    :cond_33
    invoke-static {v3}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer$Val;->STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_9

    .line 548
    :cond_34
    const-string v4, "indexOf"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_37

    .line 549
    array-length v3, v2

    const/4 v4, 0x1

    if-le v3, v4, :cond_35

    aget v2, v2, v4

    invoke-virtual {v1, v2}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v2

    goto :goto_1b

    :cond_35
    const/4 v2, 0x0

    :goto_1b
    if-eqz v2, :cond_36

    .line 550
    iget-object v3, v2, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_36

    iget-object v2, v2, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    int-to-long v2, v0

    invoke-static {v2, v3}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v5

    goto/16 :goto_2a

    .line 551
    :cond_36
    invoke-static {v2}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v3

    if-eqz v3, :cond_4f

    invoke-static {v2}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    int-to-long v2, v0

    invoke-static {v2, v3}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v5

    goto/16 :goto_2a

    .line 552
    :cond_37
    const-string v4, "concat"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_39

    .line 553
    array-length v3, v2

    const/4 v4, 0x1

    if-le v3, v4, :cond_38

    aget v2, v2, v4

    invoke-virtual {v1, v2}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v2

    goto :goto_1c

    :cond_38
    const/4 v2, 0x0

    :goto_1c
    if-eqz v2, :cond_4f

    .line 554
    iget-object v3, v2, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4f

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v2, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer$Val;->STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v5

    goto/16 :goto_2a

    .line 555
    :cond_39
    const-string v4, "contains"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3c

    .line 556
    array-length v3, v2

    const/4 v4, 0x1

    if-le v3, v4, :cond_3a

    aget v2, v2, v4

    invoke-virtual {v1, v2}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v2

    goto :goto_1d

    :cond_3a
    const/4 v2, 0x0

    :goto_1d
    if-eqz v2, :cond_4f

    .line 557
    iget-object v3, v2, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4f

    iget-object v2, v2, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3b

    const-wide/16 v8, 0x1

    :cond_3b
    invoke-static {v8, v9}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v5

    goto/16 :goto_2a

    .line 558
    :cond_3c
    const-string/jumbo v4, "startsWith"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_45

    const-string v5, "endsWith"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3d

    goto/16 :goto_23

    .line 561
    :cond_3d
    const-string v4, "replace"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_40

    .line 562
    array-length v3, v2

    const/4 v4, 0x1

    if-le v3, v4, :cond_3e

    aget v3, v2, v4

    invoke-virtual {v1, v3}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v3

    goto :goto_1e

    :cond_3e
    const/4 v3, 0x0

    .line 563
    :goto_1e
    array-length v4, v2

    const/4 v5, 0x2

    if-le v4, v5, :cond_3f

    aget v2, v2, v5

    invoke-virtual {v1, v2}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v2

    goto :goto_1f

    :cond_3f
    const/4 v2, 0x0

    :goto_1f
    if-eqz v3, :cond_4f

    .line 564
    iget-object v4, v3, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4f

    if-eqz v2, :cond_4f

    iget-object v4, v2, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4f

    iget-object v3, v3, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v2, v2, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer$Val;->STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v5

    goto/16 :goto_2a

    .line 565
    :cond_40
    const-string v4, "equals"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_41

    const-string v5, "equalsIgnoreCase"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4f

    .line 566
    :cond_41
    array-length v5, v2

    const/4 v6, 0x1

    if-le v5, v6, :cond_42

    aget v2, v2, v6

    invoke-virtual {v1, v2}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v2

    goto :goto_20

    :cond_42
    const/4 v2, 0x0

    :goto_20
    if-eqz v2, :cond_43

    .line 567
    iget-object v5, v2, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_43

    iget-object v2, v2, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    goto :goto_21

    :cond_43
    const/4 v2, 0x0

    :goto_21
    if-eqz v2, :cond_4f

    .line 568
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_44

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_22

    :cond_44
    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    :goto_22
    int-to-long v2, v0

    invoke-static {v2, v3}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto/16 :goto_9

    .line 559
    :cond_45
    :goto_23
    array-length v5, v2

    const/4 v6, 0x1

    if-le v5, v6, :cond_46

    aget v2, v2, v6

    invoke-virtual {v1, v2}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v2

    goto :goto_24

    :cond_46
    const/4 v2, 0x0

    :goto_24
    if-eqz v2, :cond_4f

    .line 560
    iget-object v5, v2, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4f

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    iget-object v2, v2, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    if-eqz v3, :cond_47

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    goto :goto_25

    :cond_47
    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    :goto_25
    int-to-long v2, v0

    invoke-static {v2, v3}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v5

    goto/16 :goto_2a

    .line 570
    :cond_48
    const-string v5, "Ljava/lang/reflect/Method;"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_49

    const-string v5, "getReturnType"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_49

    .line 571
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->SYMC()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v5

    goto/16 :goto_2a

    .line 572
    :cond_49
    const-string v5, "Ljava/lang/Class;"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4b

    const-string v6, "getName"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4b

    .line 573
    array-length v0, v2

    if-lez v0, :cond_4a

    aget v0, v2, p3

    invoke-virtual {v1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_26

    :cond_4a
    const/4 v0, 0x0

    .line 574
    :goto_26
    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->isClassLike(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v0

    if-eqz v0, :cond_4f

    invoke-static/range {v16 .. v16}, Lcn/mhook/analyze/DexAnalyzer$Val;->STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto/16 :goto_9

    .line 575
    :cond_4b
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4d

    const-string v5, "isPrimitive"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4d

    .line 576
    array-length v0, v2

    if-lez v0, :cond_4c

    aget v0, v2, p3

    invoke-virtual {v1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_27

    :cond_4c
    const/4 v0, 0x0

    .line 577
    :goto_27
    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->isClassLike(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v0

    if-eqz v0, :cond_4f

    invoke-static {v8, v9}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto/16 :goto_9

    .line 578
    :cond_4d
    iget-object v5, v0, Lcn/mhook/analyze/DexAnalyzer$State;->classes:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4f

    .line 579
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 580
    array-length v6, v2

    move/from16 v11, p3

    :goto_28
    if-ge v11, v6, :cond_4e

    aget v7, v2, v11

    invoke-virtual {v1, v7}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_28

    .line 581
    :cond_4e
    array-length v2, v2

    invoke-static {v0, v4, v3, v2}, Lcn/mhook/analyze/DexAnalyzer;->findMethod(Lcn/mhook/analyze/DexAnalyzer$State;Ljava/lang/String;Ljava/lang/String;I)Lorg/jf/dexlib2/iface/Method;

    move-result-object v2

    if-eqz v2, :cond_4f

    .line 582
    invoke-static {v2}, Lcn/mhook/analyze/DexAnalyzer;->isStatic(Lorg/jf/dexlib2/iface/Method;)Z

    move-result v3

    if-eqz v3, :cond_4f

    const/16 v17, 0x1

    add-int/lit8 v3, p4, 0x1

    .line 583
    invoke-static {v0, v2, v5, v3}, Lcn/mhook/analyze/DexAnalyzer;->interpret(Lcn/mhook/analyze/DexAnalyzer$State;Lorg/jf/dexlib2/iface/Method;Ljava/util/List;I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v5

    goto :goto_2a

    :catchall_0
    :cond_4f
    :goto_29
    const/4 v5, 0x0

    .line 586
    :cond_50
    :goto_2a
    invoke-virtual {v1, v5}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    return-void
.end method

.method static isClassLike(Lcn/mhook/analyze/DexAnalyzer$Val;)Z
    .locals 2

    if-eqz p0, :cond_1

    .line 367
    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v1, "class"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string/jumbo v0, "symc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static isStatic(Lorg/jf/dexlib2/iface/Method;)Z
    .locals 2

    const/4 v0, 0x0

    .line 230
    :try_start_0
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/Method;->getAccessFlags()I

    move-result p0

    sget-object v1, Lorg/jf/dexlib2/AccessFlags;->STATIC:Lorg/jf/dexlib2/AccessFlags;

    invoke-virtual {v1}, Lorg/jf/dexlib2/AccessFlags;->getValue()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/2addr p0, v1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    :cond_0
    return v0
.end method

.method static isStringForm(Lorg/jf/dexlib2/iface/reference/MethodReference;)Z
    .locals 3

    const/4 v0, 0x0

    .line 1277
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1278
    invoke-interface {p0}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1279
    :cond_0
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    const-string v1, "Ljava/lang/String;"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :catchall_0
    :cond_1
    return v0
.end method

.method static isVoidOrUnit(Lcn/mhook/analyze/DexAnalyzer$Val;)Z
    .locals 2

    const/4 v0, 0x1

    if-eqz p0, :cond_2

    .line 379
    iget-object v1, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    if-nez v1, :cond_0

    goto :goto_0

    .line 380
    :cond_0
    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    .line 381
    const-string v1, "V"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "Lkotlin/Unit;"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method static knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z
    .locals 2

    if-eqz p0, :cond_1

    .line 363
    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v1, "int"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v1, "long"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$assemble$5(Lcn/mhook/analyze/DexAnalyzer$AppConfig;)Ljava/lang/String;
    .locals 0

    .line 1373
    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$AppConfig;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic lambda$indexClasses$0(Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 182
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$scanMethod$1(Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 1083
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$scanMethod$2(Ljava/lang/String;)Ljava/util/Set;
    .locals 0

    .line 1104
    new-instance p0, Ljava/util/LinkedHashSet;

    invoke-direct {p0}, Ljava/util/LinkedHashSet;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$scanMethod$3(Ljava/lang/String;)Ljava/util/List;
    .locals 0

    .line 1117
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$scanMethod$4(Ljava/lang/String;)Ljava/util/Set;
    .locals 0

    .line 1247
    new-instance p0, Ljava/util/LinkedHashSet;

    invoke-direct {p0}, Ljava/util/LinkedHashSet;-><init>()V

    return-object p0
.end method

.method static loadDex(Lcn/mhook/analyze/DexAnalyzer$State;Ljava/io/File;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 143
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 144
    :try_start_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 145
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v1

    .line 146
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 147
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/zip/ZipEntry;

    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    .line 148
    const-string v3, "classes"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, ".dex"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 150
    :cond_1
    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 151
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 152
    invoke-virtual {v0, v1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 153
    :try_start_1
    invoke-static {v2}, Lcn/mhook/analyze/DexAnalyzer;->readAll(Ljava/io/InputStream;)[B

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 155
    :try_start_2
    iget-object v4, p0, Lcn/mhook/analyze/DexAnalyzer$State;->dex:Ljava/util/List;

    new-instance v5, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    const/16 v6, 0x1c

    invoke-static {v6}, Lorg/jf/dexlib2/Opcodes;->forApi(I)Lorg/jf/dexlib2/Opcodes;

    move-result-object v6

    invoke-direct {v5, v6, v3}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[B)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    .line 158
    :catchall_0
    :try_start_3
    iget-object v4, p0, Lcn/mhook/analyze/DexAnalyzer$State;->dex:Ljava/util/List;

    new-instance v5, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {}, Lorg/jf/dexlib2/Opcodes;->getDefault()Lorg/jf/dexlib2/Opcodes;

    move-result-object v6

    invoke-direct {v5, v6, v3}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lorg/jf/dexlib2/Opcodes;[B)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v3

    .line 160
    :try_start_4
    iget-object v4, p0, Lcn/mhook/analyze/DexAnalyzer$State;->warnings:Ljava/util/List;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "\u8df3\u8fc7 dex "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, ": "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :goto_2
    if-eqz v2, :cond_2

    .line 163
    :try_start_5
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_1

    :catchall_2
    move-exception p0

    if-eqz v2, :cond_3

    .line 152
    :try_start_6
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    :try_start_7
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_3
    throw p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 165
    :cond_4
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    return-void

    :catchall_4
    move-exception p0

    .line 143
    :try_start_8
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1397
    aget-object v0, p0, v0

    .line 1398
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->analyzeApk(Ljava/io/File;)Lcn/mhook/analyze/DexAnalyzer$Result;

    move-result-object v0

    .line 1399
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1400
    iget-object v2, v0, Lcn/mhook/analyze/DexAnalyzer$Result;->warnings:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/16 v4, 0xa

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v5, "#W "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1401
    :cond_0
    iget-object v0, v0, Lcn/mhook/analyze/DexAnalyzer$Result;->apps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcn/mhook/analyze/DexAnalyzer$AppConfig;

    .line 1402
    const-string v3, "== "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v2, Lcn/mhook/analyze/DexAnalyzer$AppConfig;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " ("

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v2, Lcn/mhook/analyze/DexAnalyzer$AppConfig;->appName:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ") ==\n"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1403
    iget-object v2, v2, Lcn/mhook/analyze/DexAnalyzer$AppConfig;->hooks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcn/mhook/analyze/DexAnalyzer$HookPoint;

    .line 1404
    const-string v5, "   "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v3, Lcn/mhook/analyze/DexAnalyzer$HookPoint;->className:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " -> "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v3, Lcn/mhook/analyze/DexAnalyzer$HookPoint;->methodName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " = "

    .line 1405
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v3, Lcn/mhook/analyze/DexAnalyzer$HookPoint;->resultData:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " :"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v3, v3, Lcn/mhook/analyze/DexAnalyzer$HookPoint;->returnType:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 1408
    :cond_2
    array-length v0, p0

    const/4 v2, 0x1

    if-le v0, v2, :cond_3

    .line 1409
    new-instance v0, Ljava/io/FileOutputStream;

    aget-object p0, p0, v2

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 1410
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/OutputStream;->write([B)V

    .line 1411
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 1413
    :cond_3
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/Object;)V

    return-void
.end method

.method static primitiveTypeField(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 385
    const-string v0, "->"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    return-object v1

    :cond_0
    const/4 v2, 0x0

    .line 387
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 388
    const-string v0, "TYPE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    return-object v1

    .line 389
    :cond_1
    const-string p0, "Ljava/lang/Boolean;"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "Z"

    return-object p0

    .line 390
    :cond_2
    const-string p0, "Ljava/lang/Integer;"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "I"

    return-object p0

    .line 391
    :cond_3
    const-string p0, "Ljava/lang/Long;"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    const-string p0, "J"

    return-object p0

    .line 392
    :cond_4
    const-string p0, "Ljava/lang/Short;"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    const-string p0, "S"

    return-object p0

    .line 393
    :cond_5
    const-string p0, "Ljava/lang/Byte;"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    const-string p0, "B"

    return-object p0

    .line 394
    :cond_6
    const-string p0, "Ljava/lang/Character;"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const-string p0, "C"

    return-object p0

    .line 395
    :cond_7
    const-string p0, "Ljava/lang/Float;"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8

    const-string p0, "F"

    return-object p0

    .line 396
    :cond_8
    const-string p0, "Ljava/lang/Double;"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    const-string p0, "D"

    return-object p0

    .line 397
    :cond_9
    const-string p0, "Ljava/lang/Void;"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    const-string p0, "V"

    return-object p0

    :cond_a
    return-object v1
.end method

.method static pureOp(Lcn/mhook/analyze/DexAnalyzer$Sim;Lorg/jf/dexlib2/iface/instruction/Instruction;)Z
    .locals 11

    .line 591
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v0

    .line 592
    sget-object v1, Lorg/jf/dexlib2/Opcode;->NOP:Lorg/jf/dexlib2/Opcode;

    const/4 v2, 0x1

    if-eq v0, v1, :cond_68

    sget-object v1, Lorg/jf/dexlib2/Opcode;->MONITOR_ENTER:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v1, :cond_68

    sget-object v1, Lorg/jf/dexlib2/Opcode;->MONITOR_EXIT:Lorg/jf/dexlib2/Opcode;

    if-ne v0, v1, :cond_0

    goto/16 :goto_31

    .line 593
    :cond_0
    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;

    if-nez v1, :cond_68

    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/SwitchPayload;

    if-eqz v1, :cond_1

    goto/16 :goto_31

    .line 595
    :cond_1
    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11n;

    if-eqz v1, :cond_2

    .line 596
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11n;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11n;->getRegisterA()I

    move-result v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11n;->getNarrowLiteral()I

    move-result p1

    int-to-long v3, p1

    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 598
    :cond_2
    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21s;

    if-eqz v1, :cond_4

    .line 599
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21s;

    .line 600
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21s;->getRegisterA()I

    move-result v1

    sget-object v3, Lorg/jf/dexlib2/Opcode;->CONST_WIDE_16:Lorg/jf/dexlib2/Opcode;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21s;->getNarrowLiteral()I

    move-result p1

    if-ne v0, v3, :cond_3

    int-to-long v3, p1

    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->LONG(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    goto :goto_0

    :cond_3
    int-to-long v3, p1

    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    :goto_0
    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 603
    :cond_4
    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31i;

    if-eqz v1, :cond_6

    .line 604
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31i;

    .line 605
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31i;->getRegisterA()I

    move-result v1

    sget-object v3, Lorg/jf/dexlib2/Opcode;->CONST_WIDE_32:Lorg/jf/dexlib2/Opcode;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31i;->getNarrowLiteral()I

    move-result p1

    if-ne v0, v3, :cond_5

    int-to-long v3, p1

    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->LONG(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    goto :goto_1

    :cond_5
    int-to-long v3, p1

    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    :goto_1
    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 608
    :cond_6
    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21ih;

    if-eqz v1, :cond_7

    .line 609
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21ih;

    .line 610
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21ih;->getRegisterA()I

    move-result v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21ih;->getNarrowLiteral()I

    move-result p1

    int-to-long v3, p1

    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 612
    :cond_7
    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21lh;

    if-eqz v1, :cond_8

    .line 613
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21lh;

    .line 614
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21lh;->getRegisterA()I

    move-result v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21lh;->getWideLiteral()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->LONG(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21lh;->getRegisterA()I

    move-result v0

    add-int/2addr v0, v2

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21lh;->getWideLiteral()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->LONG(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 616
    :cond_8
    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction51l;

    if-eqz v1, :cond_9

    .line 617
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction51l;

    .line 618
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction51l;->getRegisterA()I

    move-result v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction51l;->getWideLiteral()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->LONG(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction51l;->getRegisterA()I

    move-result v0

    add-int/2addr v0, v2

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction51l;->getWideLiteral()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->LONG(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 620
    :cond_9
    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21c;

    if-eqz v1, :cond_16

    .line 621
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21c;

    .line 622
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21c;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v1

    .line 623
    instance-of v3, v1, Lorg/jf/dexlib2/iface/reference/StringReference;

    if-eqz v3, :cond_a

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21c;->getRegisterA()I

    move-result p1

    check-cast v1, Lorg/jf/dexlib2/iface/reference/StringReference;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/StringReference;->getString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer$Val;->STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 624
    :cond_a
    instance-of v3, v1, Lorg/jf/dexlib2/iface/reference/TypeReference;

    if-eqz v3, :cond_e

    .line 625
    check-cast v1, Lorg/jf/dexlib2/iface/reference/TypeReference;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object v1

    .line 626
    sget-object v3, Lorg/jf/dexlib2/Opcode;->NEW_INSTANCE:Lorg/jf/dexlib2/Opcode;

    if-ne v0, v3, :cond_c

    .line 627
    const-string v0, "Ljava/lang/StringBuilder;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21c;->getRegisterA()I

    move-result p1

    new-instance v0, Lcn/mhook/analyze/DexAnalyzer$Val;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sb"

    invoke-direct {v0, v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    goto :goto_2

    .line 628
    :cond_b
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21c;->getRegisterA()I

    move-result p1

    new-instance v0, Lcn/mhook/analyze/DexAnalyzer$Val;

    const-string v3, "obj"

    invoke-direct {v0, v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    :goto_2
    return v2

    .line 631
    :cond_c
    sget-object v3, Lorg/jf/dexlib2/Opcode;->CONST_CLASS:Lorg/jf/dexlib2/Opcode;

    if-ne v0, v3, :cond_d

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21c;->getRegisterA()I

    move-result p1

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->CLASS(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    :cond_d
    return v2

    .line 634
    :cond_e
    instance-of v3, v1, Lorg/jf/dexlib2/iface/reference/FieldReference;

    if-eqz v3, :cond_15

    .line 635
    check-cast v1, Lorg/jf/dexlib2/iface/reference/FieldReference;

    .line 636
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "->"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 637
    sget-object v3, Lorg/jf/dexlib2/Opcode;->SPUT_OBJECT:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v3, :cond_14

    sget-object v3, Lorg/jf/dexlib2/Opcode;->SPUT:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v3, :cond_14

    sget-object v3, Lorg/jf/dexlib2/Opcode;->SPUT_WIDE:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v3, :cond_14

    sget-object v3, Lorg/jf/dexlib2/Opcode;->SPUT_BOOLEAN:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v3, :cond_14

    sget-object v3, Lorg/jf/dexlib2/Opcode;->SPUT_BYTE:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v3, :cond_14

    sget-object v3, Lorg/jf/dexlib2/Opcode;->SPUT_CHAR:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v3, :cond_14

    sget-object v3, Lorg/jf/dexlib2/Opcode;->SPUT_SHORT:Lorg/jf/dexlib2/Opcode;

    if-ne v0, v3, :cond_f

    goto :goto_5

    .line 642
    :cond_f
    sget-object v3, Lorg/jf/dexlib2/Opcode;->SGET_OBJECT:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v3, :cond_11

    sget-object v3, Lorg/jf/dexlib2/Opcode;->SGET:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v3, :cond_11

    sget-object v3, Lorg/jf/dexlib2/Opcode;->SGET_WIDE:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v3, :cond_11

    sget-object v3, Lorg/jf/dexlib2/Opcode;->SGET_BOOLEAN:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v3, :cond_11

    sget-object v3, Lorg/jf/dexlib2/Opcode;->SGET_BYTE:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v3, :cond_11

    sget-object v3, Lorg/jf/dexlib2/Opcode;->SGET_CHAR:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v3, :cond_11

    sget-object v3, Lorg/jf/dexlib2/Opcode;->SGET_SHORT:Lorg/jf/dexlib2/Opcode;

    if-ne v0, v3, :cond_10

    goto :goto_3

    :cond_10
    return v2

    .line 644
    :cond_11
    :goto_3
    iget-object v3, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->st:Lcn/mhook/analyze/DexAnalyzer$State;

    iget-object v3, v3, Lcn/mhook/analyze/DexAnalyzer$State;->fields:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcn/mhook/analyze/DexAnalyzer$Val;

    if-nez v3, :cond_12

    .line 645
    sget-object v4, Lorg/jf/dexlib2/Opcode;->SGET_OBJECT:Lorg/jf/dexlib2/Opcode;

    if-ne v0, v4, :cond_12

    .line 646
    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->primitiveTypeField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 647
    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer$Val;->CLASS(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v3

    .line 649
    :cond_12
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21c;->getRegisterA()I

    move-result p1

    if-eqz v3, :cond_13

    goto :goto_4

    :cond_13
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v3

    :goto_4
    invoke-virtual {p0, p1, v3}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 639
    :cond_14
    :goto_5
    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->st:Lcn/mhook/analyze/DexAnalyzer$State;

    iget-object v0, v0, Lcn/mhook/analyze/DexAnalyzer$State;->fields:Ljava/util/Map;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21c;->getRegisterA()I

    move-result p1

    invoke-virtual {p0, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_15
    return v2

    .line 656
    :cond_16
    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31c;

    if-eqz v1, :cond_19

    .line 657
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31c;

    .line 658
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31c;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v1

    .line 659
    instance-of v3, v1, Lorg/jf/dexlib2/iface/reference/StringReference;

    if-eqz v3, :cond_17

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31c;->getRegisterA()I

    move-result p1

    check-cast v1, Lorg/jf/dexlib2/iface/reference/StringReference;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/StringReference;->getString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer$Val;->STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 660
    :cond_17
    instance-of v3, v1, Lorg/jf/dexlib2/iface/reference/TypeReference;

    if-eqz v3, :cond_18

    .line 661
    sget-object v3, Lorg/jf/dexlib2/Opcode;->CONST_CLASS:Lorg/jf/dexlib2/Opcode;

    if-ne v0, v3, :cond_18

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction31c;->getRegisterA()I

    move-result p1

    check-cast v1, Lorg/jf/dexlib2/iface/reference/TypeReference;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer$Val;->CLASS(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    :cond_18
    return v2

    .line 666
    :cond_19
    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;

    const-string v3, "bytes"

    const-string v4, "array"

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    if-eqz v1, :cond_25

    .line 667
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;

    .line 668
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v1

    .line 669
    sget-object v8, Lorg/jf/dexlib2/Opcode;->NEW_ARRAY:Lorg/jf/dexlib2/Opcode;

    if-ne v0, v8, :cond_23

    instance-of v8, v1, Lorg/jf/dexlib2/iface/reference/TypeReference;

    if-eqz v8, :cond_23

    .line 670
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;->getRegisterB()I

    move-result v0

    invoke-virtual {p0, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    .line 671
    check-cast v1, Lorg/jf/dexlib2/iface/reference/TypeReference;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object v1

    .line 672
    const-string v8, "[B"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/high16 v8, 0x10000

    if-eqz v1, :cond_1e

    .line 673
    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v1

    if-ltz v1, :cond_1a

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v1

    goto :goto_6

    :cond_1a
    move v1, v7

    :goto_6
    if-ltz v1, :cond_1b

    if-le v1, v8, :cond_1c

    :cond_1b
    move v1, v7

    .line 675
    :cond_1c
    new-array v4, v1, [B

    .line 676
    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v0

    if-eqz v0, :cond_1d

    move v0, v7

    :goto_7
    if-ge v0, v1, :cond_1d

    .line 677
    aput-byte v7, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 679
    :cond_1d
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;->getRegisterA()I

    move-result p1

    new-instance v0, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-direct {v0, v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    goto :goto_a

    .line 681
    :cond_1e
    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v1

    if-ltz v1, :cond_1f

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v0

    goto :goto_8

    :cond_1f
    move v0, v7

    :goto_8
    if-ltz v0, :cond_20

    if-le v0, v8, :cond_21

    :cond_20
    move v0, v7

    .line 683
    :cond_21
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :goto_9
    if-ge v7, v0, :cond_22

    .line 684
    invoke-static {v5, v6}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_9

    .line 685
    :cond_22
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;->getRegisterA()I

    move-result p1

    new-instance v0, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-direct {v0, v4, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    :goto_a
    return v2

    .line 689
    :cond_23
    sget-object v3, Lorg/jf/dexlib2/Opcode;->IGET_OBJECT:Lorg/jf/dexlib2/Opcode;

    if-ne v0, v3, :cond_24

    instance-of v0, v1, Lorg/jf/dexlib2/iface/reference/FieldReference;

    if-eqz v0, :cond_24

    .line 690
    check-cast v1, Lorg/jf/dexlib2/iface/reference/FieldReference;

    invoke-interface {v1}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getName()Ljava/lang/String;

    move-result-object v0

    .line 691
    const-string/jumbo v1, "val$returnType"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;->getRegisterA()I

    move-result p1

    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->SYMC()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    :cond_24
    return v2

    .line 695
    :cond_25
    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11x;

    if-eqz v1, :cond_2b

    .line 696
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11x;

    .line 697
    sget-object v1, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v1, :cond_2a

    sget-object v1, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT_WIDE:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v1, :cond_2a

    sget-object v1, Lorg/jf/dexlib2/Opcode;->MOVE_RESULT_OBJECT:Lorg/jf/dexlib2/Opcode;

    if-ne v0, v1, :cond_26

    goto :goto_c

    .line 702
    :cond_26
    sget-object v1, Lorg/jf/dexlib2/Opcode;->MOVE_EXCEPTION:Lorg/jf/dexlib2/Opcode;

    if-ne v0, v1, :cond_27

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11x;->getRegisterA()I

    move-result p1

    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 703
    :cond_27
    sget-object p0, Lorg/jf/dexlib2/Opcode;->RETURN:Lorg/jf/dexlib2/Opcode;

    if-eq v0, p0, :cond_29

    sget-object p0, Lorg/jf/dexlib2/Opcode;->RETURN_OBJECT:Lorg/jf/dexlib2/Opcode;

    if-eq v0, p0, :cond_29

    sget-object p0, Lorg/jf/dexlib2/Opcode;->RETURN_WIDE:Lorg/jf/dexlib2/Opcode;

    if-eq v0, p0, :cond_29

    sget-object p0, Lorg/jf/dexlib2/Opcode;->RETURN_VOID:Lorg/jf/dexlib2/Opcode;

    if-ne v0, p0, :cond_28

    goto :goto_b

    :cond_28
    return v2

    :cond_29
    :goto_b
    return v7

    .line 698
    :cond_2a
    :goto_c
    invoke-virtual {p0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->takePending()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    .line 699
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11x;->getRegisterA()I

    move-result p1

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 706
    :cond_2b
    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;

    if-eqz v1, :cond_3e

    .line 707
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;

    .line 709
    sget-object v1, Lorg/jf/dexlib2/Opcode;->MOVE:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v1, :cond_3c

    sget-object v1, Lorg/jf/dexlib2/Opcode;->MOVE_WIDE:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v1, :cond_3c

    sget-object v1, Lorg/jf/dexlib2/Opcode;->MOVE_OBJECT:Lorg/jf/dexlib2/Opcode;

    if-ne v0, v1, :cond_2c

    goto/16 :goto_19

    .line 715
    :cond_2c
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result v1

    invoke-virtual {p0, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterB()I

    move-result v7

    invoke-virtual {p0, v7}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v7

    .line 716
    sget-object v8, Lcn/mhook/analyze/DexAnalyzer$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-virtual {v0}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result v9

    aget v8, v8, v9

    packed-switch v8, :pswitch_data_0

    .line 732
    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v3

    invoke-static {v7}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v4

    .line 733
    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v1

    if-eqz v1, :cond_3b

    invoke-static {v7}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v1

    if-nez v1, :cond_36

    goto/16 :goto_18

    .line 729
    :pswitch_0
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v0

    not-int v0, v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_d

    :cond_2d
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    :goto_d
    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 728
    :pswitch_1
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v0

    neg-int v0, v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_e

    :cond_2e
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    :goto_e
    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 727
    :pswitch_2
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 726
    :pswitch_3
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v0

    int-to-short v0, v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_f

    :cond_2f
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    :goto_f
    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 725
    :pswitch_4
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v0

    int-to-char v0, v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_10

    :cond_30
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    :goto_10
    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 724
    :pswitch_5
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v0

    int-to-byte v0, v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_11

    :cond_31
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    :goto_11
    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 723
    :pswitch_6
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_12

    :cond_32
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    :goto_12
    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 722
    :pswitch_7
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->LONG(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_13

    :cond_33
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    :goto_13
    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 718
    :pswitch_8
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    if-eqz v7, :cond_34

    iget-object v0, v7, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, v7, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_14

    :cond_34
    if-eqz v7, :cond_35

    .line 719
    iget-object v0, v7, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_35

    iget-object v0, v7, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v0, [B

    array-length v0, v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_14

    .line 720
    :cond_35
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    .line 718
    :goto_14
    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 734
    :cond_36
    sget-object v1, Lcn/mhook/analyze/DexAnalyzer$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-virtual {v0}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result v7

    aget v1, v1, v7

    packed-switch v1, :pswitch_data_1

    return v2

    .line 745
    :pswitch_9
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    and-int/lit8 v0, v4, 0x1f

    ushr-int v0, v3, v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 744
    :pswitch_a
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    and-int/lit8 v0, v4, 0x1f

    shr-int v0, v3, v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 743
    :pswitch_b
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    and-int/lit8 v0, v4, 0x1f

    shl-int v0, v3, v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 742
    :pswitch_c
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    xor-int v0, v3, v4

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 741
    :pswitch_d
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    or-int v0, v3, v4

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 740
    :pswitch_e
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    and-int v0, v3, v4

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 739
    :pswitch_f
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    if-nez v4, :cond_37

    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_15

    :cond_37
    rem-int/2addr v3, v4

    int-to-long v0, v3

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    :goto_15
    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 738
    :pswitch_10
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    if-nez v4, :cond_38

    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_16

    :cond_38
    div-int/2addr v3, v4

    int-to-long v0, v3

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    :goto_16
    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 737
    :pswitch_11
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    mul-int/2addr v3, v4

    int-to-long v0, v3

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 736
    :pswitch_12
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    sub-int/2addr v3, v4

    int-to-long v0, v3

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 735
    :pswitch_13
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    add-int/2addr v3, v4

    int-to-long v0, v3

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    :pswitch_14
    int-to-long v7, v3

    int-to-long v3, v4

    .line 750
    sget-object v1, Lcn/mhook/analyze/DexAnalyzer$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-virtual {v0}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result v0

    aget v0, v1, v0

    packed-switch v0, :pswitch_data_2

    goto :goto_17

    :pswitch_15
    cmp-long v0, v3, v5

    if-nez v0, :cond_39

    .line 758
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    :cond_39
    rem-long v5, v7, v3

    goto :goto_17

    :pswitch_16
    cmp-long v0, v3, v5

    if-nez v0, :cond_3a

    .line 757
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    :cond_3a
    div-long v5, v7, v3

    goto :goto_17

    :pswitch_17
    xor-long v5, v7, v3

    goto :goto_17

    :pswitch_18
    or-long v5, v7, v3

    goto :goto_17

    :pswitch_19
    and-long v5, v7, v3

    goto :goto_17

    :pswitch_1a
    mul-long v5, v7, v3

    goto :goto_17

    :pswitch_1b
    sub-long v5, v7, v3

    goto :goto_17

    :pswitch_1c
    add-long v5, v7, v3

    .line 761
    :goto_17
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result v0

    invoke-static {v5, v6}, Lcn/mhook/analyze/DexAnalyzer$Val;->LONG(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    add-int/2addr p1, v2

    invoke-static {v5, v6}, Lcn/mhook/analyze/DexAnalyzer$Val;->LONG(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 733
    :cond_3b
    :goto_18
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 710
    :cond_3c
    :goto_19
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterB()I

    move-result v1

    invoke-virtual {p0, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    .line 711
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result v3

    invoke-virtual {p0, v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    .line 712
    sget-object v3, Lorg/jf/dexlib2/Opcode;->MOVE_WIDE:Lorg/jf/dexlib2/Opcode;

    if-ne v0, v3, :cond_3d

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction12x;->getRegisterA()I

    move-result p1

    add-int/2addr p1, v2

    invoke-virtual {p0, p1, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    :cond_3d
    return v2

    .line 767
    :cond_3e
    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22x;

    if-eqz v1, :cond_3f

    .line 768
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22x;

    .line 769
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22x;->getRegisterA()I

    move-result v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22x;->getRegisterB()I

    move-result p1

    invoke-virtual {p0, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 772
    :cond_3f
    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction32x;

    if-eqz v1, :cond_40

    .line 773
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction32x;

    .line 774
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction32x;->getRegisterA()I

    move-result v0

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction32x;->getRegisterB()I

    move-result p1

    invoke-virtual {p0, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 777
    :cond_40
    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;

    if-eqz v1, :cond_44

    .line 778
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;

    .line 779
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;->getRegisterB()I

    move-result v1

    invoke-virtual {p0, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    .line 780
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;->getNarrowLiteral()I

    move-result v3

    .line 781
    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v4

    .line 782
    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v1

    if-nez v1, :cond_41

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;->getRegisterA()I

    move-result p1

    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 783
    :cond_41
    sget-object v1, Lcn/mhook/analyze/DexAnalyzer$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-virtual {v0}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result v0

    aget v0, v1, v0

    packed-switch v0, :pswitch_data_3

    return v2

    .line 794
    :pswitch_1d
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;->getRegisterA()I

    move-result p1

    and-int/lit8 v0, v3, 0x1f

    ushr-int v0, v4, v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 793
    :pswitch_1e
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;->getRegisterA()I

    move-result p1

    and-int/lit8 v0, v3, 0x1f

    shr-int v0, v4, v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 792
    :pswitch_1f
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;->getRegisterA()I

    move-result p1

    and-int/lit8 v0, v3, 0x1f

    shl-int v0, v4, v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 791
    :pswitch_20
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;->getRegisterA()I

    move-result p1

    xor-int v0, v4, v3

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 790
    :pswitch_21
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;->getRegisterA()I

    move-result p1

    or-int v0, v4, v3

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 789
    :pswitch_22
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;->getRegisterA()I

    move-result p1

    and-int v0, v4, v3

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 788
    :pswitch_23
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;->getRegisterA()I

    move-result p1

    if-nez v3, :cond_42

    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_1a

    :cond_42
    rem-int/2addr v4, v3

    int-to-long v0, v4

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    :goto_1a
    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 787
    :pswitch_24
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;->getRegisterA()I

    move-result p1

    if-nez v3, :cond_43

    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_1b

    :cond_43
    div-int/2addr v4, v3

    int-to-long v0, v4

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    :goto_1b
    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 786
    :pswitch_25
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;->getRegisterA()I

    move-result p1

    mul-int/2addr v4, v3

    int-to-long v0, v4

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 785
    :pswitch_26
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;->getRegisterA()I

    move-result p1

    sub-int/2addr v3, v4

    int-to-long v0, v3

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 784
    :pswitch_27
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22b;->getRegisterA()I

    move-result p1

    add-int/2addr v4, v3

    int-to-long v0, v4

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 799
    :cond_44
    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;

    if-eqz v1, :cond_48

    .line 800
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;

    .line 801
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;->getRegisterB()I

    move-result v1

    invoke-virtual {p0, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    .line 802
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;->getNarrowLiteral()I

    move-result v3

    .line 803
    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v4

    .line 804
    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v1

    if-nez v1, :cond_45

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;->getRegisterA()I

    move-result p1

    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 805
    :cond_45
    sget-object v1, Lcn/mhook/analyze/DexAnalyzer$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-virtual {v0}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result v0

    aget v0, v1, v0

    packed-switch v0, :pswitch_data_4

    return v2

    .line 813
    :pswitch_28
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;->getRegisterA()I

    move-result p1

    xor-int v0, v4, v3

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 812
    :pswitch_29
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;->getRegisterA()I

    move-result p1

    or-int v0, v4, v3

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 811
    :pswitch_2a
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;->getRegisterA()I

    move-result p1

    and-int v0, v4, v3

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 810
    :pswitch_2b
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;->getRegisterA()I

    move-result p1

    if-nez v3, :cond_46

    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_1c

    :cond_46
    rem-int/2addr v4, v3

    int-to-long v0, v4

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    :goto_1c
    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 809
    :pswitch_2c
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;->getRegisterA()I

    move-result p1

    if-nez v3, :cond_47

    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    goto :goto_1d

    :cond_47
    div-int/2addr v4, v3

    int-to-long v0, v4

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    :goto_1d
    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 808
    :pswitch_2d
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;->getRegisterA()I

    move-result p1

    mul-int/2addr v4, v3

    int-to-long v0, v4

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 807
    :pswitch_2e
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;->getRegisterA()I

    move-result p1

    sub-int/2addr v3, v4

    int-to-long v0, v3

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 806
    :pswitch_2f
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22s;->getRegisterA()I

    move-result p1

    add-int/2addr v4, v3

    int-to-long v0, v4

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 818
    :cond_48
    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction23x;

    if-eqz v1, :cond_5b

    .line 819
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction23x;

    .line 820
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction23x;->getRegisterA()I

    move-result v1

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction23x;->getRegisterB()I

    move-result v7

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction23x;->getRegisterC()I

    move-result p1

    .line 822
    sget-object v8, Lorg/jf/dexlib2/Opcode;->AGET:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v8, :cond_55

    sget-object v8, Lorg/jf/dexlib2/Opcode;->AGET_WIDE:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v8, :cond_55

    sget-object v8, Lorg/jf/dexlib2/Opcode;->AGET_OBJECT:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v8, :cond_55

    sget-object v8, Lorg/jf/dexlib2/Opcode;->AGET_BOOLEAN:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v8, :cond_55

    sget-object v8, Lorg/jf/dexlib2/Opcode;->AGET_BYTE:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v8, :cond_55

    sget-object v8, Lorg/jf/dexlib2/Opcode;->AGET_CHAR:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v8, :cond_55

    sget-object v8, Lorg/jf/dexlib2/Opcode;->AGET_SHORT:Lorg/jf/dexlib2/Opcode;

    if-ne v0, v8, :cond_49

    goto/16 :goto_25

    .line 843
    :cond_49
    sget-object v8, Lorg/jf/dexlib2/Opcode;->APUT:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v8, :cond_51

    sget-object v8, Lorg/jf/dexlib2/Opcode;->APUT_WIDE:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v8, :cond_51

    sget-object v8, Lorg/jf/dexlib2/Opcode;->APUT_OBJECT:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v8, :cond_51

    sget-object v8, Lorg/jf/dexlib2/Opcode;->APUT_BOOLEAN:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v8, :cond_51

    sget-object v8, Lorg/jf/dexlib2/Opcode;->APUT_BYTE:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v8, :cond_51

    sget-object v8, Lorg/jf/dexlib2/Opcode;->APUT_CHAR:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v8, :cond_51

    sget-object v8, Lorg/jf/dexlib2/Opcode;->APUT_SHORT:Lorg/jf/dexlib2/Opcode;

    if-ne v0, v8, :cond_4a

    goto/16 :goto_22

    .line 861
    :cond_4a
    invoke-virtual {p0, v7}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v3

    invoke-virtual {p0, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    .line 862
    invoke-static {v3}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v4

    invoke-static {p1}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v7

    .line 863
    invoke-static {v3}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v3

    if-eqz v3, :cond_50

    invoke-static {p1}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result p1

    if-nez p1, :cond_4b

    goto/16 :goto_21

    .line 864
    :cond_4b
    sget-object p1, Lcn/mhook/analyze/DexAnalyzer$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-virtual {v0}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result v3

    aget p1, p1, v3

    packed-switch p1, :pswitch_data_5

    return v2

    :pswitch_30
    and-int/lit8 p1, v7, 0x1f

    ushr-int p1, v4, p1

    int-to-long v3, p1

    .line 875
    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    :pswitch_31
    and-int/lit8 p1, v7, 0x1f

    shr-int p1, v4, p1

    int-to-long v3, p1

    .line 874
    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    :pswitch_32
    and-int/lit8 p1, v7, 0x1f

    shl-int p1, v4, p1

    int-to-long v3, p1

    .line 873
    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    :pswitch_33
    xor-int p1, v4, v7

    int-to-long v3, p1

    .line 872
    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    :pswitch_34
    or-int p1, v4, v7

    int-to-long v3, p1

    .line 871
    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    :pswitch_35
    and-int p1, v4, v7

    int-to-long v3, p1

    .line 870
    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    :pswitch_36
    if-nez v7, :cond_4c

    .line 869
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    goto :goto_1e

    :cond_4c
    rem-int/2addr v4, v7

    int-to-long v3, v4

    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    :goto_1e
    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    :pswitch_37
    if-nez v7, :cond_4d

    .line 868
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    goto :goto_1f

    :cond_4d
    div-int/2addr v4, v7

    int-to-long v3, v4

    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    :goto_1f
    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    :pswitch_38
    mul-int/2addr v4, v7

    int-to-long v3, v4

    .line 867
    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    :pswitch_39
    sub-int/2addr v4, v7

    int-to-long v3, v4

    .line 866
    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    :pswitch_3a
    add-int/2addr v4, v7

    int-to-long v3, v4

    .line 865
    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    :pswitch_3b
    int-to-long v3, v4

    int-to-long v7, v7

    .line 881
    sget-object p1, Lcn/mhook/analyze/DexAnalyzer$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-virtual {v0}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result v0

    aget p1, p1, v0

    const-wide/16 v9, 0x3f

    packed-switch p1, :pswitch_data_6

    goto :goto_20

    .line 893
    :pswitch_3c
    invoke-static {v3, v4, v7, v8}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    int-to-long v5, p1

    goto :goto_20

    :pswitch_3d
    and-long v5, v7, v9

    long-to-int p1, v5

    ushr-long v5, v3, p1

    goto :goto_20

    :pswitch_3e
    and-long v5, v7, v9

    long-to-int p1, v5

    shr-long v5, v3, p1

    goto :goto_20

    :pswitch_3f
    and-long v5, v7, v9

    long-to-int p1, v5

    shl-long v5, v3, p1

    goto :goto_20

    :pswitch_40
    xor-long v5, v3, v7

    goto :goto_20

    :pswitch_41
    or-long v5, v3, v7

    goto :goto_20

    :pswitch_42
    and-long v5, v3, v7

    goto :goto_20

    :pswitch_43
    cmp-long p1, v7, v5

    if-nez p1, :cond_4e

    .line 886
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    :cond_4e
    rem-long v5, v3, v7

    goto :goto_20

    :pswitch_44
    cmp-long p1, v7, v5

    if-nez p1, :cond_4f

    .line 885
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    :cond_4f
    div-long v5, v3, v7

    goto :goto_20

    :pswitch_45
    mul-long v5, v3, v7

    goto :goto_20

    :pswitch_46
    sub-long v5, v3, v7

    goto :goto_20

    :pswitch_47
    add-long v5, v3, v7

    .line 897
    :goto_20
    :pswitch_48
    invoke-static {v5, v6}, Lcn/mhook/analyze/DexAnalyzer$Val;->LONG(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    add-int/2addr v1, v2

    invoke-static {v5, v6}, Lcn/mhook/analyze/DexAnalyzer$Val;->LONG(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 863
    :cond_50
    :goto_21
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 845
    :cond_51
    :goto_22
    invoke-virtual {p0, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    .line 846
    invoke-virtual {p0, v7}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    .line 847
    invoke-virtual {p0, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p0

    if-eqz v1, :cond_53

    .line 848
    iget-object p1, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_53

    .line 849
    iget-object p1, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    .line 850
    invoke-static {p0}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v1

    if-eqz v1, :cond_54

    invoke-static {p0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v1

    if-ltz v1, :cond_54

    invoke-static {p0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_54

    .line 851
    invoke-static {p0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result p0

    if-eqz v0, :cond_52

    goto :goto_23

    :cond_52
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    :goto_23
    invoke-interface {p1, p0, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_24

    :cond_53
    if-eqz v1, :cond_54

    .line 853
    iget-object p1, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_54

    .line 854
    iget-object p1, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p1, [B

    .line 855
    invoke-static {p0}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v1

    if-eqz v1, :cond_54

    invoke-static {p0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v1

    if-ltz v1, :cond_54

    invoke-static {p0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v1

    array-length v3, p1

    if-ge v1, v3, :cond_54

    if-eqz v0, :cond_54

    iget-object v1, v0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v3, "int"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_54

    .line 856
    invoke-static {p0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result p0

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v0

    int-to-byte v0, v0

    aput-byte v0, p1, p0

    :cond_54
    :goto_24
    return v2

    .line 824
    :cond_55
    :goto_25
    invoke-virtual {p0, v7}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    .line 825
    invoke-virtual {p0, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    if-eqz v0, :cond_57

    .line 826
    iget-object v5, v0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_57

    .line 827
    iget-object v0, v0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v0, [B

    .line 828
    invoke-static {p1}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v3

    if-eqz v3, :cond_56

    invoke-static {p1}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v3

    if-ltz v3, :cond_56

    invoke-static {p1}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v3

    array-length v4, v0

    if-ge v3, v4, :cond_56

    .line 829
    invoke-static {p1}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result p1

    aget-byte p1, v0, p1

    int-to-long v3, p1

    invoke-static {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    goto :goto_26

    .line 830
    :cond_56
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    :goto_26
    return v2

    :cond_57
    if-eqz v0, :cond_5a

    .line 833
    iget-object v3, v0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5a

    .line 834
    iget-object v0, v0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    .line 835
    invoke-static {p1}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v3

    if-eqz v3, :cond_59

    invoke-static {p1}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v3

    if-ltz v3, :cond_59

    invoke-static {p1}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_59

    .line 836
    invoke-static {p1}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result p1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/mhook/analyze/DexAnalyzer$Val;

    if-eqz p1, :cond_58

    goto :goto_27

    .line 837
    :cond_58
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    :goto_27
    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    goto :goto_28

    .line 838
    :cond_59
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    :goto_28
    return v2

    .line 841
    :cond_5a
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    return v2

    .line 903
    :cond_5b
    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;

    if-nez v1, :cond_64

    instance-of v1, p1, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;

    if-eqz v1, :cond_5c

    goto/16 :goto_2e

    .line 912
    :cond_5c
    sget-object v1, Lorg/jf/dexlib2/Opcode;->FILL_ARRAY_DATA:Lorg/jf/dexlib2/Opcode;

    if-ne v0, v1, :cond_63

    .line 913
    iget v0, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->pArr:I

    iget-object v1, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->arr:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_5d

    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->arr:Ljava/util/List;

    iget v1, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->pArr:I

    add-int/lit8 v5, v1, 0x1

    iput v5, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->pArr:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;

    goto :goto_29

    :cond_5d
    const/4 v0, 0x0

    :goto_29
    if-eqz v0, :cond_62

    .line 915
    check-cast p1, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result p1

    .line 916
    invoke-virtual {p0, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    .line 917
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;->getArrayElements()Ljava/util/List;

    move-result-object v5

    if-eqz v1, :cond_5e

    .line 918
    iget-object v6, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5e

    .line 919
    iget-object p0, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    .line 920
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    :goto_2a
    if-ge v7, p1, :cond_62

    .line 921
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v0

    invoke-interface {p0, v7, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v7, v7, 0x1

    goto :goto_2a

    :cond_5e
    if-eqz v1, :cond_5f

    .line 922
    iget-object v6, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5f

    .line 923
    iget-object p0, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p0, [B

    array-length p0, p0

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    :goto_2b
    if-ge v7, p0, :cond_62

    .line 924
    iget-object p1, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p1, [B

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->byteValue()B

    move-result v0

    aput-byte v0, p1, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_2b

    .line 925
    :cond_5f
    invoke-interface {v0}, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;->getElementWidth()I

    move-result v1

    if-ne v1, v2, :cond_60

    .line 926
    new-instance v1, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-static {v0}, Lcn/mhook/analyze/DexAnalyzer;->arrayPayloadData(Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;)[B

    move-result-object v0

    invoke-direct {v1, v3, v0}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, p1, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    goto :goto_2d

    .line 928
    :cond_60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 929
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_61

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    int-to-long v5, v3

    invoke-static {v5, v6}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2c

    .line 930
    :cond_61
    new-instance v1, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-direct {v1, v4, v0}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, p1, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    :cond_62
    :goto_2d
    return v2

    :cond_63
    return v7

    .line 904
    :cond_64
    :goto_2e
    sget-object v1, Lorg/jf/dexlib2/Opcode;->FILLED_NEW_ARRAY:Lorg/jf/dexlib2/Opcode;

    if-eq v0, v1, :cond_66

    sget-object v1, Lorg/jf/dexlib2/Opcode;->FILLED_NEW_ARRAY_RANGE:Lorg/jf/dexlib2/Opcode;

    if-ne v0, v1, :cond_65

    goto :goto_2f

    :cond_65
    return v7

    .line 905
    :cond_66
    :goto_2f
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 906
    invoke-static {p1}, Lcn/mhook/analyze/DexAnalyzer;->argRegs(Lorg/jf/dexlib2/iface/instruction/Instruction;)[I

    move-result-object p1

    array-length v1, p1

    :goto_30
    if-ge v7, v1, :cond_67

    aget v3, p1, v7

    invoke-virtual {p0, v3}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_30

    .line 907
    :cond_67
    new-instance p1, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-direct {p1, v4, v0}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    :cond_68
    :goto_31
    return v2

    :pswitch_data_0
    .packed-switch 0xd
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x17
        :pswitch_14
        :pswitch_14
        :pswitch_14
        :pswitch_14
        :pswitch_14
        :pswitch_14
        :pswitch_14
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
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x17
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x2a
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x35
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x3d
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0x3d
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_48
        :pswitch_48
        :pswitch_48
        :pswitch_48
    .end packed-switch
.end method

.method static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 169
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    .line 170
    new-array v1, v1, [B

    .line 172
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 173
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method static refOf(Lorg/jf/dexlib2/iface/instruction/Instruction;)Lorg/jf/dexlib2/iface/reference/Reference;
    .locals 1

    .line 454
    instance-of v0, p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;

    if-eqz v0, :cond_0

    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p0

    return-object p0

    .line 455
    :cond_0
    check-cast p0, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object p0

    return-object p0
.end method

.method static resolveClassName(Lcn/mhook/analyze/DexAnalyzer$HookReg;[ILcn/mhook/analyze/DexAnalyzer$Sim;I)V
    .locals 1

    .line 1266
    array-length v0, p1

    if-gt v0, p3, :cond_0

    goto :goto_0

    .line 1267
    :cond_0
    aget p1, p1, p3

    invoke-virtual {p2, p1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 1269
    :cond_1
    iget-object p2, p1, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string/jumbo p3, "str"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    iget-object p1, p1, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcn/mhook/analyze/DexAnalyzer;->toDot(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/analyze/DexAnalyzer$HookReg;->className:Ljava/lang/String;

    return-void

    .line 1270
    :cond_2
    iget-object p2, p1, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string p3, "cls"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    iget-object p1, p1, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcn/mhook/analyze/DexAnalyzer;->toDot(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/analyze/DexAnalyzer$HookReg;->className:Ljava/lang/String;

    return-void

    .line 1271
    :cond_3
    iget-object p2, p1, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string p3, "class"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    iget-object p1, p1, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcn/mhook/analyze/DexAnalyzer;->toDot(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/analyze/DexAnalyzer$HookReg;->className:Ljava/lang/String;

    return-void

    .line 1272
    :cond_4
    iget-object p2, p1, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string p3, "obj"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    iget-object p1, p1, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcn/mhook/analyze/DexAnalyzer;->toDot(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/analyze/DexAnalyzer$HookReg;->className:Ljava/lang/String;

    :cond_5
    :goto_0
    return-void
.end method

.method static resultToType(Lcn/mhook/analyze/DexAnalyzer$Val;)[Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 1378
    :cond_0
    iget-object v1, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v2, "boxed"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v6, 0x4

    goto :goto_0

    :sswitch_1
    const-string v2, "long"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v6, 0x3

    goto :goto_0

    :sswitch_2
    const-string/jumbo v2, "str"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    move v6, v3

    goto :goto_0

    :sswitch_3
    const-string v2, "int"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    move v6, v4

    goto :goto_0

    :sswitch_4
    const-string v2, "constret"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_0

    :cond_5
    move v6, v5

    .line 1391
    :goto_0
    const-string v1, "I"

    const-string v2, "J"

    packed-switch v6, :pswitch_data_0

    return-object v0

    .line 1383
    :pswitch_0
    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p0, [Ljava/lang/Object;

    .line 1384
    aget-object v6, p0, v4

    if-nez v6, :cond_6

    return-object v0

    .line 1386
    :cond_6
    aget-object v0, p0, v5

    const-string v7, "Z"

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    new-array p0, v3, [Ljava/lang/String;

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_7

    const-string/jumbo v0, "true"

    goto :goto_1

    :cond_7
    const-string v0, "false"

    :goto_1
    aput-object v0, p0, v5

    aput-object v7, p0, v4

    return-object p0

    .line 1387
    :cond_8
    aget-object p0, p0, v5

    invoke-virtual {p0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    new-array p0, v3, [Ljava/lang/String;

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p0, v5

    aput-object v2, p0, v4

    return-object p0

    .line 1388
    :cond_9
    new-array p0, v3, [Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p0, v5

    aput-object v1, p0, v4

    return-object p0

    .line 1380
    :pswitch_1
    new-array v0, v3, [Ljava/lang/String;

    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    aput-object p0, v0, v5

    aput-object v2, v0, v4

    return-object v0

    .line 1381
    :pswitch_2
    iget-object v1, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    if-eqz v1, :cond_a

    new-array v0, v3, [Ljava/lang/String;

    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    aput-object p0, v0, v5

    const-string p0, "java.lang.String"

    aput-object p0, v0, v4

    :cond_a
    return-object v0

    .line 1379
    :pswitch_3
    new-array v0, v3, [Ljava/lang/String;

    invoke-static {p0}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    aput-object p0, v0, v5

    aput-object v1, v0, v4

    return-object v0

    .line 1390
    :pswitch_4
    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p0, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-static {p0}, Lcn/mhook/analyze/DexAnalyzer;->resultToType(Lcn/mhook/analyze/DexAnalyzer$Val;)[Ljava/lang/String;

    move-result-object p0

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x21d7dda2 -> :sswitch_4
        0x197ef -> :sswitch_3
        0x1be31 -> :sswitch_2
        0x32c67c -> :sswitch_1
        0x59943aa -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static scanAll(Lcn/mhook/analyze/DexAnalyzer$State;)V
    .locals 5

    .line 1031
    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$State;->classes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jf/dexlib2/iface/ClassDef;

    .line 1032
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/ClassDef;->getMethods()Ljava/lang/Iterable;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/Method;

    .line 1033
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/Method;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_0

    .line 1034
    :cond_1
    invoke-static {p0, v1, v3}, Lcn/mhook/analyze/DexAnalyzer;->scanMethod(Lcn/mhook/analyze/DexAnalyzer$State;Lorg/jf/dexlib2/iface/ClassDef;Lorg/jf/dexlib2/iface/Method;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method static scanMethod(Lcn/mhook/analyze/DexAnalyzer$State;Lorg/jf/dexlib2/iface/ClassDef;Lorg/jf/dexlib2/iface/Method;)V
    .locals 21

    move-object/from16 v0, p0

    .line 1040
    invoke-interface/range {p2 .. p2}, Lorg/jf/dexlib2/iface/Method;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v1

    .line 1041
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v2

    .line 1042
    new-instance v3, Lcn/mhook/analyze/DexAnalyzer$Sim;

    invoke-direct {v3, v0, v2}, Lcn/mhook/analyze/DexAnalyzer$Sim;-><init>(Lcn/mhook/analyze/DexAnalyzer$State;I)V

    .line 1043
    invoke-static {v1, v3}, Lcn/mhook/analyze/DexAnalyzer;->collectPayloads(Lorg/jf/dexlib2/iface/MethodImplementation;Lcn/mhook/analyze/DexAnalyzer$Sim;)V

    .line 1045
    new-instance v4, Ljava/util/ArrayList;

    invoke-interface/range {p2 .. p2}, Lorg/jf/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1046
    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->countParamRegs(Ljava/util/List;)I

    move-result v5

    sub-int/2addr v2, v5

    .line 1048
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, "J"

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jf/dexlib2/iface/MethodParameter;

    .line 1049
    new-instance v9, Lcn/mhook/analyze/DexAnalyzer$Val;

    const-string v10, "param"

    invoke-interface {v5}, Lorg/jf/dexlib2/iface/MethodParameter;->getType()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v10, v11}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v3, v2, v9}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    .line 1050
    invoke-interface {v5}, Lorg/jf/dexlib2/iface/MethodParameter;->getType()Ljava/lang/String;

    move-result-object v5

    .line 1051
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const-string v10, "D"

    if-nez v9, :cond_0

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    :cond_0
    add-int/lit8 v9, v2, 0x1

    invoke-virtual {v3, v2}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v11

    invoke-virtual {v3, v9, v11}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    .line 1052
    :cond_1
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_1

    :cond_2
    const/4 v7, 0x1

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v7, 0x2

    :goto_2
    add-int/2addr v2, v7

    goto :goto_0

    .line 1055
    :cond_4
    invoke-interface/range {p1 .. p1}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v2

    .line 1058
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v4, 0x0

    move-object v5, v4

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_52

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 1059
    invoke-interface {v9}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v10

    .line 1060
    instance-of v11, v9, Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;

    if-nez v11, :cond_51

    instance-of v11, v9, Lorg/jf/dexlib2/iface/instruction/SwitchPayload;

    if-eqz v11, :cond_5

    goto/16 :goto_2a

    .line 1063
    :cond_5
    instance-of v11, v9, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;

    const-string v12, "pkgname"

    if-eqz v11, :cond_6

    sget-object v11, Lorg/jf/dexlib2/Opcode;->IGET_OBJECT:Lorg/jf/dexlib2/Opcode;

    if-ne v10, v11, :cond_6

    .line 1064
    move-object v11, v9

    check-cast v11, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;

    .line 1065
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v13

    .line 1066
    instance-of v14, v13, Lorg/jf/dexlib2/iface/reference/FieldReference;

    if-eqz v14, :cond_6

    .line 1067
    check-cast v13, Lorg/jf/dexlib2/iface/reference/FieldReference;

    .line 1068
    invoke-interface {v13}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getName()Ljava/lang/String;

    move-result-object v14

    const-string v15, "packageName"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_6

    .line 1069
    invoke-interface {v13}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v13

    const-string v14, "Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_6

    .line 1070
    invoke-interface {v11}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction22c;->getRegisterA()I

    move-result v9

    new-instance v10, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-direct {v10, v12, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v3, v9, v10}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    goto/16 :goto_2a

    .line 1076
    :cond_6
    invoke-static {v3, v9}, Lcn/mhook/analyze/DexAnalyzer;->pureOp(Lcn/mhook/analyze/DexAnalyzer$Sim;Lorg/jf/dexlib2/iface/instruction/Instruction;)Z

    move-result v11

    if-eqz v11, :cond_7

    goto/16 :goto_2a

    .line 1078
    :cond_7
    sget-object v11, Lorg/jf/dexlib2/Opcode;->RETURN:Lorg/jf/dexlib2/Opcode;

    const-string v13, "null"

    const-string/jumbo v14, "unknown"

    if-eq v10, v11, :cond_8

    sget-object v11, Lorg/jf/dexlib2/Opcode;->RETURN_OBJECT:Lorg/jf/dexlib2/Opcode;

    if-eq v10, v11, :cond_8

    sget-object v11, Lorg/jf/dexlib2/Opcode;->RETURN_WIDE:Lorg/jf/dexlib2/Opcode;

    if-ne v10, v11, :cond_9

    .line 1079
    :cond_8
    invoke-interface/range {p2 .. p2}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "replaceHookedMethod"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_9

    .line 1080
    check-cast v9, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11x;

    .line 1081
    invoke-interface {v9}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction11x;->getRegisterA()I

    move-result v9

    invoke-virtual {v3, v9}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v9

    if-eqz v9, :cond_51

    .line 1082
    iget-object v10, v9, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v10, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_51

    iget-object v10, v9, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v10, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_51

    .line 1083
    iget-object v10, v0, Lcn/mhook/analyze/DexAnalyzer$State;->classSetResults:Ljava/util/Map;

    new-instance v11, Lcn/mhook/analyze/DexAnalyzer$$ExternalSyntheticLambda1;

    invoke-direct {v11}, Lcn/mhook/analyze/DexAnalyzer$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v10, v2, v11}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    invoke-interface {v10, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2a

    .line 1088
    :cond_9
    instance-of v10, v9, Lorg/jf/dexlib2/iface/instruction/formats/Instruction35c;

    if-nez v10, :cond_a

    instance-of v10, v9, Lorg/jf/dexlib2/iface/instruction/formats/Instruction3rc;

    if-nez v10, :cond_a

    goto/16 :goto_2a

    .line 1089
    :cond_a
    invoke-static {v9}, Lcn/mhook/analyze/DexAnalyzer;->argRegs(Lorg/jf/dexlib2/iface/instruction/Instruction;)[I

    move-result-object v10

    .line 1090
    invoke-static {v9}, Lcn/mhook/analyze/DexAnalyzer;->refOf(Lorg/jf/dexlib2/iface/instruction/Instruction;)Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v9

    .line 1091
    instance-of v11, v9, Lorg/jf/dexlib2/iface/reference/MethodReference;

    if-nez v11, :cond_b

    goto/16 :goto_2a

    .line 1092
    :cond_b
    check-cast v9, Lorg/jf/dexlib2/iface/reference/MethodReference;

    .line 1093
    invoke-interface {v9}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v11

    .line 1094
    invoke-interface {v9}, Lorg/jf/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x1

    .line 1097
    const-string v8, "Ljava/lang/String;"

    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    const-string/jumbo v4, "str"

    if-eqz v17, :cond_f

    const/16 v17, 0x0

    const-string v7, "equals"

    invoke-virtual {v15, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_10

    .line 1098
    array-length v7, v10

    const/4 v8, 0x2

    if-lt v7, v8, :cond_e

    .line 1099
    aget v7, v10, v17

    invoke-virtual {v3, v7}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v7

    aget v9, v10, v16

    invoke-virtual {v3, v9}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v9

    if-eqz v7, :cond_c

    .line 1101
    iget-object v10, v7, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_c

    if-eqz v9, :cond_c

    iget-object v10, v9, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_c

    iget-object v4, v7, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    goto :goto_4

    :cond_c
    if-eqz v9, :cond_d

    .line 1102
    iget-object v10, v9, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    if-eqz v7, :cond_d

    iget-object v4, v7, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    iget-object v4, v9, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    goto :goto_4

    :cond_d
    const/4 v4, 0x0

    :goto_4
    if-eqz v4, :cond_e

    .line 1103
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_e

    .line 1104
    iget-object v5, v0, Lcn/mhook/analyze/DexAnalyzer$State;->classPkgChecks:Ljava/util/Map;

    new-instance v7, Lcn/mhook/analyze/DexAnalyzer$$ExternalSyntheticLambda2;

    invoke-direct {v7}, Lcn/mhook/analyze/DexAnalyzer$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v5, v2, v7}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object v5, v4

    :cond_e
    const/4 v4, 0x0

    .line 1108
    invoke-virtual {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    goto/16 :goto_3

    :cond_f
    const/16 v17, 0x0

    :cond_10
    const/16 v18, 0x2

    .line 1113
    const-string v7, "Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;"

    invoke-virtual {v11, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_14

    const-string/jumbo v7, "setResult"

    .line 1114
    invoke-virtual {v15, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_11

    const-string/jumbo v7, "setResultWithoutChecking"

    invoke-virtual {v15, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_14

    .line 1115
    :cond_11
    array-length v4, v10

    move/from16 v7, v16

    if-le v4, v7, :cond_12

    aget v4, v10, v7

    invoke-virtual {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v4

    goto :goto_5

    :cond_12
    const/4 v4, 0x0

    :goto_5
    if-eqz v4, :cond_13

    .line 1116
    iget-object v7, v4, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v7, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_13

    iget-object v7, v4, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v7, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_13

    .line 1117
    iget-object v7, v0, Lcn/mhook/analyze/DexAnalyzer$State;->classSetResults:Ljava/util/Map;

    new-instance v8, Lcn/mhook/analyze/DexAnalyzer$$ExternalSyntheticLambda3;

    invoke-direct {v8}, Lcn/mhook/analyze/DexAnalyzer$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v7, v2, v8}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_13
    const/4 v4, 0x0

    .line 1119
    invoke-virtual {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    move-object/from16 v19, v1

    :goto_6
    const/4 v14, 0x1

    goto/16 :goto_2b

    .line 1124
    :cond_14
    const-string v7, "Lde/robv/android/xposed/"

    invoke-virtual {v11, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    const-string v12, "<init>"

    if-eqz v7, :cond_2e

    .line 1125
    const-string v7, "findAndHookMethod"

    invoke-virtual {v15, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v8, "findAndHookConstructor"

    const-string v11, "constret"

    const-string v13, "hookAllMethods"

    move-object/from16 v19, v1

    const-string v1, "hookAllConstructors"

    if-nez v7, :cond_1c

    invoke-virtual {v15, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1c

    .line 1126
    invoke-virtual {v15, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1c

    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_15

    goto :goto_9

    .line 1174
    :cond_15
    const-string v1, "findClass"

    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 1175
    array-length v1, v10

    if-lez v1, :cond_16

    aget v1, v10, v17

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    goto :goto_7

    :cond_16
    const/4 v1, 0x0

    :goto_7
    if-eqz v1, :cond_17

    .line 1176
    iget-object v7, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17

    iget-object v1, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->CLS(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    goto/16 :goto_17

    .line 1177
    :cond_17
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    goto/16 :goto_17

    .line 1180
    :cond_18
    const-string v1, "returnConstant"

    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 1181
    array-length v1, v10

    if-lez v1, :cond_19

    aget v1, v10, v17

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    goto :goto_8

    :cond_19
    const/4 v1, 0x0

    :goto_8
    if-eqz v1, :cond_1a

    .line 1182
    iget-object v4, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v4, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1a

    new-instance v4, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-direct {v4, v11, v1}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    goto/16 :goto_17

    .line 1183
    :cond_1a
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    goto/16 :goto_17

    :cond_1b
    const/4 v4, 0x0

    .line 1186
    invoke-virtual {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    goto/16 :goto_6

    .line 1127
    :cond_1c
    :goto_9
    invoke-virtual {v15, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1e

    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1d

    goto :goto_a

    :cond_1d
    move/from16 v7, v17

    goto :goto_b

    :cond_1e
    :goto_a
    const/4 v7, 0x1

    .line 1128
    :goto_b
    invoke-static {v9}, Lcn/mhook/analyze/DexAnalyzer;->isStringForm(Lorg/jf/dexlib2/iface/reference/MethodReference;)Z

    move-result v8

    .line 1129
    new-instance v9, Lcn/mhook/analyze/DexAnalyzer$HookReg;

    invoke-direct {v9}, Lcn/mhook/analyze/DexAnalyzer$HookReg;-><init>()V

    .line 1130
    iput-object v2, v9, Lcn/mhook/analyze/DexAnalyzer$HookReg;->sourceClass:Ljava/lang/String;

    .line 1131
    invoke-interface/range {p2 .. p2}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v14

    iput-object v14, v9, Lcn/mhook/analyze/DexAnalyzer$HookReg;->sourceMethod:Ljava/lang/String;

    .line 1132
    iput-object v5, v9, Lcn/mhook/analyze/DexAnalyzer$HookReg;->pkg:Ljava/lang/String;

    if-eqz v7, :cond_1f

    .line 1134
    iput-object v12, v9, Lcn/mhook/analyze/DexAnalyzer$HookReg;->methodName:Ljava/lang/String;

    move/from16 v12, v17

    .line 1135
    invoke-static {v9, v10, v3, v12}, Lcn/mhook/analyze/DexAnalyzer;->resolveClassName(Lcn/mhook/analyze/DexAnalyzer$HookReg;[ILcn/mhook/analyze/DexAnalyzer$Sim;I)V

    goto :goto_e

    :cond_1f
    move/from16 v12, v17

    .line 1136
    invoke-virtual {v15, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_22

    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_20

    goto :goto_d

    .line 1143
    :cond_20
    invoke-static {v9, v10, v3, v12}, Lcn/mhook/analyze/DexAnalyzer;->resolveClassName(Lcn/mhook/analyze/DexAnalyzer$HookReg;[ILcn/mhook/analyze/DexAnalyzer$Sim;I)V

    if-eqz v8, :cond_21

    move/from16 v12, v18

    goto :goto_c

    :cond_21
    const/4 v12, 0x1

    .line 1145
    :goto_c
    array-length v14, v10

    if-le v14, v12, :cond_23

    .line 1146
    aget v12, v10, v12

    invoke-virtual {v3, v12}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v12

    if-eqz v12, :cond_23

    .line 1147
    iget-object v14, v12, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_23

    iget-object v4, v12, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iput-object v4, v9, Lcn/mhook/analyze/DexAnalyzer$HookReg;->methodName:Ljava/lang/String;

    goto :goto_e

    .line 1137
    :cond_22
    :goto_d
    invoke-static {v9, v10, v3, v12}, Lcn/mhook/analyze/DexAnalyzer;->resolveClassName(Lcn/mhook/analyze/DexAnalyzer$HookReg;[ILcn/mhook/analyze/DexAnalyzer$Sim;I)V

    .line 1138
    array-length v12, v10

    const/4 v14, 0x1

    if-le v12, v14, :cond_23

    .line 1139
    aget v12, v10, v14

    invoke-virtual {v3, v12}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v12

    if-eqz v12, :cond_23

    .line 1140
    iget-object v14, v12, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_23

    iget-object v4, v12, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iput-object v4, v9, Lcn/mhook/analyze/DexAnalyzer$HookReg;->methodName:Ljava/lang/String;

    :cond_23
    :goto_e
    if-eqz v7, :cond_24

    if-eqz v8, :cond_26

    :goto_f
    const/4 v8, 0x3

    goto :goto_11

    .line 1150
    :cond_24
    invoke-virtual {v15, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_26

    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_25

    goto :goto_10

    :cond_25
    if-eqz v8, :cond_26

    goto :goto_f

    :cond_26
    :goto_10
    move/from16 v8, v18

    .line 1151
    :goto_11
    array-length v1, v10

    if-ge v8, v1, :cond_2d

    const/16 v1, 0x8

    if-ge v8, v1, :cond_2d

    .line 1152
    aget v1, v10, v8

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    if-nez v1, :cond_27

    goto/16 :goto_13

    .line 1154
    :cond_27
    iget-object v4, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v7, "array"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2a

    .line 1155
    iget-object v1, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_28
    :goto_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1156
    instance-of v7, v4, Lcn/mhook/analyze/DexAnalyzer$Val;

    if-eqz v7, :cond_29

    move-object v12, v4

    check-cast v12, Lcn/mhook/analyze/DexAnalyzer$Val;

    iget-object v13, v12, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v14, "obj"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_29

    .line 1157
    iget-object v4, v12, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    .line 1158
    iget-object v7, v0, Lcn/mhook/analyze/DexAnalyzer$State;->classes:Ljava/util/Map;

    invoke-interface {v7, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_28

    iput-object v4, v9, Lcn/mhook/analyze/DexAnalyzer$HookReg;->anonClass:Ljava/lang/String;

    goto :goto_12

    :cond_29
    if-eqz v7, :cond_28

    .line 1159
    check-cast v4, Lcn/mhook/analyze/DexAnalyzer$Val;

    iget-object v7, v4, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v7, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_28

    .line 1160
    iget-object v4, v4, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v4, Lcn/mhook/analyze/DexAnalyzer$Val;

    iput-object v4, v9, Lcn/mhook/analyze/DexAnalyzer$HookReg;->constret:Lcn/mhook/analyze/DexAnalyzer$Val;

    goto :goto_12

    .line 1163
    :cond_2a
    iget-object v4, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    const-string v7, "obj"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b

    .line 1164
    iget-object v1, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    .line 1165
    iget-object v4, v0, Lcn/mhook/analyze/DexAnalyzer$State;->classes:Ljava/util/Map;

    invoke-interface {v4, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2c

    iput-object v1, v9, Lcn/mhook/analyze/DexAnalyzer$HookReg;->anonClass:Ljava/lang/String;

    goto :goto_13

    .line 1166
    :cond_2b
    iget-object v4, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2c

    .line 1167
    iget-object v1, v1, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast v1, Lcn/mhook/analyze/DexAnalyzer$Val;

    iput-object v1, v9, Lcn/mhook/analyze/DexAnalyzer$HookReg;->constret:Lcn/mhook/analyze/DexAnalyzer$Val;

    :cond_2c
    :goto_13
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_11

    .line 1170
    :cond_2d
    iget-object v1, v0, Lcn/mhook/analyze/DexAnalyzer$State;->regs:Ljava/util/List;

    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x0

    .line 1171
    invoke-virtual {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    goto/16 :goto_6

    :cond_2e
    move-object/from16 v19, v1

    .line 1191
    const-string v1, "Ljava/lang/Boolean;"

    invoke-virtual {v11, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const-string v7, "Z"

    const-string/jumbo v9, "valueOf"

    const-string v13, "boxed"

    if-eqz v4, :cond_32

    invoke-virtual {v15, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_32

    .line 1192
    array-length v1, v10

    if-lez v1, :cond_2f

    const/16 v17, 0x0

    aget v1, v10, v17

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v4

    goto :goto_14

    :cond_2f
    const/4 v4, 0x0

    .line 1193
    :goto_14
    new-instance v1, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v8

    if-eqz v8, :cond_31

    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v4

    if-eqz v4, :cond_30

    const/16 v17, 0x1

    goto :goto_15

    :cond_30
    const/16 v17, 0x0

    :goto_15
    invoke-static/range {v17 .. v17}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    goto :goto_16

    :cond_31
    const/4 v4, 0x0

    :goto_16
    filled-new-array {v7, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-direct {v1, v13, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    :goto_17
    const/4 v4, 0x0

    goto/16 :goto_6

    .line 1196
    :cond_32
    const-string v4, "Ljava/lang/Integer;"

    invoke-virtual {v11, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_35

    invoke-virtual {v15, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_35

    .line 1197
    array-length v1, v10

    if-lez v1, :cond_33

    const/16 v17, 0x0

    aget v1, v10, v17

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v4

    goto :goto_18

    :cond_33
    const/4 v4, 0x0

    .line 1198
    :goto_18
    new-instance v1, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v7

    if-eqz v7, :cond_34

    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_19

    :cond_34
    const/4 v4, 0x0

    :goto_19
    const-string v7, "I"

    filled-new-array {v7, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-direct {v1, v13, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    goto :goto_17

    .line 1201
    :cond_35
    const-string v14, "Ljava/lang/Long;"

    invoke-virtual {v11, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v20

    if-eqz v20, :cond_38

    invoke-virtual {v15, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v20

    if-eqz v20, :cond_38

    .line 1202
    array-length v1, v10

    if-lez v1, :cond_36

    const/16 v17, 0x0

    aget v1, v10, v17

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v4

    goto :goto_1a

    :cond_36
    const/4 v4, 0x0

    .line 1203
    :goto_1a
    new-instance v1, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v7

    if-eqz v7, :cond_37

    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v4

    int-to-long v7, v4

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    goto :goto_1b

    :cond_37
    const/4 v4, 0x0

    :goto_1b
    filled-new-array {v6, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-direct {v1, v13, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    goto :goto_17

    .line 1206
    :cond_38
    invoke-virtual {v11, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3a

    invoke-virtual {v15, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3a

    .line 1207
    array-length v1, v10

    if-lez v1, :cond_39

    const/16 v17, 0x0

    aget v1, v10, v17

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v4

    goto :goto_1c

    :cond_39
    const/4 v4, 0x0

    .line 1208
    :goto_1c
    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->strOfVal(Lcn/mhook/analyze/DexAnalyzer$Val;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    goto/16 :goto_17

    .line 1212
    :cond_3a
    invoke-virtual {v11, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3e

    invoke-virtual {v15, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3e

    .line 1213
    array-length v1, v10

    const/4 v14, 0x1

    if-le v1, v14, :cond_3b

    aget v1, v10, v14

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v4

    goto :goto_1d

    :cond_3b
    const/4 v4, 0x0

    .line 1214
    :goto_1d
    array-length v1, v10

    if-lt v1, v14, :cond_3d

    const/16 v17, 0x0

    aget v1, v10, v17

    new-instance v7, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v8

    if-eqz v8, :cond_3c

    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_1e

    :cond_3c
    const/4 v4, 0x0

    :goto_1e
    const-string v8, "I"

    filled-new-array {v8, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-direct {v7, v13, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v3, v1, v7}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    goto/16 :goto_17

    :cond_3d
    :goto_1f
    const/4 v4, 0x0

    goto/16 :goto_2b

    .line 1217
    :cond_3e
    invoke-virtual {v11, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_41

    invoke-virtual {v15, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_41

    .line 1218
    array-length v1, v10

    const/4 v14, 0x1

    if-le v1, v14, :cond_3f

    aget v1, v10, v14

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v4

    goto :goto_20

    :cond_3f
    const/4 v4, 0x0

    .line 1219
    :goto_20
    array-length v1, v10

    if-lt v1, v14, :cond_3d

    const/16 v17, 0x0

    aget v1, v10, v17

    new-instance v7, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v8

    if-eqz v8, :cond_40

    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v4

    int-to-long v8, v4

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    goto :goto_21

    :cond_40
    const/4 v4, 0x0

    :goto_21
    filled-new-array {v6, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-direct {v7, v13, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v3, v1, v7}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    goto/16 :goto_17

    .line 1222
    :cond_41
    invoke-virtual {v11, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_45

    invoke-virtual {v15, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    .line 1223
    array-length v1, v10

    const/4 v14, 0x1

    if-le v1, v14, :cond_42

    aget v1, v10, v14

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v4

    goto :goto_22

    :cond_42
    const/4 v4, 0x0

    .line 1224
    :goto_22
    array-length v1, v10

    if-lt v1, v14, :cond_3d

    const/16 v17, 0x0

    aget v1, v10, v17

    new-instance v8, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->knownInt(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v9

    if-eqz v9, :cond_44

    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->intVal(Lcn/mhook/analyze/DexAnalyzer$Val;)I

    move-result v4

    if-eqz v4, :cond_43

    const/16 v17, 0x1

    goto :goto_23

    :cond_43
    const/16 v17, 0x0

    :goto_23
    invoke-static/range {v17 .. v17}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    goto :goto_24

    :cond_44
    const/4 v4, 0x0

    :goto_24
    filled-new-array {v7, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-direct {v8, v13, v4}, Lcn/mhook/analyze/DexAnalyzer$Val;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v3, v1, v8}, Lcn/mhook/analyze/DexAnalyzer$Sim;->set(ILcn/mhook/analyze/DexAnalyzer$Val;)V

    goto/16 :goto_17

    .line 1229
    :cond_45
    const-string v1, "Ljava/lang/reflect/Method;"

    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_46

    const-string v1, "getReturnType"

    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_46

    .line 1230
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->SYMC()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    goto/16 :goto_17

    .line 1233
    :cond_46
    const-string v1, "Ljava/lang/Class;"

    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_49

    const-string v1, "getName"

    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_49

    .line 1234
    array-length v1, v10

    if-lez v1, :cond_47

    const/16 v17, 0x0

    aget v1, v10, v17

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v4

    goto :goto_25

    :cond_47
    const/4 v4, 0x0

    .line 1235
    :goto_25
    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->isClassLike(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v1

    if-eqz v1, :cond_48

    const-string v1, ""

    invoke-static {v1}, Lcn/mhook/analyze/DexAnalyzer$Val;->STR(Ljava/lang/String;)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    goto :goto_26

    :cond_48
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    :goto_26
    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    goto/16 :goto_17

    .line 1238
    :cond_49
    const-string v1, "Ljava/lang/Class;"

    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4c

    const-string v1, "isPrimitive"

    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4c

    .line 1239
    array-length v1, v10

    if-lez v1, :cond_4a

    const/16 v17, 0x0

    aget v1, v10, v17

    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v4

    goto :goto_27

    :cond_4a
    const/4 v4, 0x0

    .line 1240
    :goto_27
    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->isClassLike(Lcn/mhook/analyze/DexAnalyzer$Val;)Z

    move-result v1

    if-eqz v1, :cond_4b

    const-wide/16 v7, 0x0

    invoke-static {v7, v8}, Lcn/mhook/analyze/DexAnalyzer$Val;->INT(J)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    goto :goto_28

    :cond_4b
    invoke-static {}, Lcn/mhook/analyze/DexAnalyzer$Val;->UNKNOWN()Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    :goto_28
    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    goto/16 :goto_17

    :cond_4c
    const/16 v17, 0x0

    .line 1245
    iget-object v1, v0, Lcn/mhook/analyze/DexAnalyzer$State;->classes:Ljava/util/Map;

    invoke-interface {v1, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_50

    if-eqz v5, :cond_4d

    .line 1247
    iget-object v1, v0, Lcn/mhook/analyze/DexAnalyzer$State;->classEdges:Ljava/util/Map;

    new-instance v4, Lcn/mhook/analyze/DexAnalyzer$$ExternalSyntheticLambda4;

    invoke-direct {v4}, Lcn/mhook/analyze/DexAnalyzer$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {v1, v11, v4}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1249
    :cond_4d
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1250
    array-length v4, v10

    move/from16 v7, v17

    :goto_29
    if-ge v7, v4, :cond_4e

    aget v8, v10, v7

    invoke-virtual {v3, v8}, Lcn/mhook/analyze/DexAnalyzer$Sim;->get(I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v8

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_29

    .line 1251
    :cond_4e
    array-length v4, v10

    invoke-static {v0, v11, v15, v4}, Lcn/mhook/analyze/DexAnalyzer;->findMethod(Lcn/mhook/analyze/DexAnalyzer$State;Ljava/lang/String;Ljava/lang/String;I)Lorg/jf/dexlib2/iface/Method;

    move-result-object v4

    if-eqz v4, :cond_4f

    .line 1252
    invoke-static {v4}, Lcn/mhook/analyze/DexAnalyzer;->isStatic(Lorg/jf/dexlib2/iface/Method;)Z

    move-result v7

    if-eqz v7, :cond_4f

    const/4 v14, 0x1

    .line 1253
    invoke-static {v0, v4, v1, v14}, Lcn/mhook/analyze/DexAnalyzer;->interpret(Lcn/mhook/analyze/DexAnalyzer$State;Lorg/jf/dexlib2/iface/Method;Ljava/util/List;I)Lcn/mhook/analyze/DexAnalyzer$Val;

    move-result-object v1

    .line 1254
    invoke-virtual {v3, v1}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    goto/16 :goto_1f

    :cond_4f
    const/4 v14, 0x1

    const/4 v4, 0x0

    .line 1256
    invoke-virtual {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    goto :goto_2b

    :cond_50
    const/4 v4, 0x0

    const/4 v14, 0x1

    .line 1261
    invoke-virtual {v3, v4}, Lcn/mhook/analyze/DexAnalyzer$Sim;->setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V

    goto :goto_2b

    :cond_51
    :goto_2a
    move-object/from16 v19, v1

    const/4 v14, 0x1

    const/16 v18, 0x2

    :goto_2b
    move-object/from16 v1, v19

    goto/16 :goto_3

    :cond_52
    return-void
.end method

.method static simpleName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1024
    const-string v0, "L"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    const/16 v0, 0x2f

    .line 1025
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_1

    add-int/2addr v0, v1

    .line 1026
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method static strOfVal(Lcn/mhook/analyze/DexAnalyzer$Val;)Ljava/lang/String;
    .locals 5

    .line 940
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 941
    :cond_0
    iget-object v1, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->kind:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, -0x1

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v2, "boxed"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x4

    goto :goto_0

    :sswitch_1
    const-string v2, "long"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v4, 0x3

    goto :goto_0

    :sswitch_2
    const-string/jumbo v2, "str"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v4, 0x2

    goto :goto_0

    :sswitch_3
    const-string v2, "int"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    move v4, v3

    goto :goto_0

    :sswitch_4
    const-string v2, "constret"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v4, 0x0

    :goto_0
    packed-switch v4, :pswitch_data_0

    return-object v0

    .line 945
    :pswitch_0
    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p0, [Ljava/lang/Object;

    .line 946
    aget-object p0, p0, v3

    .line 947
    instance-of v1, p0, Ljava/lang/Boolean;

    if-eqz v1, :cond_7

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_6

    const-string/jumbo p0, "true"

    return-object p0

    :cond_6
    const-string p0, "false"

    return-object p0

    :cond_7
    if-eqz p0, :cond_8

    .line 948
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_8
    return-object v0

    .line 943
    :pswitch_1
    iget-object v1, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    if-eqz v1, :cond_9

    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_9
    return-object v0

    .line 942
    :pswitch_2
    iget-object v1, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    if-eqz v1, :cond_a

    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_a
    return-object v0

    .line 950
    :pswitch_3
    iget-object p0, p0, Lcn/mhook/analyze/DexAnalyzer$Val;->data:Ljava/lang/Object;

    check-cast p0, Lcn/mhook/analyze/DexAnalyzer$Val;

    invoke-static {p0}, Lcn/mhook/analyze/DexAnalyzer;->strOfVal(Lcn/mhook/analyze/DexAnalyzer$Val;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x21d7dda2 -> :sswitch_4
        0x197ef -> :sswitch_3
        0x1be31 -> :sswitch_2
        0x32c67c -> :sswitch_1
        0x59943aa -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method

.method static toDot(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 1016
    const-string p0, ""

    return-object p0

    .line 1018
    :cond_0
    const-string v0, "L"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    const/16 v0, 0x2f

    const/16 v1, 0x2e

    .line 1019
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
