.class public final Lcom/tamsiree/rxkit/RxShellTool;
.super Ljava/lang/Object;
.source "RxShellTool.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxkit/RxShellTool$CommandResult;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRxShellTool.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RxShellTool.kt\ncom/tamsiree/rxkit/RxShellTool\n+ 2 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n*L\n1#1,175:1\n37#2,2:176\n37#2,2:178\n*E\n*S KotlinDebug\n*F\n+ 1 RxShellTool.kt\ncom/tamsiree/rxkit/RxShellTool\n*L\n48#1,2:176\n74#1,2:178\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\u0013B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J/\u0010\u000b\u001a\u00020\u000c2\u000e\u0010\r\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u000e2\u0006\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\u000f\u001a\u00020\tH\u0007\u00a2\u0006\u0002\u0010\u0010J\u0018\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0011\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0007J \u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0011\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u000f\u001a\u00020\tH\u0007J \u0010\u000b\u001a\u00020\u000c2\u000e\u0010\r\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00122\u0006\u0010\u0008\u001a\u00020\tH\u0007J(\u0010\u000b\u001a\u00020\u000c2\u000e\u0010\r\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00122\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u000f\u001a\u00020\tH\u0007R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0008\u001a\u00020\t8F\u00a2\u0006\u0006\u001a\u0004\u0008\u0008\u0010\n\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/RxShellTool;",
        "",
        "()V",
        "COMMAND_EXIT",
        "",
        "COMMAND_LINE_END",
        "COMMAND_SH",
        "COMMAND_SU",
        "isRoot",
        "",
        "()Z",
        "execCmd",
        "Lcom/tamsiree/rxkit/RxShellTool$CommandResult;",
        "commands",
        "",
        "isNeedResultMsg",
        "([Ljava/lang/String;ZZ)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;",
        "command",
        "",
        "CommandResult",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final COMMAND_EXIT:Ljava/lang/String; = "exit\n"

.field public static final COMMAND_LINE_END:Ljava/lang/String; = "\n"

.field public static final COMMAND_SH:Ljava/lang/String; = "sh"

.field public static final COMMAND_SU:Ljava/lang/String; = "su"

