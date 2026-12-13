.class public final Lcom/tamsiree/rxkit/RxEncryptTool;
.super Ljava/lang/Object;
.source "RxEncryptTool.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRxEncryptTool.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RxEncryptTool.kt\ncom/tamsiree/rxkit/RxEncryptTool\n*L\n1#1,634:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u000e\n\u0002\u0010\u0012\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0018\n\u0002\u0018\u0002\n\u0002\u0008\u000f\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J:\u0010\u0012\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u00042\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0018\u001a\u00020\u0019H\u0007J\u001e\u0010\u001a\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0013H\u0007J\u001e\u0010\u001b\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0013H\u0007J\u001e\u0010\u001c\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0013H\u0007J\u001e\u0010\u001d\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0013H\u0007J\u001e\u0010\u001e\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0013H\u0007J\u001e\u0010\u001f\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0013H\u0007J\u001e\u0010 \u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00042\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0013H\u0007J\u001e\u0010!\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00042\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0013H\u0007J\u001e\u0010\"\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00042\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0013H\u0007J\u001e\u0010#\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0013H\u0007J\u001c\u0010$\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0013H\u0007J\u001c\u0010%\u001a\u00020\u00042\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0013H\u0007J\u001e\u0010&\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0013H\u0007J\u001c\u0010\'\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0013H\u0007J\u001c\u0010(\u001a\u00020\u00042\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0013H\u0007J\u001a\u0010)\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0006\u0010\u0016\u001a\u00020\u0004H\u0002J\u001e\u0010*\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0013H\u0007J\u001c\u0010+\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0013H\u0007J\u001c\u0010,\u001a\u00020\u00042\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0013H\u0007J\u0012\u0010-\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0013H\u0007J\u0012\u0010.\u001a\u00020\u00042\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0013H\u0007J\u0010\u0010.\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u0004H\u0007J\u0012\u0010/\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0013H\u0007J\u0012\u00100\u001a\u0004\u0018\u00010\u00132\u0006\u00101\u001a\u000202H\u0007J\u0014\u00100\u001a\u0004\u0018\u00010\u00132\u0008\u00103\u001a\u0004\u0018\u00010\u0004H\u0007J\u0010\u00104\u001a\u00020\u00042\u0006\u00101\u001a\u000202H\u0007J\u0012\u00104\u001a\u00020\u00042\u0008\u00103\u001a\u0004\u0018\u00010\u0004H\u0007J\u0018\u00105\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u00132\u0006\u00106\u001a\u00020\u0013H\u0007J\u0012\u00105\u001a\u00020\u00042\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0013H\u0007J\u0010\u00105\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u0004H\u0007J\u0018\u00105\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u00042\u0006\u00106\u001a\u00020\u0004H\u0007J\u0012\u00107\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0013H\u0007J\u0012\u00108\u001a\u00020\u00042\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0013H\u0007J\u0010\u00108\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u0004H\u0007J\u0012\u00109\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0013H\u0007J\u0012\u0010:\u001a\u00020\u00042\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0013H\u0007J\u0010\u0010:\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u0004H\u0007J\u0012\u0010;\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0013H\u0007J\u0012\u0010<\u001a\u00020\u00042\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0013H\u0007J\u0010\u0010<\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u0004H\u0007J\u0012\u0010=\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0013H\u0007J\u0012\u0010>\u001a\u00020\u00042\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0013H\u0007J\u0010\u0010>\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u0004H\u0007J\u0012\u0010?\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0013H\u0007J\u0012\u0010@\u001a\u00020\u00042\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0013H\u0007J\u0010\u0010@\u001a\u00020\u00042\u0006\u0010\u0014\u001a\u00020\u0004H\u0007R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0005\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u000e\u0010\n\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000b\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\u0007\"\u0004\u0008\r\u0010\tR\u000e\u0010\u000e\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000f\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\u0007\"\u0004\u0008\u0011\u0010\t\u00a8\u0006A"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/RxEncryptTool;",
        "",
        "()V",
        "AES_Algorithm",
        "",
        "AES_Transformation",
        "getAES_Transformation",
        "()Ljava/lang/String;",
        "setAES_Transformation",
        "(Ljava/lang/String;)V",
        "DES_Algorithm",
        "DES_Transformation",
        "getDES_Transformation",
        "setDES_Transformation",
        "TripleDES_Algorithm",
        "TripleDES_Transformation",
        "getTripleDES_Transformation",
        "setTripleDES_Transformation",
        "DESTemplet",
        "",
        "data",
        "key",
        "algorithm",
        "transformation",
        "isEncrypt",
        "",
        "decrypt3DES",
        "decryptAES",
        "decryptBase64AES",
        "decryptBase64DES",
        "decryptBase64_3DES",
        "decryptDES",
        "decryptHexString3DES",
        "decryptHexStringAES",
        "decryptHexStringDES",
        "encrypt3DES",
        "encrypt3DES2Base64",
        "encrypt3DES2HexString",
        "encryptAES",
        "encryptAES2Base64",
        "encryptAES2HexString",
        "encryptAlgorithm",
        "encryptDES",
        "encryptDES2Base64",
        "encryptDES2HexString",
        "encryptMD2",
        "encryptMD2ToString",
        "encryptMD5",
        "encryptMD5File",
        "file",
        "Ljava/io/File;",
        "filePath",
        "encryptMD5File2String",
        "encryptMD5ToString",
        "salt",
        "encryptSHA1",
        "encryptSHA1ToString",
        "encryptSHA224",
        "encryptSHA224ToString",
        "encryptSHA256",
        "encryptSHA256ToString",
        "encryptSHA384",
        "encryptSHA384ToString",
        "encryptSHA512",
        "encryptSHA512ToString",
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
.field private static final AES_Algorithm:Ljava/lang/String; = "AES"

