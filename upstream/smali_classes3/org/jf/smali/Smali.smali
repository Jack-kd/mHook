.class public Lorg/jf/smali/Smali;
.super Ljava/lang/Object;
.source "Smali.java"


# direct methods
.method static synthetic access$000(Ljava/io/File;Lorg/jf/dexlib2/writer/builder/DexBuilder;Lorg/jf/smali/SmaliOptions;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 56
    invoke-static {p0, p1, p2}, Lorg/jf/smali/Smali;->assembleSmaliFile(Ljava/io/File;Lorg/jf/dexlib2/writer/builder/DexBuilder;Lorg/jf/smali/SmaliOptions;)Z

    move-result p0

    return p0
.end method

.method public static assemble(Lorg/jf/smali/SmaliOptions;Ljava/util/List;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/smali/SmaliOptions;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 79
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 80
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 82
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 86
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 87
    invoke-static {v2, v0}, Lorg/jf/smali/Smali;->getSmaliFilesInDir(Ljava/io/File;Ljava/util/Set;)V

    goto :goto_0

    .line 88
    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 89
    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 83
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Cannot find file or directory \""

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 95
    :cond_3
    new-instance p1, Lorg/jf/dexlib2/writer/builder/DexBuilder;

    iget v1, p0, Lorg/jf/smali/SmaliOptions;->apiLevel:I

    invoke-static {v1}, Lorg/jf/dexlib2/Opcodes;->forApi(I)Lorg/jf/dexlib2/Opcodes;

    move-result-object v1

    invoke-direct {p1, v1}, Lorg/jf/dexlib2/writer/builder/DexBuilder;-><init>(Lorg/jf/dexlib2/Opcodes;)V

    .line 97
    iget v1, p0, Lorg/jf/smali/SmaliOptions;->jobs:I

    invoke-static {v1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    .line 98
    invoke-static {}, Lcom/google/common/collect/Lists;->newArrayList()Ljava/util/ArrayList;

    move-result-object v2

    .line 100
    invoke-virtual {v0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    .line 101
    new-instance v4, Lorg/jf/smali/Smali$1;

    invoke-direct {v4, v3, p1, p0}, Lorg/jf/smali/Smali$1;-><init>(Ljava/io/File;Lorg/jf/dexlib2/writer/builder/DexBuilder;Lorg/jf/smali/SmaliOptions;)V

    invoke-interface {v1, v4}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 108
    :cond_4
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    move v3, v2

    :cond_5
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/concurrent/Future;

    .line 112
    :catch_0
    :try_start_0
    invoke-interface {v4}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4
    :try_end_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v4, :cond_5

    move v3, v5

    goto :goto_2

    :catch_1
    move-exception v6

    .line 116
    :try_start_1
    new-instance v7, Ljava/lang/RuntimeException;

    invoke-direct {v7, v6}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v7
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 125
    :cond_6
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    if-eqz v3, :cond_7

    return v2

    .line 131
    :cond_7
    new-instance v0, Lorg/jf/dexlib2/writer/io/FileDataStore;

    new-instance v1, Ljava/io/File;

    iget-object p0, p0, Lorg/jf/smali/SmaliOptions;->outputDexFile:Ljava/lang/String;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/jf/dexlib2/writer/io/FileDataStore;-><init>(Ljava/io/File;)V

    invoke-virtual {p1, v0}, Lorg/jf/dexlib2/writer/builder/DexBuilder;->writeTo(Lorg/jf/dexlib2/writer/io/DexDataStore;)V

    return v5
.end method

.method private static assembleSmaliFile(Ljava/io/File;Lorg/jf/dexlib2/writer/builder/DexBuilder;Lorg/jf/smali/SmaliOptions;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 194
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 195
    :try_start_1
    new-instance v0, Ljava/io/InputStreamReader;

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 197
    new-instance v2, Lorg/jf/smali/smaliFlexLexer;

    iget v3, p2, Lorg/jf/smali/SmaliOptions;->apiLevel:I

    invoke-direct {v2, v0, v3}, Lorg/jf/smali/smaliFlexLexer;-><init>(Ljava/io/Reader;I)V

    .line 198
    move-object v0, v2

    check-cast v0, Lorg/jf/smali/smaliFlexLexer;

    invoke-virtual {v2, p0}, Lorg/jf/smali/smaliFlexLexer;->setSourceFile(Ljava/io/File;)V

    .line 199
    new-instance p0, Lorg/antlr/runtime/CommonTokenStream;

    move-object v0, v2

    check-cast v0, Lorg/antlr/runtime/TokenSource;

    invoke-direct {p0, v0}, Lorg/antlr/runtime/CommonTokenStream;-><init>(Lorg/antlr/runtime/TokenSource;)V

    .line 201
    iget-boolean v0, p2, Lorg/jf/smali/SmaliOptions;->printTokens:Z

    const/4 v3, 0x0

    if-eqz v0, :cond_3

    .line 202
    invoke-virtual {p0}, Lorg/antlr/runtime/CommonTokenStream;->getTokens()Ljava/util/List;

    move v0, v3

    .line 204
    :goto_0
    invoke-virtual {p0}, Lorg/antlr/runtime/CommonTokenStream;->size()I

    move-result v4

    if-ge v0, v4, :cond_2

    .line 205
    invoke-virtual {p0, v0}, Lorg/antlr/runtime/CommonTokenStream;->get(I)Lorg/antlr/runtime/Token;

    move-result-object v4

    .line 206
    invoke-interface {v4}, Lorg/antlr/runtime/Token;->getChannel()I

    move-result v5

    const/16 v6, 0x63

    if-ne v5, v6, :cond_0

    goto :goto_2

    .line 211
    :cond_0
    invoke-interface {v4}, Lorg/antlr/runtime/Token;->getType()I

    move-result v5

    const/4 v6, -0x1

    if-ne v5, v6, :cond_1

    .line 212
    const-string v5, "EOF"

    goto :goto_1

    .line 214
    :cond_1
    sget-object v5, Lorg/jf/smali/smaliParser;->tokenNames:[Ljava/lang/String;

    invoke-interface {v4}, Lorg/antlr/runtime/Token;->getType()I

    move-result v6

    aget-object v5, v5, v6

    .line 216
    :goto_1
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ": "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v4}, Lorg/antlr/runtime/Token;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 219
    :cond_2
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/PrintStream;->flush()V

    .line 222
    :cond_3
    new-instance v0, Lorg/jf/smali/smaliParser;

    invoke-direct {v0, p0}, Lorg/jf/smali/smaliParser;-><init>(Lorg/antlr/runtime/TokenStream;)V

    .line 223
    iget-boolean v4, p2, Lorg/jf/smali/SmaliOptions;->verboseErrors:Z

    invoke-virtual {v0, v4}, Lorg/jf/smali/smaliParser;->setVerboseErrors(Z)V

    .line 224
    iget-boolean v4, p2, Lorg/jf/smali/SmaliOptions;->allowOdexOpcodes:Z

    invoke-virtual {v0, v4}, Lorg/jf/smali/smaliParser;->setAllowOdex(Z)V

    .line 225
    iget v4, p2, Lorg/jf/smali/SmaliOptions;->apiLevel:I

    invoke-virtual {v0, v4}, Lorg/jf/smali/smaliParser;->setApiLevel(I)V

    .line 227
    invoke-virtual {v0}, Lorg/jf/smali/smaliParser;->smali_file()Lorg/jf/smali/smaliParser$smali_file_return;

    move-result-object v4

    .line 229
    invoke-virtual {v0}, Lorg/jf/smali/smaliParser;->getNumberOfSyntaxErrors()I

    move-result v0

    if-gtz v0, :cond_7

    invoke-interface {v2}, Lorg/jf/smali/LexerErrorInterface;->getNumberOfSyntaxErrors()I

    move-result v0

    if-lez v0, :cond_4

    goto :goto_3

    .line 233
    :cond_4
    invoke-virtual {v4}, Lorg/jf/smali/smaliParser$smali_file_return;->getTree()Lorg/antlr/runtime/tree/CommonTree;

    move-result-object v0

    .line 235
    new-instance v2, Lorg/antlr/runtime/tree/CommonTreeNodeStream;

    invoke-direct {v2, v0}, Lorg/antlr/runtime/tree/CommonTreeNodeStream;-><init>(Ljava/lang/Object;)V

    .line 236
    invoke-virtual {v2, p0}, Lorg/antlr/runtime/tree/CommonTreeNodeStream;->setTokenStream(Lorg/antlr/runtime/TokenStream;)V

    .line 238
    iget-boolean p0, p2, Lorg/jf/smali/SmaliOptions;->printTokens:Z

    if-eqz p0, :cond_5

    .line 239
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Lorg/antlr/runtime/tree/CommonTree;->toStringTree()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 242
    :cond_5
    new-instance p0, Lorg/jf/smali/smaliTreeWalker;

    invoke-direct {p0, v2}, Lorg/jf/smali/smaliTreeWalker;-><init>(Lorg/antlr/runtime/tree/TreeNodeStream;)V

    .line 243
    iget v0, p2, Lorg/jf/smali/SmaliOptions;->apiLevel:I

    invoke-virtual {p0, v0}, Lorg/jf/smali/smaliTreeWalker;->setApiLevel(I)V

    .line 245
    iget-boolean p2, p2, Lorg/jf/smali/SmaliOptions;->verboseErrors:Z

    invoke-virtual {p0, p2}, Lorg/jf/smali/smaliTreeWalker;->setVerboseErrors(Z)V

    .line 246
    invoke-virtual {p0, p1}, Lorg/jf/smali/smaliTreeWalker;->setDexBuilder(Lorg/jf/dexlib2/writer/builder/DexBuilder;)V

    .line 247
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->smali_file()Lorg/jf/dexlib2/iface/ClassDef;

    .line 249
    invoke-virtual {p0}, Lorg/jf/smali/smaliTreeWalker;->getNumberOfSyntaxErrors()I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p0, :cond_6

    const/4 v3, 0x1

    .line 252
    :cond_6
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    return v3

    :cond_7
    :goto_3
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    return v3

    :catchall_0
    move-exception p0

    move-object v0, v1

    goto :goto_4

    :catchall_1
    move-exception p0

    :goto_4
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 254
    :cond_8
    throw p0
.end method

.method private static getSmaliFilesInDir(Ljava/io/File;Ljava/util/Set;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/Set<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 178
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 180
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    .line 181
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 182
    invoke-static {v2, p1}, Lorg/jf/smali/Smali;->getSmaliFilesInDir(Ljava/io/File;Ljava/util/Set;)V

    goto :goto_1

    .line 183
    :cond_0
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".smali"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 184
    invoke-interface {p1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static printTokens(Lorg/jf/smali/SmaliOptions;Ljava/util/List;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/smali/SmaliOptions;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 144
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 146
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 147
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 149
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 153
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 154
    invoke-static {v2, v0}, Lorg/jf/smali/Smali;->getSmaliFilesInDir(Ljava/io/File;Ljava/util/Set;)V

    goto :goto_0

    .line 155
    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 156
    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 150
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Cannot find file or directory \""

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 162
    :cond_3
    invoke-virtual {v0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    move v1, v0

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 164
    :try_start_0
    invoke-static {v2, p0}, Lorg/jf/smali/Smali;->printTokensForSingleFile(Ljava/io/File;Lorg/jf/smali/SmaliOptions;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    xor-int/2addr v2, v3

    or-int/2addr v1, v2

    goto :goto_1

    :catch_0
    move-exception p0

    .line 166
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_4
    if-eqz v1, :cond_5

    return v0

    :cond_5
    return v3
.end method

.method private static printTokensForSingleFile(Ljava/io/File;Lorg/jf/smali/SmaliOptions;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 261
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 262
    :try_start_1
    new-instance v0, Ljava/io/InputStreamReader;

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 264
    new-instance v2, Lorg/jf/smali/smaliFlexLexer;

    iget p1, p1, Lorg/jf/smali/SmaliOptions;->apiLevel:I

    invoke-direct {v2, v0, p1}, Lorg/jf/smali/smaliFlexLexer;-><init>(Ljava/io/Reader;I)V

    .line 265
    move-object p1, v2

    check-cast p1, Lorg/jf/smali/smaliFlexLexer;

    invoke-virtual {v2, p0}, Lorg/jf/smali/smaliFlexLexer;->setSourceFile(Ljava/io/File;)V

    .line 266
    new-instance p0, Lorg/antlr/runtime/CommonTokenStream;

    move-object p1, v2

    check-cast p1, Lorg/antlr/runtime/TokenSource;

    invoke-direct {p0, p1}, Lorg/antlr/runtime/CommonTokenStream;-><init>(Lorg/antlr/runtime/TokenSource;)V

    .line 267
    invoke-virtual {p0}, Lorg/antlr/runtime/CommonTokenStream;->fill()V

    const/4 p1, 0x0

    move v0, p1

    .line 269
    :goto_0
    invoke-virtual {p0}, Lorg/antlr/runtime/CommonTokenStream;->size()I

    move-result v3

    if-ge v0, v3, :cond_2

    .line 270
    invoke-virtual {p0, v0}, Lorg/antlr/runtime/CommonTokenStream;->get(I)Lorg/antlr/runtime/Token;

    move-result-object v3

    .line 271
    invoke-interface {v3}, Lorg/antlr/runtime/Token;->getChannel()I

    move-result v4

    const/16 v5, 0x63

    if-ne v4, v5, :cond_0

    goto :goto_2

    .line 276
    :cond_0
    invoke-interface {v3}, Lorg/antlr/runtime/Token;->getType()I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_1

    .line 277
    const-string v4, "EOF"

    goto :goto_1

    .line 279
    :cond_1
    sget-object v4, Lorg/jf/smali/smaliParser;->tokenNames:[Ljava/lang/String;

    invoke-interface {v3}, Lorg/antlr/runtime/Token;->getType()I

    move-result v5

    aget-object v4, v4, v5

    .line 281
    :goto_1
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "(\""

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v3}, Lorg/antlr/runtime/Token;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/jf/util/StringUtils;->escapeString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 283
    :cond_2
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/io/PrintStream;->flush()V

    .line 285
    invoke-interface {v2}, Lorg/jf/smali/LexerErrorInterface;->getNumberOfSyntaxErrors()I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p0, :cond_3

    const/4 p1, 0x1

    .line 288
    :cond_3
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    return p1

    :catchall_0
    move-exception p0

    move-object v0, v1

    goto :goto_3

    :catchall_1
    move-exception p0

    :goto_3
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 290
    :cond_4
    throw p0
.end method
