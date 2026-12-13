.class public Lcn/mhook/npatch/FuxInjector;
.super Ljava/lang/Object;
.source "FuxInjector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/npatch/FuxInjector$Progress;
    }
.end annotation


# static fields
.field private static final APP_ENTRY:Ljava/lang/String; = "fux.AppEntry"

.field private static final CFG_KEY:[B

.field private static final CFG_MAGIC:Ljava/lang/String; = "FUXCFG01"

.field private static final HOST_ENTRY:Ljava/lang/String; = "fux/source.apk"

.field private static final INDEXLEN:I = 0x1bb

.field private static final MAGIC:Ljava/lang/String; = "FUXBNDL\u0000"

.field private static final MASTER_KEY:[B

.field private static final MEMBERS:[Ljava/lang/String;

.field private static final TBSIG_ENTRY:Ljava/lang/String; = "cn.mhook.tbsig.TbEntry"

.field private static final TBSIG_JSON:Ljava/lang/String; = "assets/tbsig.json"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x6

    .line 48
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "config.bin"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "core.dex"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "hook_core.dex"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "core.so"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "hook_core.so"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "apk_redirect.so"

    aput-object v2, v0, v1

    sput-object v0, Lcn/mhook/npatch/FuxInjector;->MEMBERS:[Ljava/lang/String;

    .line 52
    const-string v0, "4d952ac77318eb61b03f860dd94257ac21f4689e357bc10aee548316a7cd3962"

    invoke-static {v0}, Lcn/mhook/npatch/FuxInjector;->hex(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lcn/mhook/npatch/FuxInjector;->MASTER_KEY:[B

    .line 53
    const-string v0, "06a30146db3337694a2242b0300c414440ec31b2199fe602dd5b150bd448ad8d"

    invoke-static {v0}, Lcn/mhook/npatch/FuxInjector;->hex(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lcn/mhook/npatch/FuxInjector;->CFG_KEY:[B

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildConfigBin(Ljava/lang/String;Ljava/lang/String;)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 304
    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    .line 305
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 306
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 307
    array-length v2, p0

    shr-int/lit8 v2, v2, 0x8

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 308
    array-length v2, p0

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 309
    invoke-virtual {v1, p0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 310
    invoke-virtual {v1, p1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 311
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    const/16 p1, 0x10

    .line 312
    invoke-static {p1}, Lcn/mhook/npatch/FuxInjector;->randomBytes(I)[B

    move-result-object v1

    .line 313
    sget-object v2, Lcn/mhook/npatch/FuxInjector;->CFG_KEY:[B

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-static {p0, v4, v1, v2, v3}, Lcn/mhook/npatch/FuxInjector;->ksStream([BI[B[BI)[B

    move-result-object v2

    .line 314
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 315
    const-string v4, "FUXCFG01"

    invoke-virtual {v4, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 316
    invoke-virtual {v3, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 317
    array-length v0, v2

    shr-int/lit8 v0, v0, 0x18

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {v3, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 318
    array-length v0, v2

    shr-int/lit8 p1, v0, 0x10

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {v3, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 319
    array-length p1, v2

    shr-int/lit8 p1, p1, 0x8

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {v3, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 320
    array-length p1, v2

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {v3, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 321
    invoke-static {p0}, Lcn/mhook/npatch/FuxInjector;->sha256([B)[B

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 322
    invoke-virtual {v3, v2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 323
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static buildConfigJson(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 279
    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "{\"hook_mode\":\"X\",\"io_redirect_backend\":\"X\",\"syscall_provider\":\"fux\",\"hook_core\":0,\"package_info_hook\":\"creator\",\"bypass_sign_type\":3,\"dynamic_mode\":false,\"fp\":false,\"ver\":38,\"app_component_name\":\""

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 284
    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "\",\"sign\":[\""

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 285
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "\"],\"signing_profiles_schema_version\":1,\"signing_profiles\":[{\"min_api\":31,\"max_api\":36,\"scheme\":\"v3\",\"signature_scheme_version\":3,\"current_signatures\":[\""

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 289
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "\"],\"signing_certificate_history\":[\""

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 290
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "\"],\"legacy_signatures\":[\""

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 291
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\"],\"past_signer_flags\":[]}],\"build_nonce\":\""

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x10

    .line 293
    invoke-static {p1}, Lcn/mhook/npatch/FuxInjector;->randomBytes(I)[B

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/npatch/FuxInjector;->hexLower([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\",\"source_sha256\":\""

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 294
    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\",\"core_so_sha256\":\""

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 295
    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\",\"hook_core_so_sha256\":\""

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 296
    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\",\"apk_redirect_so_sha256\":\""

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 297
    invoke-virtual {p0, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\",\"real_version_code\":"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 298
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p1, 0x7d

    .line 299
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 300
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static buildRuntime(Landroid/content/Context;[B)[B
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 327
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 328
    const-string v1, "config.bin"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    move v1, p1

    .line 329
    :goto_0
    sget-object v2, Lcn/mhook/npatch/FuxInjector;->MEMBERS:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 330
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "fux/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v4, v2, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcn/mhook/npatch/FuxInjector;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v3

    if-eqz v3, :cond_0

    .line 332
    aget-object v2, v2, v1

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 331
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\u7f3a\u5c11\u8d44\u6e90 fux/"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v0, v2, v1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    const/16 p0, 0x10

    .line 334
    invoke-static {p0}, Lcn/mhook/npatch/FuxInjector;->randomBytes(I)[B

    move-result-object p0

    .line 335
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 336
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 337
    array-length v4, v2

    const/4 v5, 0x0

    move v6, v5

    :goto_1
    const/16 v7, 0x8

    if-ge v6, v4, :cond_2

    aget-object v8, v2, v6

    .line 338
    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    .line 339
    invoke-static {v9}, Lcn/mhook/npatch/FuxInjector;->deflate([B)[B

    move-result-object v10

    .line 340
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v11

    add-int/lit16 v12, v11, 0x1bb

    .line 341
    sget-object v13, Lcn/mhook/npatch/FuxInjector;->MASTER_KEY:[B

    invoke-static {v10, v12, p0, v13, v7}, Lcn/mhook/npatch/FuxInjector;->ksStream([BI[B[BI)[B

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 342
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    array-length v10, v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    array-length v11, v9

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v8, v7, v10, v11, v9}, [Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 344
    :cond_2
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 345
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "UTF-8"

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/Object;

    .line 346
    aget-object v6, v3, v5

    check-cast v6, Ljava/lang/String;

    .line 347
    invoke-virtual {v6, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    .line 348
    array-length v6, v4

    shr-int/2addr v6, v7

    and-int/lit16 v6, v6, 0xff

    invoke-virtual {v0, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 349
    array-length v6, v4

    and-int/lit16 v6, v6, 0xff

    invoke-virtual {v0, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 350
    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 351
    invoke-virtual {v0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 352
    aget-object v4, v3, p1

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-long v8, v4

    invoke-static {v0, v8, v9}, Lcn/mhook/npatch/FuxInjector;->writeBE64(Ljava/io/ByteArrayOutputStream;J)V

    const/4 v4, 0x2

    .line 353
    aget-object v4, v3, v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-long v8, v4

    invoke-static {v0, v8, v9}, Lcn/mhook/npatch/FuxInjector;->writeBE64(Ljava/io/ByteArrayOutputStream;J)V

    const/4 v4, 0x3

    .line 354
    aget-object v4, v3, v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-long v8, v4

    invoke-static {v0, v8, v9}, Lcn/mhook/npatch/FuxInjector;->writeBE64(Ljava/io/ByteArrayOutputStream;J)V

    const/4 v4, 0x4

    .line 355
    aget-object v3, v3, v4

    check-cast v3, [B

    .line 356
    new-instance v4, Ljava/util/zip/CRC32;

    invoke-direct {v4}, Ljava/util/zip/CRC32;-><init>()V

    .line 357
    invoke-virtual {v4, v3}, Ljava/util/zip/CRC32;->update([B)V

    .line 358
    invoke-virtual {v4}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v8

    long-to-int v4, v8

    invoke-static {v0, v4}, Lcn/mhook/npatch/FuxInjector;->writeBE32(Ljava/io/ByteArrayOutputStream;I)V

    .line 359
    invoke-static {v3}, Lcn/mhook/npatch/FuxInjector;->sha256([B)[B

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write([B)V

    goto :goto_2

    .line 361
    :cond_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 362
    sget-object v2, Lcn/mhook/npatch/FuxInjector;->MASTER_KEY:[B

    invoke-static {v0, v5, p0, v2, v7}, Lcn/mhook/npatch/FuxInjector;->ksStream([BI[B[BI)[B

    move-result-object v2

    .line 363
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 365
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 366
    const-string v6, "FUXBNDL\u0000"

    invoke-virtual {v6, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 367
    invoke-static {v3, p1}, Lcn/mhook/npatch/FuxInjector;->writeBE32(Ljava/io/ByteArrayOutputStream;I)V

    .line 368
    invoke-static {v3, v5}, Lcn/mhook/npatch/FuxInjector;->writeBE32(Ljava/io/ByteArrayOutputStream;I)V

    .line 369
    invoke-virtual {v3, p0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 370
    sget-object p0, Lcn/mhook/npatch/FuxInjector;->MEMBERS:[Ljava/lang/String;

    array-length p0, p0

    invoke-static {v3, p0}, Lcn/mhook/npatch/FuxInjector;->writeBE32(Ljava/io/ByteArrayOutputStream;I)V

    .line 371
    array-length p0, v2

    invoke-static {v3, p0}, Lcn/mhook/npatch/FuxInjector;->writeBE32(Ljava/io/ByteArrayOutputStream;I)V

    .line 372
    array-length p0, v1

    int-to-long p0, p0

    invoke-static {v3, p0, p1}, Lcn/mhook/npatch/FuxInjector;->writeBE64(Ljava/io/ByteArrayOutputStream;J)V

    .line 373
    invoke-static {v0}, Lcn/mhook/npatch/FuxInjector;->sha256([B)[B

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 374
    invoke-virtual {v3, v2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 375
    invoke-virtual {v3, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 376
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static copyFile(Ljava/io/File;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 489
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 490
    :try_start_0
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/high16 p1, 0x10000

    .line 491
    :try_start_1
    new-array p1, p1, [B

    .line 493
    :goto_0
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, v1}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 494
    :cond_0
    :try_start_2
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_0
    move-exception p1

    .line 489
    :try_start_3
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
.end method

.method private static deflate([B)[B
    .locals 4

    .line 408
    new-instance v0, Ljava/util/zip/Deflater;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Ljava/util/zip/Deflater;-><init>(I)V

    .line 409
    invoke-virtual {v0, p0}, Ljava/util/zip/Deflater;->setInput([B)V

    .line 410
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finish()V

    .line 411
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v1, 0x10000

    .line 412
    new-array v1, v1, [B

    .line 413
    :goto_0
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finished()Z

    move-result v2

    if-nez v2, :cond_0

    .line 414
    invoke-virtual {v0, v1}, Ljava/util/zip/Deflater;->deflate([B)I

    move-result v2

    const/4 v3, 0x0

    .line 415
    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 417
    :cond_0
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    .line 418
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static deleteRec(Ljava/io/File;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    .line 499
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 500
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lcn/mhook/npatch/FuxInjector;->deleteRec(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 501
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method private static hex(Ljava/lang/String;)[B
    .locals 5

    .line 585
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 586
    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    mul-int/lit8 v3, v2, 0x2

    add-int/lit8 v4, v3, 0x2

    .line 588
    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private static hexLower([B)Ljava/lang/String;
    .locals 5

    .line 579
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 580
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%02x"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 581
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static hexUpper([B)Ljava/lang/String;
    .locals 5

    .line 573
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 574
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%02X"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 575
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static ksStream([BI[B[BI)[B
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 380
    array-length v0, p0

    new-array v0, v0, [B

    .line 382
    array-length v1, p0

    add-int/2addr v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge p1, v1, :cond_2

    .line 385
    div-int/lit8 v4, p1, 0x20

    int-to-long v4, v4

    .line 386
    rem-int/lit8 v6, p1, 0x20

    .line 387
    new-array v7, p4, [B

    add-int/lit8 v8, p4, -0x1

    :goto_1
    if-ltz v8, :cond_0

    const-wide/16 v9, 0xff

    and-long/2addr v9, v4

    long-to-int v9, v9

    int-to-byte v9, v9

    .line 389
    aput-byte v9, v7, v8

    const/16 v9, 0x8

    shr-long/2addr v4, v9

    add-int/lit8 v8, v8, -0x1

    goto :goto_1

    .line 392
    :cond_0
    const-string v4, "SHA-256"

    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    .line 393
    invoke-virtual {v4, p3}, Ljava/security/MessageDigest;->update([B)V

    .line 394
    invoke-virtual {v4, p2}, Ljava/security/MessageDigest;->update([B)V

    .line 395
    invoke-virtual {v4, v7}, Ljava/security/MessageDigest;->update([B)V

    .line 396
    invoke-virtual {v4}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v4

    rsub-int/lit8 v5, v6, 0x20

    sub-int v7, v1, p1

    .line 397
    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v5

    move v7, v2

    :goto_2
    if-ge v7, v5, :cond_1

    add-int v8, v3, v7

    .line 399
    aget-byte v9, p0, v8

    add-int v10, v6, v7

    aget-byte v10, v4, v10

    xor-int/2addr v9, v10

    int-to-byte v9, v9

    aput-byte v9, v0, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_1
    add-int/2addr v3, v5

    add-int/2addr p1, v5

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/npatch/FuxInjector$Progress;Z)Ljava/io/File;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object v2, p1

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    .line 56
    invoke-static/range {v0 .. v5}, Lcn/mhook/npatch/FuxInjector;->process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcn/mhook/npatch/FuxInjector$Progress;Z)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static process(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcn/mhook/npatch/FuxInjector$Progress;Z)Ljava/io/File;
    .locals 31
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v3, p4

    .line 65
    const-string v4, "mhook_key.pk8"

    const-string v5, "mhook_cert.der"

    const-string v6, "fux/source.apk"

    const-string v7, "AndroidManifest.xml"

    .line 0
    const-string v8, "manifest: minSdk -> 31, appComponentFactory -> "

    const-string v9, "runtime.bin: "

    const-string v10, "config.bin: "

    const-string/jumbo v11, "\u539f appComponentFactory: "

    const-string/jumbo v12, "\u539f\u7b7e\u540d\u8bc1\u4e66: "

    const-string/jumbo v13, "\u5305\u540d: "

    .line 65
    new-instance v14, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v15

    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 p5, v4

    const-string v4, "fux_"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v16, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v14, v15, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 66
    invoke-virtual {v14}, Ljava/io/File;->mkdirs()Z

    if-eqz v3, :cond_0

    .line 68
    :try_start_0
    const-string/jumbo v2, "\u8bfb\u53d6\u76ee\u6807 APK \u4fe1\u606f..."

    invoke-interface {v3, v2}, Lcn/mhook/npatch/FuxInjector$Progress;->log(Ljava/lang/String;)V

    .line 71
    :cond_0
    new-instance v2, Ljava/util/zip/ZipFile;

    invoke-direct {v2, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_23

    .line 72
    :try_start_1
    invoke-virtual {v2, v7}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v4

    if-eqz v4, :cond_2b

    .line 74
    invoke-virtual {v2, v4}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4

    invoke-static {v4}, Lcn/mhook/npatch/FuxInjector;->readAll(Ljava/io/InputStream;)[B

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_20

    .line 75
    :try_start_2
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V

    .line 76
    invoke-static {v4}, Lcn/mhook/npatch/AxmlEncoder;->getPackageName([B)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2a

    .line 77
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2a

    .line 79
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v25, v6

    const/4 v6, 0x0

    invoke-virtual {v5, v15, v6}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_23

    const/4 v15, 0x1

    if-eqz v5, :cond_1

    move-object/from16 v26, v7

    .line 83
    :try_start_3
    invoke-virtual {v5}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    long-to-int v5, v6

    goto :goto_0

    .line 85
    :catchall_0
    :try_start_4
    iget v5, v5, Landroid/content/pm/PackageInfo;->versionCode:I

    goto :goto_0

    :cond_1
    move-object/from16 v26, v7

    move v5, v15

    :goto_0
    if-eqz v3, :cond_2

    .line 89
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "  versionCode: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6}, Lcn/mhook/npatch/FuxInjector$Progress;->log(Ljava/lang/String;)V

    .line 92
    :cond_2
    invoke-static/range {p2 .. p2}, Lcn/mhook/npatch/ApkSignatures;->collect(Ljava/io/File;)Ljava/util/List;

    move-result-object v6

    .line 93
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_29

    const/4 v7, 0x0

    .line 94
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [B

    invoke-static {v13}, Lcn/mhook/npatch/FuxInjector;->hexUpper([B)Ljava/lang/String;

    move-result-object v18

    if-eqz v3, :cond_3

    .line 95
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [B

    array-length v7, v12

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v12, " B / SHA-256 "

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v12, 0x0

    .line 96
    invoke-interface {v6, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    invoke-static {v6}, Lcn/mhook/npatch/FuxInjector;->sha256Hex([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 95
    invoke-interface {v3, v6}, Lcn/mhook/npatch/FuxInjector$Progress;->log(Ljava/lang/String;)V

    .line 99
    :cond_3
    invoke-static {v4}, Lcn/mhook/npatch/AxmlEncoder;->getAppComponentFactory([B)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_5

    .line 104
    const-string v7, "androidx."

    .line 105
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_4

    const-string v7, "android.support."

    .line 106
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5

    :cond_4
    move v7, v15

    goto :goto_1

    :cond_5
    const/4 v7, 0x0

    :goto_1
    if-eqz v7, :cond_6

    move-object/from16 v20, v6

    goto :goto_2

    .line 107
    :cond_6
    const-string v12, ""

    move-object/from16 v20, v12

    :goto_2
    if-eqz v3, :cond_8

    .line 109
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    if-eqz v7, :cond_7

    .line 110
    const-string/jumbo v7, "\uff08\u59d4\u6258\uff09"

    goto :goto_3

    :cond_7
    const-string/jumbo v7, "\uff08\u4e0d\u59d4\u6258\uff0c\u7f6e\u7a7a\uff09"

    :goto_3
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 109
    invoke-interface {v3, v6}, Lcn/mhook/npatch/FuxInjector$Progress;->log(Ljava/lang/String;)V

    .line 112
    :cond_8
    invoke-static {v1}, Lcn/mhook/npatch/FuxInjector;->sha256File(Ljava/io/File;)Ljava/lang/String;

    move-result-object v21

    .line 113
    const-string v6, "fux/core.so"

    invoke-static {v0, v6}, Lcn/mhook/npatch/FuxInjector;->sha256Asset(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    .line 114
    const-string v6, "fux/hook_core.so"

    invoke-static {v0, v6}, Lcn/mhook/npatch/FuxInjector;->sha256Asset(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    .line 115
    const-string v6, "fux/apk_redirect.so"

    invoke-static {v0, v6}, Lcn/mhook/npatch/FuxInjector;->sha256Asset(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    move-object/from16 v17, v2

    move/from16 v19, v5

    .line 116
    invoke-static/range {v17 .. v24}, Lcn/mhook/npatch/FuxInjector;->buildConfigJson(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v5, v17

    .line 118
    invoke-static {v5, v2}, Lcn/mhook/npatch/FuxInjector;->buildConfigBin(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_23

    .line 119
    const-string v5, " B"

    if-eqz v3, :cond_9

    :try_start_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v7, v2

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6}, Lcn/mhook/npatch/FuxInjector$Progress;->log(Ljava/lang/String;)V

    .line 122
    :cond_9
    invoke-static {v0, v2}, Lcn/mhook/npatch/FuxInjector;->buildRuntime(Landroid/content/Context;[B)[B

    move-result-object v6

    if-eqz v3, :cond_a

    .line 123
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v7, v6

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Lcn/mhook/npatch/FuxInjector$Progress;->log(Ljava/lang/String;)V

    .line 127
    :cond_a
    const-string/jumbo v2, "tbsig/tbsig.dex"

    invoke-static {v0, v2}, Lcn/mhook/npatch/FuxInjector;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    .line 128
    const-string/jumbo v2, "tbsig/libtbsig.so"

    invoke-static {v0, v2}, Lcn/mhook/npatch/FuxInjector;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    .line 133
    const-string v2, "fux.AppEntry"

    const/16 v5, 0x1f

    .line 134
    invoke-static {v4, v2, v5}, Lcn/mhook/npatch/AxmlEncoder;->inject([BLjava/lang/String;I)[B

    move-result-object v4

    if-eqz v3, :cond_b

    .line 135
    invoke-virtual {v8, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Lcn/mhook/npatch/FuxInjector$Progress;->log(Ljava/lang/String;)V

    .line 139
    :cond_b
    new-instance v2, Ljava/util/zip/ZipFile;

    invoke-direct {v2, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_23

    .line 140
    :try_start_6
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v5

    const/4 v7, 0x0

    :cond_c
    :goto_4
    invoke-interface {v5}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v8
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1d

    const-string v9, "classes.dex"

    if-eqz v8, :cond_e

    .line 141
    :try_start_7
    invoke-interface {v5}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/zip/ZipEntry;

    invoke-virtual {v8}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v8

    .line 142
    const-string v10, "classes\\d*\\.dex"

    invoke-virtual {v8, v10}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_c

    .line 143
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_d

    if-ge v7, v15, :cond_c

    move v7, v15

    goto :goto_4

    .line 146
    :cond_d
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    add-int/lit8 v9, v9, -0x4

    const/4 v10, 0x7

    invoke-virtual {v8, v10, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    if-le v8, v7, :cond_c

    move v7, v8

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object v1, v0

    move-object v4, v14

    goto/16 :goto_24

    .line 151
    :cond_e
    :try_start_8
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V

    if-nez v7, :cond_f

    :goto_5
    move-object/from16 v18, v9

    goto :goto_6

    .line 152
    :cond_f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "classes"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/2addr v7, v15

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ".dex"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_5

    .line 153
    :goto_6
    const-string v2, "fux/appentry.dex"

    invoke-static {v0, v2}, Lcn/mhook/npatch/FuxInjector;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v19

    .line 154
    const-string v2, "fux/libfux_abi_guard.so"

    invoke-static {v0, v2}, Lcn/mhook/npatch/FuxInjector;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v2

    if-eqz v19, :cond_28

    if-eqz v3, :cond_10

    .line 158
    const-string/jumbo v5, "\u91cd\u6253\u5305\uff08\u5185\u5d4c source.apk + runtime.bin + \u5916\u58f3 dex\uff09..."

    invoke-interface {v3, v5}, Lcn/mhook/npatch/FuxInjector$Progress;->log(Ljava/lang/String;)V

    .line 159
    :cond_10
    new-instance v13, Ljava/io/File;

    const-string v5, "fux_stage.apk"

    invoke-direct {v13, v14, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 160
    new-instance v10, Ljava/util/zip/ZipFile;

    invoke-direct {v10, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_23

    .line 161
    :try_start_9
    new-instance v11, Ljava/io/FileOutputStream;

    invoke-direct {v11, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1b

    .line 162
    :try_start_a
    new-instance v12, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;

    invoke-direct {v12, v11}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_18

    .line 163
    :try_start_b
    new-instance v7, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v7, v12}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_15

    const/high16 v5, 0x10000

    .line 164
    :try_start_c
    new-array v5, v5, [B

    .line 165
    invoke-virtual {v10}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v8

    :goto_7
    invoke-interface {v8}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v9
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_12

    if-eqz v9, :cond_1c

    .line 166
    :try_start_d
    invoke-interface {v8}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/zip/ZipEntry;

    .line 167
    invoke-virtual {v9}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v15

    move-object/from16 p2, v2

    .line 168
    invoke-virtual {v15}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v17, v4

    .line 169
    const-string v4, "libtoolchecker.so"

    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    if-eqz v4, :cond_12

    :try_start_e
    const-string v4, "lib/arm64-v8a/"

    .line 170
    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    if-nez v4, :cond_12

    :cond_11
    :goto_8
    move-object/from16 v2, p2

    move-object/from16 v4, v17

    :goto_9
    const/4 v15, 0x1

    goto :goto_7

    :catchall_2
    move-exception v0

    move-object v1, v0

    move-object/from16 v17, v7

    move-object v5, v10

    move-object/from16 v27, v11

    move-object/from16 v28, v12

    :goto_a
    move-object v4, v14

    goto/16 :goto_1c

    .line 173
    :cond_12
    :try_start_f
    const-string v4, "meta-inf/"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    if-eqz v4, :cond_13

    .line 174
    :try_start_10
    const-string v4, ".sf"

    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_11

    const-string v4, ".rsa"

    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_11

    const-string v4, ".dsa"

    .line 175
    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_11

    const-string v4, ".ec"

    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_11

    const-string v4, "meta-inf/manifest.mf"

    .line 176
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    if-eqz v2, :cond_13

    goto :goto_8

    :cond_13
    move-object/from16 v2, v26

    .line 181
    :try_start_11
    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_14

    move-object/from16 v4, v17

    goto :goto_b

    :cond_14
    const/4 v4, 0x0

    :goto_b
    move-object/from16 v26, v2

    .line 182
    const-string v2, "resources.arsc"

    invoke-virtual {v2, v15}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    move/from16 v20, v2

    .line 183
    new-instance v2, Ljava/util/zip/ZipEntry;

    invoke-direct {v2, v15}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    if-nez v4, :cond_17

    if-eqz v20, :cond_15

    goto :goto_d

    .line 200
    :cond_15
    :try_start_12
    invoke-virtual {v9}, Ljava/util/zip/ZipEntry;->getMethod()I

    move-result v20

    if-nez v20, :cond_16

    move-object/from16 v24, v6

    const/4 v6, 0x0

    .line 201
    invoke-virtual {v2, v6}, Ljava/util/zip/ZipEntry;->setMethod(I)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_3

    move-object/from16 v27, v11

    move-object/from16 v28, v12

    .line 202
    :try_start_13
    invoke-virtual {v9}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v11

    invoke-virtual {v2, v11, v12}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 203
    invoke-virtual {v9}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v11

    invoke-virtual {v2, v11, v12}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 204
    invoke-virtual {v9}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v11

    invoke-virtual {v2, v11, v12}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    .line 205
    invoke-virtual/range {v28 .. v28}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->count()J

    move-result-wide v11

    invoke-static {v11, v12, v2, v15}, Lcn/mhook/npatch/ZipUtil;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;)V

    goto :goto_c

    :cond_16
    move-object/from16 v24, v6

    move-object/from16 v27, v11

    move-object/from16 v28, v12

    const/16 v6, 0x8

    .line 207
    invoke-virtual {v2, v6}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    :goto_c
    move-object/from16 v30, v13

    move-object/from16 v29, v14

    goto :goto_11

    :catchall_3
    move-exception v0

    move-object/from16 v27, v11

    move-object/from16 v28, v12

    goto :goto_e

    :cond_17
    :goto_d
    move-object/from16 v24, v6

    move-object/from16 v27, v11

    move-object/from16 v28, v12

    if-eqz v4, :cond_18

    .line 186
    array-length v6, v4
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_4

    int-to-long v11, v6

    goto :goto_f

    :catchall_4
    move-exception v0

    :goto_e
    move-object v1, v0

    move-object/from16 v17, v7

    move-object v5, v10

    goto/16 :goto_a

    :cond_18
    :try_start_14
    invoke-virtual {v9}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v11
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_6

    :goto_f
    if-eqz v4, :cond_19

    .line 189
    :try_start_15
    new-instance v6, Ljava/util/zip/CRC32;

    invoke-direct {v6}, Ljava/util/zip/CRC32;-><init>()V

    .line 190
    invoke-virtual {v6, v4}, Ljava/util/zip/CRC32;->update([B)V

    .line 191
    invoke-virtual {v6}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v20
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_4

    goto :goto_10

    .line 193
    :cond_19
    :try_start_16
    invoke-virtual {v9}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v20
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_6

    :goto_10
    move-object/from16 v30, v13

    move-object/from16 v29, v14

    move-wide/from16 v13, v20

    const/4 v6, 0x0

    .line 195
    :try_start_17
    invoke-virtual {v2, v6}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 196
    invoke-virtual {v2, v11, v12}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 197
    invoke-virtual {v2, v11, v12}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 198
    invoke-virtual {v2, v13, v14}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    .line 199
    invoke-virtual/range {v28 .. v28}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->count()J

    move-result-wide v11

    invoke-static {v11, v12, v2, v15}, Lcn/mhook/npatch/ZipUtil;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;)V

    .line 209
    :goto_11
    invoke-virtual {v7, v2}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    if-eqz v4, :cond_1a

    .line 211
    invoke-virtual {v7, v4}, Ljava/util/zip/ZipOutputStream;->write([B)V

    const/4 v6, 0x0

    goto :goto_13

    .line 213
    :cond_1a
    invoke-virtual {v10, v9}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v2

    .line 215
    :goto_12
    invoke-virtual {v2, v5}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v6, -0x1

    if-eq v4, v6, :cond_1b

    const/4 v6, 0x0

    invoke-virtual {v7, v5, v6, v4}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    goto :goto_12

    :cond_1b
    const/4 v6, 0x0

    .line 216
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 218
    :goto_13
    invoke-virtual {v7}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_5

    move-object/from16 v2, p2

    move-object/from16 v4, v17

    move-object/from16 v6, v24

    move-object/from16 v11, v27

    move-object/from16 v12, v28

    move-object/from16 v14, v29

    move-object/from16 v13, v30

    goto/16 :goto_9

    :catchall_5
    move-exception v0

    goto :goto_15

    :catchall_6
    move-exception v0

    goto :goto_14

    :catchall_7
    move-exception v0

    move-object/from16 v27, v11

    move-object/from16 v28, v12

    :goto_14
    move-object/from16 v29, v14

    :goto_15
    move-object v1, v0

    move-object/from16 v17, v7

    move-object v5, v10

    :goto_16
    move-object/from16 v4, v29

    goto/16 :goto_1c

    :cond_1c
    move-object/from16 p2, v2

    move-object/from16 v24, v6

    move-object/from16 v27, v11

    move-object/from16 v28, v12

    move-object/from16 v30, v13

    move-object/from16 v29, v14

    .line 220
    :try_start_18
    invoke-virtual/range {v28 .. v28}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->count()J

    move-result-wide v21
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_11

    const/16 v20, 0x1

    move-object/from16 v17, v7

    :try_start_19
    invoke-static/range {v17 .. v22}, Lcn/mhook/npatch/FuxInjector;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[BZJ)V

    .line 228
    const-string v5, "fux/runtime.bin"

    invoke-virtual/range {v28 .. v28}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->count()J

    move-result-wide v8
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_10

    const/4 v7, 0x1

    move-object/from16 v4, v17

    move-object/from16 v6, v24

    :try_start_1a
    invoke-static/range {v4 .. v9}, Lcn/mhook/npatch/FuxInjector;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[BZJ)V

    .line 229
    invoke-virtual/range {v28 .. v28}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->count()J

    move-result-wide v5

    move-object/from16 v2, v25

    invoke-static {v4, v2, v1, v5, v6}, Lcn/mhook/npatch/FuxInjector;->writeFileEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/File;J)V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_f

    if-eqz p2, :cond_1d

    .line 231
    :try_start_1b
    const-string v8, "lib/arm64-v8a/libfux_abi_guard.so"

    .line 232
    invoke-virtual/range {v28 .. v28}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->count()J

    move-result-wide v11
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_9

    move-object v5, v10

    const/4 v10, 0x0

    move-object/from16 v9, p2

    move-object v7, v4

    .line 231
    :try_start_1c
    invoke-static/range {v7 .. v12}, Lcn/mhook/npatch/FuxInjector;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[BZJ)V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_8

    move-object/from16 v17, v7

    goto :goto_18

    :catchall_8
    move-exception v0

    move-object/from16 v17, v7

    goto :goto_17

    :catchall_9
    move-exception v0

    move-object/from16 v17, v4

    move-object v5, v10

    :goto_17
    move-object v1, v0

    goto :goto_16

    :cond_1d
    move-object/from16 v17, v4

    move-object v5, v10

    .line 234
    :goto_18
    :try_start_1d
    invoke-virtual/range {v17 .. v17}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_e

    :try_start_1e
    invoke-virtual/range {v28 .. v28}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->close()V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_d

    :try_start_1f
    invoke-virtual/range {v27 .. v27}, Ljava/io/FileOutputStream;->close()V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_c

    :try_start_20
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->close()V

    if-eqz v3, :cond_1e

    .line 239
    const-string/jumbo v4, "\u6570\u636e\u590d\u7528\u4f18\u5316..."

    invoke-interface {v3, v4}, Lcn/mhook/npatch/FuxInjector$Progress;->log(Ljava/lang/String;)V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_b

    :cond_1e
    move-object/from16 v4, v29

    move-object/from16 v5, v30

    const/4 v6, 0x1

    .line 240
    :try_start_21
    invoke-static {v5, v4, v2, v6}, Lcn/mhook/npatch/MultiplexOptimizer;->optimize(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v2

    const-wide/16 v6, 0x400

    if-eq v2, v5, :cond_21

    .line 242
    invoke-static {v2, v1}, Lcn/mhook/npatch/FuxInjector;->verifyMultiplexed(Ljava/io/File;Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_20

    if-eqz v3, :cond_1f

    .line 244
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "\u6570\u636e\u590d\u7528\u5b8c\u6210: "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 245
    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v8

    div-long/2addr v8, v6

    div-long/2addr v8, v6

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " MB -> "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 246
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v8

    div-long/2addr v8, v6

    div-long/2addr v8, v6

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " MB"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 244
    invoke-interface {v3, v1}, Lcn/mhook/npatch/FuxInjector$Progress;->log(Ljava/lang/String;)V

    :cond_1f
    move-object v13, v2

    goto :goto_19

    :cond_20
    if-eqz v3, :cond_21

    .line 248
    const-string/jumbo v1, "\u6570\u636e\u590d\u7528\u6821\u9a8c\u672a\u901a\u8fc7\uff08\u5185\u5d4c\u5305\u5b8c\u6574\u6027/\u5bf9\u9f50\uff09\uff0c\u56de\u9000\u672a\u4f18\u5316\u5305"

    invoke-interface {v3, v1}, Lcn/mhook/npatch/FuxInjector$Progress;->log(Ljava/lang/String;)V

    :cond_21
    move-object v13, v5

    :goto_19
    if-eqz v3, :cond_22

    .line 253
    const-string v1, "V2/V3 \u91cd\u7b7e..."

    invoke-interface {v3, v1}, Lcn/mhook/npatch/FuxInjector$Progress;->log(Ljava/lang/String;)V

    .line 254
    :cond_22
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    move-object/from16 v5, v16

    invoke-direct {v1, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 255
    new-instance v2, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v8

    move-object/from16 v9, p5

    invoke-direct {v2, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 256
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_23

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v8

    if-nez v8, :cond_24

    .line 257
    :cond_23
    invoke-static {v0, v5}, Lcn/mhook/npatch/FuxInjector;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v5

    .line 258
    invoke-static {v0, v9}, Lcn/mhook/npatch/FuxInjector;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v5, :cond_27

    if-eqz v0, :cond_27

    .line 260
    invoke-static {v1, v5}, Lcn/mhook/npatch/FuxInjector;->writeFile(Ljava/io/File;[B)V

    .line 261
    invoke-static {v2, v0}, Lcn/mhook/npatch/FuxInjector;->writeFile(Ljava/io/File;[B)V

    .line 263
    :cond_24
    new-instance v0, Lcn/mhook/npatch/DerSignatureKey;

    invoke-direct {v0, v1, v2}, Lcn/mhook/npatch/DerSignatureKey;-><init>(Ljava/io/File;Ljava/io/File;)V

    const/4 v1, 0x1

    invoke-static {v13, v0, v1, v1}, Lbin/mt/apksign/V2V3SchemeSigner;->sign(Ljava/io/File;Lbin/mt/apksign/key/SignatureKey;ZZ)V

    .line 264
    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_25

    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_25

    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_25
    move-object/from16 v2, p3

    .line 265
    invoke-static {v13, v2}, Lcn/mhook/npatch/FuxInjector;->copyFile(Ljava/io/File;Ljava/io/File;)V

    if-eqz v3, :cond_26

    .line 266
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Fux \u65b9\u6848\u5b8c\u6210: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 267
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v8

    div-long/2addr v8, v6

    div-long/2addr v8, v6

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " MB)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 266
    invoke-interface {v3, v0}, Lcn/mhook/npatch/FuxInjector$Progress;->log(Ljava/lang/String;)V
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_22

    .line 270
    :cond_26
    :try_start_22
    invoke-static {v4}, Lcn/mhook/npatch/FuxInjector;->deleteRec(Ljava/io/File;)V
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_a

    :catchall_a
    return-object v2

    .line 259
    :cond_27
    :try_start_23
    new-instance v0, Ljava/lang/Exception;

    const-string/jumbo v1, "\u7f3a\u5c11 mHook \u7b7e\u540d\u6750\u6599"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_22

    :catchall_b
    move-exception v0

    move-object/from16 v4, v29

    goto/16 :goto_28

    :catchall_c
    move-exception v0

    move-object/from16 v4, v29

    goto/16 :goto_22

    :catchall_d
    move-exception v0

    move-object/from16 v4, v29

    goto :goto_20

    :catchall_e
    move-exception v0

    move-object/from16 v4, v29

    goto :goto_1e

    :catchall_f
    move-exception v0

    move-object/from16 v17, v4

    goto :goto_1a

    :catchall_10
    move-exception v0

    goto :goto_1a

    :catchall_11
    move-exception v0

    move-object/from16 v17, v7

    :goto_1a
    move-object v5, v10

    move-object/from16 v4, v29

    goto :goto_1b

    :catchall_12
    move-exception v0

    move-object/from16 v17, v7

    move-object v5, v10

    move-object/from16 v27, v11

    move-object/from16 v28, v12

    move-object v4, v14

    :goto_1b
    move-object v1, v0

    .line 160
    :goto_1c
    :try_start_24
    invoke-virtual/range {v17 .. v17}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_13

    goto :goto_1d

    :catchall_13
    move-exception v0

    :try_start_25
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1d
    throw v1
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_14

    :catchall_14
    move-exception v0

    goto :goto_1e

    :catchall_15
    move-exception v0

    move-object v5, v10

    move-object/from16 v27, v11

    move-object/from16 v28, v12

    move-object v4, v14

    :goto_1e
    move-object v1, v0

    :try_start_26
    invoke-virtual/range {v28 .. v28}, Lcn/mhook/npatch/ZipUtil$CountingOutputStream;->close()V
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_16

    goto :goto_1f

    :catchall_16
    move-exception v0

    :try_start_27
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1f
    throw v1
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_17

    :catchall_17
    move-exception v0

    goto :goto_20

    :catchall_18
    move-exception v0

    move-object v5, v10

    move-object/from16 v27, v11

    move-object v4, v14

    :goto_20
    move-object v1, v0

    :try_start_28
    invoke-virtual/range {v27 .. v27}, Ljava/io/FileOutputStream;->close()V
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_19

    goto :goto_21

    :catchall_19
    move-exception v0

    :try_start_29
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_21
    throw v1
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_1a

    :catchall_1a
    move-exception v0

    goto :goto_22

    :catchall_1b
    move-exception v0

    move-object v5, v10

    move-object v4, v14

    :goto_22
    move-object v1, v0

    :try_start_2a
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_1c

    goto :goto_23

    :catchall_1c
    move-exception v0

    :try_start_2b
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_23
    throw v1

    :cond_28
    move-object v4, v14

    .line 155
    new-instance v0, Ljava/lang/Exception;

    const-string/jumbo v1, "\u7f3a\u5c11 fux/appentry.dex"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_22

    :catchall_1d
    move-exception v0

    move-object v4, v14

    move-object v1, v0

    .line 139
    :goto_24
    :try_start_2c
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2c
    .catchall {:try_start_2c .. :try_end_2c} :catchall_1e

    goto :goto_25

    :catchall_1e
    move-exception v0

    :try_start_2d
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_25
    throw v1

    :cond_29
    move-object v4, v14

    .line 93
    new-instance v0, Ljava/lang/Exception;

    const-string/jumbo v1, "\u65e0\u6cd5\u8bfb\u53d6\u539f\u5305\u7b7e\u540d\u8bc1\u4e66"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2a
    move-object v4, v14

    .line 77
    new-instance v0, Ljava/lang/Exception;

    const-string/jumbo v1, "\u65e0\u6cd5\u8bfb\u53d6\u5305\u540d"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2d
    .catchall {:try_start_2d .. :try_end_2d} :catchall_22

    :cond_2b
    move-object v4, v14

    .line 73
    :try_start_2e
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "no AndroidManifest.xml"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2e
    .catchall {:try_start_2e .. :try_end_2e} :catchall_1f

    :catchall_1f
    move-exception v0

    goto :goto_26

    :catchall_20
    move-exception v0

    move-object v4, v14

    :goto_26
    move-object v1, v0

    .line 71
    :try_start_2f
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2f
    .catchall {:try_start_2f .. :try_end_2f} :catchall_21

    goto :goto_27

    :catchall_21
    move-exception v0

    :try_start_30
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_27
    throw v1
    :try_end_30
    .catchall {:try_start_30 .. :try_end_30} :catchall_22

    :catchall_22
    move-exception v0

    goto :goto_28

    :catchall_23
    move-exception v0

    move-object v4, v14

    .line 270
    :goto_28
    :try_start_31
    invoke-static {v4}, Lcn/mhook/npatch/FuxInjector;->deleteRec(Ljava/io/File;)V
    :try_end_31
    .catchall {:try_start_31 .. :try_end_31} :catchall_24

    .line 271
    :catchall_24
    throw v0
.end method

.method private static randomBytes(I)[B
    .locals 1

    .line 505
    new-array p0, p0, [B

    .line 506
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v0, p0}, Ljava/security/SecureRandom;->nextBytes([B)V

    return-object p0
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 475
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v1, 0x10000

    .line 476
    new-array v1, v1, [B

    .line 478
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 479
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static readAsset(Landroid/content/Context;Ljava/lang/String;)[B
    .locals 0

    .line 467
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 468
    :try_start_1
    invoke-static {p0}, Lcn/mhook/npatch/FuxInjector;->readAll(Ljava/io/InputStream;)[B

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_0

    .line 469
    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_0
    return-object p1

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_1

    .line 467
    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static sha256([B)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 511
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    return-object p0
.end method

.method private static sha256Asset(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 525
    invoke-static {p0, p1}, Lcn/mhook/npatch/FuxInjector;->readAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object p0

    if-eqz p0, :cond_0

    .line 527
    invoke-static {p0}, Lcn/mhook/npatch/FuxInjector;->sha256([B)[B

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/npatch/FuxInjector;->hexLower([B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 526
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u7f3a\u5c11\u8d44\u6e90 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static sha256File(Ljava/io/File;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 515
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 516
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 p0, 0x10000

    .line 517
    :try_start_0
    new-array p0, p0, [B

    .line 519
    :goto_0
    invoke-virtual {v1, p0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v3, v2}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 520
    :cond_0
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 521
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/npatch/FuxInjector;->hexLower([B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    .line 516
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method

.method private static sha256Hex([B)Ljava/lang/String;
    .locals 5

    .line 563
    :try_start_0
    invoke-static {p0}, Lcn/mhook/npatch/FuxInjector;->sha256([B)[B

    move-result-object p0

    .line 564
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 565
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    const-string v4, "%02x"

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 566
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 568
    :catch_0
    const-string p0, ""

    return-object p0
.end method

.method private static sha256Stream(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 531
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    const/high16 v1, 0x10000

    .line 532
    new-array v1, v1, [B

    .line 534
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_0

    .line 535
    :cond_0
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/npatch/FuxInjector;->hexLower([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static verifyMultiplexed(Ljava/io/File;Ljava/io/File;)Z
    .locals 10

    const/4 v0, 0x0

    .line 544
    :try_start_0
    new-instance v1, Lbin/zip/ZipFile;

    invoke-direct {v1, p0}, Lbin/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 545
    :try_start_1
    const-string p0, "fux/source.apk"

    invoke-virtual {v1, p0}, Lbin/zip/ZipFile;->getEntry(Ljava/lang/String;)Lbin/zip/ZipEntry;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p0, :cond_0

    .line 556
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Lbin/zip/ZipFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return v0

    .line 547
    :cond_0
    :try_start_3
    invoke-virtual {v1, p0}, Lbin/zip/ZipFile;->getInputStream(Lbin/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/npatch/FuxInjector;->sha256Stream(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    .line 548
    invoke-static {p1}, Lcn/mhook/npatch/FuxInjector;->sha256File(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    .line 549
    :cond_1
    invoke-virtual {v1}, Lbin/zip/ZipFile;->getEntries()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lbin/zip/ZipEntry;

    .line 550
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getMethod()I

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_1

    .line 551
    :cond_3
    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    .line 552
    const-string v3, "resources.arsc"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-wide/16 v4, 0x0

    if-eqz v3, :cond_4

    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getDataOffset()J

    move-result-wide v6

    const-wide/16 v8, 0x4

    rem-long/2addr v6, v8

    cmp-long v3, v6, v4

    if-eqz v3, :cond_4

    goto :goto_0

    .line 553
    :cond_4
    const-string v3, ".so"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p1}, Lbin/zip/ZipEntry;->getDataOffset()J

    move-result-wide v2

    const-wide/16 v6, 0x1000

    rem-long/2addr v2, v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    cmp-long p1, v2, v4

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_5
    const/4 p0, 0x1

    .line 556
    :try_start_4
    invoke-virtual {v1}, Lbin/zip/ZipFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    return p0

    :catchall_0
    move-exception p0

    .line 544
    :try_start_5
    invoke-virtual {v1}, Lbin/zip/ZipFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    return v0
.end method

.method private static writeBE32(Ljava/io/ByteArrayOutputStream;I)V
    .locals 1

    shr-int/lit8 v0, p1, 0x18

    and-int/lit16 v0, v0, 0xff

    .line 594
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    .line 595
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    .line 596
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 p1, p1, 0xff

    .line 597
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void
.end method

.method private static writeBE64(Ljava/io/ByteArrayOutputStream;J)V
    .locals 5

    const/4 v0, 0x7

    :goto_0
    if-ltz v0, :cond_0

    mul-int/lit8 v1, v0, 0x8

    shr-long v1, p1, v1

    const-wide/16 v3, 0xff

    and-long/2addr v1, v3

    long-to-int v1, v1

    .line 601
    invoke-virtual {p0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;[BZJ)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 423
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    if-eqz p3, :cond_0

    const/16 p1, 0x8

    .line 425
    invoke-virtual {v0, p1}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 426
    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 427
    invoke-virtual {p0, p2}, Ljava/util/zip/ZipOutputStream;->write([B)V

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 429
    invoke-virtual {v0, p3}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 430
    array-length p3, p2

    int-to-long v1, p3

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 431
    array-length p3, p2

    int-to-long v1, p3

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 432
    new-instance p3, Ljava/util/zip/CRC32;

    invoke-direct {p3}, Ljava/util/zip/CRC32;-><init>()V

    .line 433
    invoke-virtual {p3, p2}, Ljava/util/zip/CRC32;->update([B)V

    .line 434
    invoke-virtual {p3}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    const/4 p3, 0x1

    .line 435
    invoke-static {p4, p5, v0, p1, p3}, Lcn/mhook/npatch/ZipUtil;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;Z)V

    .line 436
    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 437
    invoke-virtual {p0, p2}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 439
    :goto_0
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    return-void
.end method

.method private static writeFile(Ljava/io/File;[B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 483
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 484
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 485
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_0
    move-exception p0

    .line 483
    :try_start_1
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method private static writeFileEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/File;J)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 443
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 444
    invoke-virtual {v0, v1}, Ljava/util/zip/ZipEntry;->setMethod(I)V

    .line 445
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 446
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/util/zip/ZipEntry;->setCompressedSize(J)V

    .line 447
    new-instance v2, Ljava/util/zip/CRC32;

    invoke-direct {v2}, Ljava/util/zip/CRC32;-><init>()V

    .line 448
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 v4, 0x10000

    .line 449
    :try_start_0
    new-array v5, v4, [B

    .line 451
    :goto_0
    invoke-virtual {v3, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_0

    invoke-virtual {v2, v5, v1, v6}, Ljava/util/zip/CRC32;->update([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    goto :goto_0

    .line 452
    :cond_0
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 453
    invoke-virtual {v2}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/util/zip/ZipEntry;->setCrc(J)V

    .line 454
    invoke-static {p3, p4, v0, p1}, Lcn/mhook/npatch/ZipUtil;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;)V

    .line 455
    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 456
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 457
    :try_start_1
    new-array p2, v4, [B

    .line 459
    :goto_1
    invoke-virtual {p1, p2}, Ljava/io/InputStream;->read([B)I

    move-result p3

    if-eq p3, v7, :cond_1

    invoke-virtual {p0, p2, v1, p3}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 460
    :cond_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 461
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    return-void

    :catchall_0
    move-exception p0

    .line 456
    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0

    :catchall_2
    move-exception p0

    .line 448
    :try_start_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0
.end method