.field private static AES_Transformation:Ljava/lang/String; = null

.field private static final DES_Algorithm:Ljava/lang/String; = "DES"

.field private static DES_Transformation:Ljava/lang/String; = null

.field public static final INSTANCE:Lcom/tamsiree/rxkit/RxEncryptTool;

.field private static final TripleDES_Algorithm:Ljava/lang/String; = "DESede"

.field private static TripleDES_Transformation:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    new-instance v0, Lcom/tamsiree/rxkit/RxEncryptTool;

    invoke-direct {v0}, Lcom/tamsiree/rxkit/RxEncryptTool;-><init>()V

    sput-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->INSTANCE:Lcom/tamsiree/rxkit/RxEncryptTool;

    .line 38
    const-string v0, "DES/ECB/NoPadding"

    sput-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->DES_Transformation:Ljava/lang/String;

    .line 49
    const-string v0, "DESede/ECB/NoPadding"

    sput-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->TripleDES_Transformation:Ljava/lang/String;

    .line 60
    const-string v0, "AES/ECB/NoPadding"

    sput-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->AES_Transformation:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final DESTemplet([B[BLjava/lang/String;Ljava/lang/String;Z)[B
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 408
    :try_start_0
    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {v0, p1, p2}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 409
    invoke-static {p3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p1

    .line 410
    new-instance p2, Ljava/security/SecureRandom;

    invoke-direct {p2}, Ljava/security/SecureRandom;-><init>()V

    if-eqz p4, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, 0x2

    .line 411
    :goto_0
    check-cast v0, Ljava/security/Key;

    invoke-virtual {p1, p3, v0, p2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/SecureRandom;)V

    .line 412
    invoke-virtual {p1, p0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 414
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static final decrypt3DES([B[B)[B
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 560
    sget-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->TripleDES_Transformation:Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "DESede"

    invoke-static {p0, p1, v2, v0, v1}, Lcom/tamsiree/rxkit/RxEncryptTool;->DESTemplet([B[BLjava/lang/String;Ljava/lang/String;Z)[B

    move-result-object p0

    return-object p0
.end method

.method public static final decryptAES([B[B)[B
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 632
    sget-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->AES_Transformation:Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "AES"

    invoke-static {p0, p1, v2, v0, v1}, Lcom/tamsiree/rxkit/RxEncryptTool;->DESTemplet([B[BLjava/lang/String;Ljava/lang/String;Z)[B

    move-result-object p0

    return-object p0
.end method

.method public static final decryptBase64AES([B[B)[B
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 608
    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncodeTool;->base64Decode([B)[B

    move-result-object p0

    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxEncryptTool;->decryptAES([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static final decryptBase64DES([B[B)[B
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 464
    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncodeTool;->base64Decode([B)[B

    move-result-object p0

    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxEncryptTool;->decryptDES([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static final decryptBase64_3DES([B[B)[B
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 536
    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncodeTool;->base64Decode([B)[B

    move-result-object p0

    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxEncryptTool;->decrypt3DES([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static final decryptDES([B[B)[B
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 488
    sget-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->DES_Transformation:Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "DES"

    invoke-static {p0, p1, v2, v0, v1}, Lcom/tamsiree/rxkit/RxEncryptTool;->DESTemplet([B[BLjava/lang/String;Ljava/lang/String;Z)[B

    move-result-object p0

    return-object p0
.end method

.method public static final decryptHexString3DES(Ljava/lang/String;[B)[B
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 548
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    if-nez p0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->hexString2Bytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxEncryptTool;->decrypt3DES([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static final decryptHexStringAES(Ljava/lang/String;[B)[B
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 620
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    if-nez p0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->hexString2Bytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxEncryptTool;->decryptAES([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static final decryptHexStringDES(Ljava/lang/String;[B)[B
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 476
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    if-nez p0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->hexString2Bytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxEncryptTool;->decryptDES([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static final encrypt3DES([B[B)[B
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 524
    sget-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->TripleDES_Transformation:Ljava/lang/String;

    const/4 v1, 0x1

    const-string v2, "DESede"

    invoke-static {p0, p1, v2, v0, v1}, Lcom/tamsiree/rxkit/RxEncryptTool;->DESTemplet([B[BLjava/lang/String;Ljava/lang/String;Z)[B

    move-result-object p0

    return-object p0
.end method

.method public static final encrypt3DES2Base64([B[B)[B
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 500
    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxEncryptTool;->encrypt3DES([B[B)[B

    move-result-object p0

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncodeTool;->base64Encode([B)[B

    move-result-object p0

    return-object p0
.end method

.method public static final encrypt3DES2HexString([B[B)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 512
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxEncryptTool;->encrypt3DES([B[B)[B

    move-result-object p0

    if-nez p0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->bytes2HexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final encryptAES([B[B)[B
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 596
    sget-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->AES_Transformation:Ljava/lang/String;

    const/4 v1, 0x1

    const-string v2, "AES"

    invoke-static {p0, p1, v2, v0, v1}, Lcom/tamsiree/rxkit/RxEncryptTool;->DESTemplet([B[BLjava/lang/String;Ljava/lang/String;Z)[B

    move-result-object p0

    return-object p0
.end method

.method public static final encryptAES2Base64([B[B)[B
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 572
    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptAES([B[B)[B

    move-result-object p0

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncodeTool;->base64Encode([B)[B

    move-result-object p0

    return-object p0
.end method

.method public static final encryptAES2HexString([B[B)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 584
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptAES([B[B)[B

    move-result-object p0

    if-nez p0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->bytes2HexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final encryptAlgorithm([BLjava/lang/String;)[B
    .locals 0

    .line 388
    :try_start_0
    invoke-static {p2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p2

    .line 389
    invoke-virtual {p2, p1}, Ljava/security/MessageDigest;->update([B)V

    .line 390
    invoke-virtual {p2}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    const-string p2, "md.digest()"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 392
    invoke-virtual {p1}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V

    const/4 p1, 0x0

    .line 394
    new-array p1, p1, [B

    return-object p1
.end method

.method public static final encryptDES([B[B)[B
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 452
    sget-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->DES_Transformation:Ljava/lang/String;

    const/4 v1, 0x1

    const-string v2, "DES"

    invoke-static {p0, p1, v2, v0, v1}, Lcom/tamsiree/rxkit/RxEncryptTool;->DESTemplet([B[BLjava/lang/String;Ljava/lang/String;Z)[B

    move-result-object p0

    return-object p0
.end method

.method public static final encryptDES2Base64([B[B)[B
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 428
    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptDES([B[B)[B

    move-result-object p0

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncodeTool;->base64Encode([B)[B

    move-result-object p0

    return-object p0
.end method

.method public static final encryptDES2HexString([B[B)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 440
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptDES([B[B)[B

    move-result-object p0

    if-nez p0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->bytes2HexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final encryptMD2([B)[B
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 92
    sget-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->INSTANCE:Lcom/tamsiree/rxkit/RxEncryptTool;

    const-string v1, "MD2"

    invoke-direct {v0, p0, v1}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptAlgorithm([BLjava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static final encryptMD2ToString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "data"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const-string v0, "(this as java.lang.String).getBytes(charset)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptMD2ToString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final encryptMD2ToString([B)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 81
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptMD2([B)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->bytes2HexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final encryptMD5([B)[B
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 152
    sget-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->INSTANCE:Lcom/tamsiree/rxkit/RxEncryptTool;

    const-string v1, "MD5"

    invoke-direct {v0, p0, v1}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptAlgorithm([BLjava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static final encryptMD5File(Ljava/io/File;)[B
    .locals 11
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "file"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 196
    move-object v0, v1

    check-cast v0, Ljava/io/FileInputStream;

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 198
    :try_start_0
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 199
    :try_start_1
    invoke-virtual {v4}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v5

    .line 200
    sget-object v6, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v9

    const-wide/16 v7, 0x0

    invoke-virtual/range {v5 .. v10}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object p0

    .line 201
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 202
    check-cast p0, Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->update(Ljava/nio/ByteBuffer;)V

    .line 203
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0
    :try_end_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 209
    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-array v1, v3, [Ljava/io/Closeable;

    check-cast v4, Ljava/io/Closeable;

    aput-object v4, v1, v2

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    return-object p0

    :catch_0
    move-exception v0

    move-object p0, v0

    goto :goto_0

    :catch_1
    move-exception v0

    move-object p0, v0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_3

    :catch_2
    move-exception v0

    move-object p0, v0

    move-object v4, v1

    .line 207
    :goto_0
    :try_start_2
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 209
    sget-object p0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-array v0, v3, [Ljava/io/Closeable;

    check-cast v4, Ljava/io/Closeable;

    aput-object v4, v0, v2

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    goto :goto_2

    :catch_3
    move-exception v0

    move-object p0, v0

    move-object v4, v1

    .line 205
    :goto_1
    :try_start_3
    invoke-virtual {p0}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 209
    sget-object p0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-array v0, v3, [Ljava/io/Closeable;

    check-cast v4, Ljava/io/Closeable;

    aput-object v4, v0, v2

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    :goto_2
    return-object v1

    :catchall_1
    move-exception v0

    move-object p0, v0

    move-object v1, v4

    :goto_3
    sget-object v0, Lcom/tamsiree/rxkit/RxFileTool;->Companion:Lcom/tamsiree/rxkit/RxFileTool$Companion;

    new-array v3, v3, [Ljava/io/Closeable;

    check-cast v1, Ljava/io/Closeable;

    aput-object v1, v3, v2

    invoke-virtual {v0, v3}, Lcom/tamsiree/rxkit/RxFileTool$Companion;->closeIO([Ljava/io/Closeable;)V

    throw p0
.end method

.method public static final encryptMD5File(Ljava/lang/String;)[B
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 174
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptMD5File(Ljava/io/File;)[B

    move-result-object p0

    return-object p0
.end method

.method public static final encryptMD5File2String(Ljava/io/File;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "file"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 185
    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptMD5File(Ljava/io/File;)[B

    move-result-object v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptMD5File(Ljava/io/File;)[B

    move-result-object p0

    if-nez p0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->bytes2HexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method public static final encryptMD5File2String(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 163
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptMD5File2String(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final encryptMD5ToString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "data"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 103
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const-string v0, "(this as java.lang.String).getBytes(charset)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptMD5ToString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final encryptMD5ToString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "data"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "salt"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 115
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const-string p1, "(this as java.lang.String).getBytes(charset)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptMD5([B)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->bytes2HexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Lkotlin/TypeCastException;

    const-string p1, "null cannot be cast to non-null type java.lang.String"

    invoke-direct {p0, p1}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final encryptMD5ToString([B)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 126
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptMD5([B)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->bytes2HexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final encryptMD5ToString([B[B)Ljava/lang/String;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "data"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "salt"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 138
    array-length v0, p0

    array-length v1, p1

    add-int/2addr v0, v1

    new-array v0, v0, [B

    .line 139
    array-length v1, p0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 140
    array-length p0, p0

    array-length v1, p1

    invoke-static {p1, v2, v0, p0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 141
    sget-object p0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-static {v0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptMD5([B)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->bytes2HexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final encryptSHA1([B)[B
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 244
    sget-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->INSTANCE:Lcom/tamsiree/rxkit/RxEncryptTool;

    const-string v1, "SHA-1"

    invoke-direct {v0, p0, v1}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptAlgorithm([BLjava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static final encryptSHA1ToString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "data"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 222
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const-string v0, "(this as java.lang.String).getBytes(charset)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptSHA1ToString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final encryptSHA1ToString([B)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 233
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptSHA1([B)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->bytes2HexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final encryptSHA224([B)[B
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 277
    sget-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->INSTANCE:Lcom/tamsiree/rxkit/RxEncryptTool;

    const-string v1, "SHA-224"

    invoke-direct {v0, p0, v1}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptAlgorithm([BLjava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static final encryptSHA224ToString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "data"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 255
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const-string v0, "(this as java.lang.String).getBytes(charset)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptSHA224ToString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final encryptSHA224ToString([B)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 266
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptSHA224([B)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->bytes2HexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final encryptSHA256([B)[B
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 310
    sget-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->INSTANCE:Lcom/tamsiree/rxkit/RxEncryptTool;

    const-string v1, "SHA-256"

    invoke-direct {v0, p0, v1}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptAlgorithm([BLjava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static final encryptSHA256ToString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "data"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 288
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const-string v0, "(this as java.lang.String).getBytes(charset)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptSHA256ToString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final encryptSHA256ToString([B)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 299
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptSHA256([B)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->bytes2HexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final encryptSHA384([B)[B
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 343
    sget-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->INSTANCE:Lcom/tamsiree/rxkit/RxEncryptTool;

    const-string v1, "SHA-384"

    invoke-direct {v0, p0, v1}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptAlgorithm([BLjava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static final encryptSHA384ToString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "data"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 321
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const-string v0, "(this as java.lang.String).getBytes(charset)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptSHA384ToString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final encryptSHA384ToString([B)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 332
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptSHA384([B)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->bytes2HexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final encryptSHA512([B)[B
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 376
    sget-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->INSTANCE:Lcom/tamsiree/rxkit/RxEncryptTool;

    const-string v1, "SHA-512"

    invoke-direct {v0, p0, v1}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptAlgorithm([BLjava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static final encryptSHA512ToString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "data"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 354
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const-string v0, "(this as java.lang.String).getBytes(charset)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptSHA512ToString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final encryptSHA512ToString([B)Ljava/lang/String;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 365
    sget-object v0, Lcom/tamsiree/rxkit/RxDataTool;->Companion:Lcom/tamsiree/rxkit/RxDataTool$Companion;

    invoke-static {p0}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptSHA512([B)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxkit/RxDataTool$Companion;->bytes2HexString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final getAES_Transformation()Ljava/lang/String;
    .locals 1

    .line 60
    sget-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->AES_Transformation:Ljava/lang/String;

    return-object v0
.end method

.method public final getDES_Transformation()Ljava/lang/String;
    .locals 1

    .line 38
    sget-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->DES_Transformation:Ljava/lang/String;

    return-object v0
.end method

.method public final getTripleDES_Transformation()Ljava/lang/String;
    .locals 1

    .line 49
    sget-object v0, Lcom/tamsiree/rxkit/RxEncryptTool;->TripleDES_Transformation:Ljava/lang/String;

    return-object v0
.end method

.method public final setAES_Transformation(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    sput-object p1, Lcom/tamsiree/rxkit/RxEncryptTool;->AES_Transformation:Ljava/lang/String;

    return-void
.end method

.method public final setDES_Transformation(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    sput-object p1, Lcom/tamsiree/rxkit/RxEncryptTool;->DES_Transformation:Ljava/lang/String;

    return-void
.end method

.method public final setTripleDES_Transformation(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    sput-object p1, Lcom/tamsiree/rxkit/RxEncryptTool;->TripleDES_Transformation:Ljava/lang/String;

    return-void
.end method