.field public static final INSTANCE:Lcom/tamsiree/rxkit/RxShellTool;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Lcom/tamsiree/rxkit/RxShellTool;

    invoke-direct {v0}, Lcom/tamsiree/rxkit/RxShellTool;-><init>()V

    sput-object v0, Lcom/tamsiree/rxkit/RxShellTool;->INSTANCE:Lcom/tamsiree/rxkit/RxShellTool;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final execCmd(Ljava/lang/String;Z)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "command"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 36
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    invoke-static {v1, p1, v0}, Lcom/tamsiree/rxkit/RxShellTool;->execCmd([Ljava/lang/String;ZZ)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;

    move-result-object p0

    return-object p0
.end method

.method public static final execCmd(Ljava/lang/String;ZZ)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "command"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 61
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    invoke-static {v0, p1, p2}, Lcom/tamsiree/rxkit/RxShellTool;->execCmd([Ljava/lang/String;ZZ)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;

    move-result-object p0

    return-object p0
.end method

.method public static final execCmd(Ljava/util/List;Z)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)",
            "Lcom/tamsiree/rxkit/RxShellTool$CommandResult;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    if-eqz p0, :cond_1

    .line 48
    check-cast p0, Ljava/util/Collection;

    const/4 v0, 0x0

    .line 177
    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p0, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    check-cast p0, [Ljava/lang/String;

    goto :goto_0

    :cond_0
    new-instance p0, Lkotlin/TypeCastException;

    const-string p1, "null cannot be cast to non-null type kotlin.Array<T>"

    invoke-direct {p0, p1}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    const/4 v0, 0x1

    .line 48
    invoke-static {p0, p1, v0}, Lcom/tamsiree/rxkit/RxShellTool;->execCmd([Ljava/lang/String;ZZ)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;

    move-result-object p0

    return-object p0
.end method

.method public static final execCmd(Ljava/util/List;ZZ)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;ZZ)",
            "Lcom/tamsiree/rxkit/RxShellTool$CommandResult;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    if-eqz p0, :cond_1

    .line 74
    check-cast p0, Ljava/util/Collection;

    const/4 v0, 0x0

    .line 179
    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p0, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    check-cast p0, [Ljava/lang/String;

    goto :goto_0

    :cond_0
    new-instance p0, Lkotlin/TypeCastException;

    const-string p1, "null cannot be cast to non-null type kotlin.Array<T>"

    invoke-direct {p0, p1}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    const/4 p0, 0x0

    .line 74
    :goto_0
    invoke-static {p0, p1, p2}, Lcom/tamsiree/rxkit/RxShellTool;->execCmd([Ljava/lang/String;ZZ)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;

    move-result-object p0

    return-object p0
.end method

.method public static final execCmd([Ljava/lang/String;Z)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x4

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Lcom/tamsiree/rxkit/RxShellTool;->execCmd$default([Ljava/lang/String;ZZILjava/lang/Object;)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;

    move-result-object p0

    return-object p0
.end method

.method public static final execCmd([Ljava/lang/String;ZZ)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;
    .locals 8
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-eqz p0, :cond_13

    .line 95
    array-length v2, p0

    if-nez v2, :cond_0

    goto/16 :goto_15

    .line 98
    :cond_0
    move-object v2, v0

    check-cast v2, Ljava/lang/Process;

    .line 99
    move-object v2, v0

    check-cast v2, Ljava/io/BufferedReader;

    .line 101
    move-object v2, v0

    check-cast v2, Ljava/lang/StringBuilder;

    .line 103
    move-object v2, v0

    check-cast v2, Ljava/io/DataOutputStream;

    .line 105
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    if-eqz p1, :cond_1

    const-string p1, "su"

    goto :goto_0

    :cond_1
    const-string p1, "sh"

    :goto_0
    invoke-virtual {v2, p1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_7
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 106
    :try_start_1
    new-instance v2, Ljava/io/DataOutputStream;

    const-string v3, "process"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_6
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 107
    :try_start_2
    array-length v3, p0

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_3

    aget-object v5, p0, v4

    if-nez v5, :cond_2

    goto :goto_2

    .line 111
    :cond_2
    sget-object v6, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    const-string v6, "(this as java.lang.String).getBytes(charset)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/io/DataOutputStream;->write([B)V

    .line 112
    const-string v5, "\n"

    invoke-virtual {v2, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 113
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->flush()V

    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 115
    :cond_3
    const-string p0, "exit\n"

    invoke-virtual {v2, p0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 116
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->flush()V

    .line 117
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    move-result v1

    if-eqz p2, :cond_5

    .line 119
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 120
    :try_start_3
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 121
    :try_start_4
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    check-cast v4, Ljava/io/Reader;

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 122
    :try_start_5
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    check-cast v5, Ljava/io/Reader;

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 123
    :try_start_6
    new-instance v5, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v5}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 124
    :goto_3
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz v6, :cond_4

    .line 125
    iget-object v6, v5, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 127
    :cond_4
    :goto_4
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz v6, :cond_6

    .line 128
    iget-object v6, v5, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception p0

    goto/16 :goto_6

    :catch_0
    move-exception v5

    move-object v7, p1

    move-object p1, p0

    move-object p0, v5

    move-object v5, v4

    move-object v4, v3

    move-object v3, v2

    move v2, v1

    move-object v1, p2

    move-object p2, v7

    goto/16 :goto_b

    :catchall_1
    move-exception p0

    move-object v4, v0

    goto/16 :goto_6

    :catch_1
    move-exception v4

    move-object v5, p1

    move-object p1, p0

    move-object p0, v4

    move-object v4, v3

    move-object v3, v2

    move v2, v1

    move-object v1, p2

    move-object p2, v5

    move-object v5, v0

    goto/16 :goto_b

    :catch_2
    move-exception v3

    move-object v4, p1

    move-object p1, p0

    move-object p0, v3

    move-object v3, v2

    move v2, v1

    move-object v1, p2

    move-object p2, v4

    move-object v4, v0

    move-object v5, v4

    goto/16 :goto_b

    :catch_3
    move-exception p2

    move-object v3, p1

    move-object p1, p0

    move-object p0, p2

    move-object p2, v3

    move-object v4, v0

    goto :goto_7

    :cond_5
    move-object p0, v0

    move-object p2, p0

    move-object v3, p2

    move-object v4, v3

    .line 135
    :cond_6
    :try_start_7
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V

    if-eqz v3, :cond_7

    .line 136
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    :cond_7
    if-eqz v4, :cond_8

    .line 137
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_4

    goto :goto_5

    :catch_4
    move-exception v2

    .line 139
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 141
    :cond_8
    :goto_5
    invoke-virtual {p1}, Ljava/lang/Process;->destroy()V

    goto/16 :goto_f

    :catchall_2
    move-exception p0

    move-object v3, v0

    move-object v4, v3

    :goto_6
    move-object v0, v2

    goto/16 :goto_11

    :catch_5
    move-exception p0

    move-object p2, p1

    move-object p1, v0

    move-object v4, p1

    :goto_7
    move-object v5, v4

    move-object v3, v2

    goto :goto_a

    :catchall_3
    move-exception p0

    move-object v3, v0

    goto :goto_8

    :catch_6
    move-exception p0

    move-object p2, p1

    move-object p1, v0

    move-object v3, p1

    goto :goto_9

    :catchall_4
    move-exception p0

    move-object p1, v0

    move-object v3, p1

    :goto_8
    move-object v4, v3

    goto :goto_11

    :catch_7
    move-exception p0

    move-object p1, v0

    move-object p2, p1

    move-object v3, p2

    :goto_9
    move-object v4, v3

    move-object v5, v4

    :goto_a
    move v2, v1

    move-object v1, v5

    .line 132
    :goto_b
    :try_start_8
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    if-eqz v3, :cond_9

    .line 135
    :try_start_9
    invoke-virtual {v3}, Ljava/io/DataOutputStream;->close()V

    goto :goto_c

    :catch_8
    move-exception p0

    goto :goto_d

    :cond_9
    :goto_c
    if-eqz v4, :cond_a

    .line 136
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    :cond_a
    if-eqz v5, :cond_b

    .line 137
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_8

    goto :goto_e

    .line 139
    :goto_d
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_b
    :goto_e
    if-eqz p2, :cond_c

    .line 141
    invoke-virtual {p2}, Ljava/lang/Process;->destroy()V

    :cond_c
    move-object p0, p1

    move-object p2, v1

    move v1, v2

    .line 143
    :goto_f
    new-instance p1, Lcom/tamsiree/rxkit/RxShellTool$CommandResult;

    if-eqz p0, :cond_d

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_10

    :cond_d
    move-object p0, v0

    :goto_10
    if-eqz p2, :cond_e

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_e
    invoke-direct {p1, v1, p0, v0}, Lcom/tamsiree/rxkit/RxShellTool$CommandResult;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object p1

    :catchall_5
    move-exception p0

    move-object p1, p2

    move-object v0, v3

    move-object v3, v4

    move-object v4, v5

    :goto_11
    if-eqz v0, :cond_f

    .line 135
    :try_start_a
    invoke-virtual {v0}, Ljava/io/DataOutputStream;->close()V

    goto :goto_12

    :catch_9
    move-exception p2

    goto :goto_13

    :cond_f
    :goto_12
    if-eqz v3, :cond_10

    .line 136
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    :cond_10
    if-eqz v4, :cond_11

    .line 137
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_9

    goto :goto_14

    .line 139
    :goto_13
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    :cond_11
    :goto_14
    if-eqz p1, :cond_12

    .line 141
    invoke-virtual {p1}, Ljava/lang/Process;->destroy()V

    :cond_12
    throw p0

    .line 96
    :cond_13
    :goto_15
    new-instance p0, Lcom/tamsiree/rxkit/RxShellTool$CommandResult;

    invoke-direct {p0, v1, v0, v0}, Lcom/tamsiree/rxkit/RxShellTool$CommandResult;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public static synthetic execCmd$default([Ljava/lang/String;ZZILjava/lang/Object;)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;
    .locals 0

    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_0

    const/4 p2, 0x1

    .line 93
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/tamsiree/rxkit/RxShellTool;->execCmd([Ljava/lang/String;ZZ)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final isRoot()Z
    .locals 3

    .line 25
    const-string v0, "echo root"

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/tamsiree/rxkit/RxShellTool;->execCmd(Ljava/lang/String;ZZ)Lcom/tamsiree/rxkit/RxShellTool$CommandResult;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tamsiree/rxkit/RxShellTool$CommandResult;->getResult()I

    move-result v0

    if-nez v0, :cond_0

    return v1

    :cond_0
    return v2
.end method
