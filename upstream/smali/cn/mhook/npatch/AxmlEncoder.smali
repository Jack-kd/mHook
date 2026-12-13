.class public final Lcn/mhook/npatch/AxmlEncoder;
.super Ljava/lang/Object;
.source "AxmlEncoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/npatch/AxmlEncoder$Node;,
        Lcn/mhook/npatch/AxmlEncoder$Attr;
    }
.end annotation


# static fields
.field private static final ANDROID_NS:Ljava/lang/String; = "http://schemas.android.com/apk/res/android"

.field private static final ATTR_FACTORY:Ljava/lang/String; = "appComponentFactory"

.field private static final ATTR_HAS_CODE:Ljava/lang/String; = "hasCode"

.field private static final ATTR_MIN_SDK:Ljava/lang/String; = "minSdkVersion"

.field private static final NONE:I = -0x1

.field private static final RID_FACTORY:I = 0x101057a

.field private static final RID_HAS_CODE:I = 0x101000c

.field private static final RID_MIN_SDK:I = 0x101020c

.field private static final TAG_APPLICATION:Ljava/lang/String; = "application"

.field private static final TAG_MANIFEST:Ljava/lang/String; = "manifest"

.field private static final TAG_USES_SDK:Ljava/lang/String; = "uses-sdk"

.field private static final TYPE_END:I = 0x103

.field private static final TYPE_NS_END:I = 0x101

.field private static final TYPE_NS_START:I = 0x100

.field private static final TYPE_RESOURCE_MAP:I = 0x180

.field private static final TYPE_START:I = 0x102


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(Ljava/util/List;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 494
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private static encode(Ljava/util/List;Ljava/util/Map;)[B
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/mhook/npatch/AxmlEncoder$Node;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)[B"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    .line 358
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 359
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 360
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/16 v5, 0x101

    const/16 v6, 0x103

    const/16 v7, 0x102

    const/16 v8, 0x100

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcn/mhook/npatch/AxmlEncoder$Node;

    .line 361
    iget v9, v4, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    if-eq v9, v8, :cond_4

    iget v8, v4, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    if-ne v8, v5, :cond_1

    goto :goto_3

    .line 364
    :cond_1
    iget v5, v4, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    if-ne v5, v7, :cond_3

    .line 365
    iget-object v5, v4, Lcn/mhook/npatch/AxmlEncoder$Node;->name:Ljava/lang/String;

    invoke-static {v2, v5}, Lcn/mhook/npatch/AxmlEncoder;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 366
    iget-object v4, v4, Lcn/mhook/npatch/AxmlEncoder$Node;->attrs:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcn/mhook/npatch/AxmlEncoder$Attr;

    .line 367
    iget-object v6, v5, Lcn/mhook/npatch/AxmlEncoder$Attr;->name:Ljava/lang/String;

    invoke-static {v0, v6}, Lcn/mhook/npatch/AxmlEncoder;->rid(Ljava/util/Map;Ljava/lang/String;)I

    move-result v6

    if-eqz v6, :cond_2

    .line 368
    iget-object v6, v5, Lcn/mhook/npatch/AxmlEncoder$Attr;->name:Ljava/lang/String;

    invoke-static {v1, v6}, Lcn/mhook/npatch/AxmlEncoder;->add(Ljava/util/List;Ljava/lang/String;)V

    goto :goto_2

    .line 370
    :cond_2
    iget-object v6, v5, Lcn/mhook/npatch/AxmlEncoder$Attr;->name:Ljava/lang/String;

    invoke-static {v2, v6}, Lcn/mhook/npatch/AxmlEncoder;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 372
    :goto_2
    iget-object v6, v5, Lcn/mhook/npatch/AxmlEncoder$Attr;->raw:Ljava/lang/String;

    invoke-static {v2, v6}, Lcn/mhook/npatch/AxmlEncoder;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 373
    iget-object v5, v5, Lcn/mhook/npatch/AxmlEncoder$Attr;->value:Ljava/lang/String;

    invoke-static {v2, v5}, Lcn/mhook/npatch/AxmlEncoder;->add(Ljava/util/List;Ljava/lang/String;)V

    goto :goto_1

    .line 375
    :cond_3
    iget v5, v4, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    if-ne v5, v6, :cond_0

    .line 376
    iget-object v4, v4, Lcn/mhook/npatch/AxmlEncoder$Node;->name:Ljava/lang/String;

    invoke-static {v2, v4}, Lcn/mhook/npatch/AxmlEncoder;->add(Ljava/util/List;Ljava/lang/String;)V

    goto :goto_0

    .line 362
    :cond_4
    :goto_3
    iget-object v5, v4, Lcn/mhook/npatch/AxmlEncoder$Node;->prefix:Ljava/lang/String;

    invoke-static {v2, v5}, Lcn/mhook/npatch/AxmlEncoder;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 363
    iget-object v4, v4, Lcn/mhook/npatch/AxmlEncoder$Node;->uri:Ljava/lang/String;

    invoke-static {v2, v4}, Lcn/mhook/npatch/AxmlEncoder;->add(Ljava/util/List;Ljava/lang/String;)V

    goto :goto_0

    .line 380
    :cond_5
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 381
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_6
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 382
    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_6

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 384
    :cond_7
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const/4 v4, 0x0

    move v9, v4

    .line 385
    :goto_5
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_8

    .line 386
    invoke-interface {v3, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v2, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    .line 390
    :cond_8
    new-instance v9, Ljava/io/ByteArrayOutputStream;

    const/16 v10, 0x1000

    invoke-direct {v9, v10}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 391
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_6
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const/4 v12, 0x3

    const/16 v13, 0x8

    if-eqz v11, :cond_11

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcn/mhook/npatch/AxmlEncoder$Node;

    .line 392
    iget v15, v11, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    const/16 v6, 0x10

    if-eq v15, v8, :cond_f

    iget v15, v11, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    if-ne v15, v5, :cond_9

    goto/16 :goto_a

    .line 400
    :cond_9
    iget v15, v11, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    if-ne v15, v7, :cond_e

    .line 401
    new-instance v15, Ljava/io/ByteArrayOutputStream;

    iget-object v5, v11, Lcn/mhook/npatch/AxmlEncoder$Node;->attrs:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    const/16 v8, 0x14

    mul-int/2addr v5, v8

    invoke-direct {v15, v5}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 402
    iget-object v5, v11, Lcn/mhook/npatch/AxmlEncoder$Node;->attrs:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v8, v16

    check-cast v8, Lcn/mhook/npatch/AxmlEncoder$Attr;

    .line 403
    iget-object v14, v8, Lcn/mhook/npatch/AxmlEncoder$Attr;->ns:Ljava/lang/String;

    invoke-static {v2, v14}, Lcn/mhook/npatch/AxmlEncoder;->idx(Ljava/util/Map;Ljava/lang/String;)I

    move-result v14

    invoke-static {v15, v14}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    .line 404
    iget-object v14, v8, Lcn/mhook/npatch/AxmlEncoder$Attr;->name:Ljava/lang/String;

    invoke-static {v2, v14}, Lcn/mhook/npatch/AxmlEncoder;->idx(Ljava/util/Map;Ljava/lang/String;)I

    move-result v14

    invoke-static {v15, v14}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    .line 406
    iget-object v14, v8, Lcn/mhook/npatch/AxmlEncoder$Attr;->raw:Ljava/lang/String;

    if-eqz v14, :cond_a

    iget-object v14, v8, Lcn/mhook/npatch/AxmlEncoder$Attr;->raw:Ljava/lang/String;

    goto :goto_8

    :cond_a
    iget v14, v8, Lcn/mhook/npatch/AxmlEncoder$Attr;->type:I

    if-ne v14, v12, :cond_b

    iget-object v14, v8, Lcn/mhook/npatch/AxmlEncoder$Attr;->value:Ljava/lang/String;

    goto :goto_8

    :cond_b
    const/4 v14, 0x0

    .line 407
    :goto_8
    invoke-static {v2, v14}, Lcn/mhook/npatch/AxmlEncoder;->idx(Ljava/util/Map;Ljava/lang/String;)I

    move-result v14

    invoke-static {v15, v14}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    .line 408
    invoke-static {v15, v13}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    .line 409
    invoke-virtual {v15, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 410
    iget v14, v8, Lcn/mhook/npatch/AxmlEncoder$Attr;->type:I

    invoke-virtual {v15, v14}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 411
    iget v14, v8, Lcn/mhook/npatch/AxmlEncoder$Attr;->type:I

    if-ne v14, v12, :cond_c

    .line 412
    iget-object v8, v8, Lcn/mhook/npatch/AxmlEncoder$Attr;->value:Ljava/lang/String;

    invoke-static {v2, v8}, Lcn/mhook/npatch/AxmlEncoder;->idx(Ljava/util/Map;Ljava/lang/String;)I

    move-result v8

    invoke-static {v15, v8}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    goto :goto_9

    .line 414
    :cond_c
    iget v8, v8, Lcn/mhook/npatch/AxmlEncoder$Attr;->data:I

    invoke-static {v15, v8}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    :goto_9
    const/16 v8, 0x14

    goto :goto_7

    .line 417
    :cond_d
    invoke-virtual {v15}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    .line 418
    invoke-static {v9, v7}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    .line 419
    invoke-static {v9, v6}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    .line 420
    array-length v6, v5

    add-int/lit8 v6, v6, 0x24

    invoke-static {v9, v6}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    .line 421
    iget v6, v11, Lcn/mhook/npatch/AxmlEncoder$Node;->line:I

    invoke-static {v9, v6}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    const/4 v6, -0x1

    .line 422
    invoke-static {v9, v6}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    .line 423
    iget-object v6, v11, Lcn/mhook/npatch/AxmlEncoder$Node;->ns:Ljava/lang/String;

    invoke-static {v2, v6}, Lcn/mhook/npatch/AxmlEncoder;->idx(Ljava/util/Map;Ljava/lang/String;)I

    move-result v6

    invoke-static {v9, v6}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    .line 424
    iget-object v6, v11, Lcn/mhook/npatch/AxmlEncoder$Node;->name:Ljava/lang/String;

    invoke-static {v2, v6}, Lcn/mhook/npatch/AxmlEncoder;->idx(Ljava/util/Map;Ljava/lang/String;)I

    move-result v6

    invoke-static {v9, v6}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    const/16 v6, 0x14

    .line 425
    invoke-static {v9, v6}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    .line 426
    invoke-static {v9, v6}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    .line 427
    iget-object v6, v11, Lcn/mhook/npatch/AxmlEncoder$Node;->attrs:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    invoke-static {v9, v6}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    .line 428
    invoke-static {v9, v4}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    .line 429
    invoke-static {v9, v4}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    .line 430
    invoke-static {v9, v4}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    .line 431
    invoke-virtual {v9, v5}, Ljava/io/ByteArrayOutputStream;->write([B)V

    const/16 v8, 0x103

    goto :goto_b

    .line 432
    :cond_e
    iget v5, v11, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    const/16 v8, 0x103

    if-ne v5, v8, :cond_10

    .line 433
    invoke-static {v9, v8}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    .line 434
    invoke-static {v9, v6}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    const/16 v5, 0x18

    .line 435
    invoke-static {v9, v5}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    .line 436
    iget v5, v11, Lcn/mhook/npatch/AxmlEncoder$Node;->line:I

    invoke-static {v9, v5}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    const/4 v6, -0x1

    .line 437
    invoke-static {v9, v6}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    .line 438
    iget-object v5, v11, Lcn/mhook/npatch/AxmlEncoder$Node;->ns:Ljava/lang/String;

    invoke-static {v2, v5}, Lcn/mhook/npatch/AxmlEncoder;->idx(Ljava/util/Map;Ljava/lang/String;)I

    move-result v5

    invoke-static {v9, v5}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    .line 439
    iget-object v5, v11, Lcn/mhook/npatch/AxmlEncoder$Node;->name:Ljava/lang/String;

    invoke-static {v2, v5}, Lcn/mhook/npatch/AxmlEncoder;->idx(Ljava/util/Map;Ljava/lang/String;)I

    move-result v5

    invoke-static {v9, v5}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    goto :goto_b

    :cond_f
    :goto_a
    const/16 v8, 0x103

    .line 393
    iget v5, v11, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    invoke-static {v9, v5}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    .line 394
    invoke-static {v9, v6}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    const/16 v5, 0x18

    .line 395
    invoke-static {v9, v5}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    const/4 v5, 0x1

    .line 396
    invoke-static {v9, v5}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    const/4 v6, -0x1

    .line 397
    invoke-static {v9, v6}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    .line 398
    iget-object v5, v11, Lcn/mhook/npatch/AxmlEncoder$Node;->prefix:Ljava/lang/String;

    invoke-static {v2, v5}, Lcn/mhook/npatch/AxmlEncoder;->idx(Ljava/util/Map;Ljava/lang/String;)I

    move-result v5

    invoke-static {v9, v5}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    .line 399
    iget-object v5, v11, Lcn/mhook/npatch/AxmlEncoder$Node;->uri:Ljava/lang/String;

    invoke-static {v2, v5}, Lcn/mhook/npatch/AxmlEncoder;->idx(Ljava/util/Map;Ljava/lang/String;)I

    move-result v5

    invoke-static {v9, v5}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    :cond_10
    :goto_b
    move v6, v8

    const/16 v5, 0x101

    const/16 v8, 0x100

    goto/16 :goto_6

    .line 444
    :cond_11
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 445
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    new-array v6, v5, [I

    move v7, v4

    .line 446
    :goto_c
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_12

    .line 447
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 448
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v10

    aput v10, v6, v7

    .line 449
    const-string v10, "UTF-8"

    invoke-virtual {v8, v10}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v10

    .line 450
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    invoke-static {v2, v8}, Lcn/mhook/npatch/AxmlEncoder;->writeLen8(Ljava/io/ByteArrayOutputStream;I)V

    .line 451
    array-length v8, v10

    invoke-static {v2, v8}, Lcn/mhook/npatch/AxmlEncoder;->writeLen8(Ljava/io/ByteArrayOutputStream;I)V

    .line 452
    invoke-virtual {v2, v10}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 453
    invoke-virtual {v2, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_c

    .line 455
    :cond_12
    :goto_d
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v7

    rem-int/lit8 v7, v7, 0x4

    if-eqz v7, :cond_13

    invoke-virtual {v2, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_d

    .line 456
    :cond_13
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 458
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    mul-int/lit8 v7, v7, 0x4

    const/16 v8, 0x1c

    add-int/2addr v7, v8

    .line 459
    array-length v10, v2

    add-int/2addr v10, v7

    .line 460
    new-instance v11, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v11, v10}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/4 v14, 0x1

    .line 461
    invoke-static {v11, v14}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    .line 462
    invoke-static {v11, v8}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    .line 463
    invoke-static {v11, v10}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    .line 464
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v11, v3}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    .line 465
    invoke-static {v11, v4}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    const/16 v3, 0x100

    .line 466
    invoke-static {v11, v3}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    .line 467
    invoke-static {v11, v7}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    .line 468
    invoke-static {v11, v4}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    move v3, v4

    :goto_e
    if-ge v3, v5, :cond_14

    .line 469
    aget v7, v6, v3

    invoke-static {v11, v7}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 470
    :cond_14
    invoke-virtual {v11, v2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 473
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    new-array v3, v2, [I

    move v5, v4

    .line 474
    :goto_f
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_15

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v0, v6}, Lcn/mhook/npatch/AxmlEncoder;->rid(Ljava/util/Map;Ljava/lang/String;)I

    move-result v6

    aput v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_f

    .line 475
    :cond_15
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    mul-int/lit8 v1, v2, 0x4

    add-int/2addr v1, v13

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/16 v5, 0x180

    .line 476
    invoke-static {v0, v5}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    .line 477
    invoke-static {v0, v13}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    .line 478
    invoke-static {v0, v1}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    :goto_10
    if-ge v4, v2, :cond_16

    .line 479
    aget v5, v3, v4

    invoke-static {v0, v5}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    .line 481
    :cond_16
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    add-int/2addr v10, v13

    add-int/2addr v10, v1

    .line 482
    array-length v1, v2

    add-int/2addr v10, v1

    .line 483
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1, v10}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 484
    invoke-static {v1, v12}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    .line 485
    invoke-static {v1, v13}, Lcn/mhook/npatch/AxmlEncoder;->w16(Ljava/io/ByteArrayOutputStream;I)V

    .line 486
    invoke-static {v1, v10}, Lcn/mhook/npatch/AxmlEncoder;->w32(Ljava/io/ByteArrayOutputStream;I)V

    .line 487
    invoke-virtual {v11}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 488
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 489
    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 490
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method public static getAppComponentFactory([B)Ljava/lang/String;
    .locals 4

    .line 113
    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 114
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 115
    invoke-static {p0, v0, v1}, Lcn/mhook/npatch/AxmlEncoder;->parse([BLjava/util/Map;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    .line 116
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/mhook/npatch/AxmlEncoder$Node;

    .line 117
    iget v1, v0, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    const/16 v2, 0x102

    if-ne v1, v2, :cond_0

    const-string v1, "application"

    iget-object v2, v0, Lcn/mhook/npatch/AxmlEncoder$Node;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 118
    iget-object v0, v0, Lcn/mhook/npatch/AxmlEncoder$Node;->attrs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/mhook/npatch/AxmlEncoder$Attr;

    .line 119
    const-string v2, "appComponentFactory"

    iget-object v3, v1, Lcn/mhook/npatch/AxmlEncoder$Attr;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 120
    iget-object p0, v1, Lcn/mhook/npatch/AxmlEncoder$Attr;->value:Ljava/lang/String;

    if-eqz p0, :cond_2

    iget-object p0, v1, Lcn/mhook/npatch/AxmlEncoder$Attr;->value:Ljava/lang/String;

    return-object p0

    :cond_2
    iget-object p0, v1, Lcn/mhook/npatch/AxmlEncoder$Attr;->raw:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getPackageName([B)Ljava/lang/String;
    .locals 4

    .line 133
    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 134
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 135
    invoke-static {p0, v0, v1}, Lcn/mhook/npatch/AxmlEncoder;->parse([BLjava/util/Map;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    .line 136
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/mhook/npatch/AxmlEncoder$Node;

    .line 137
    iget v1, v0, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    const/16 v2, 0x102

    if-ne v1, v2, :cond_0

    const-string v1, "manifest"

    iget-object v2, v0, Lcn/mhook/npatch/AxmlEncoder$Node;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 138
    iget-object v0, v0, Lcn/mhook/npatch/AxmlEncoder$Node;->attrs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/mhook/npatch/AxmlEncoder$Attr;

    .line 139
    const-string v2, "package"

    iget-object v3, v1, Lcn/mhook/npatch/AxmlEncoder$Attr;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 140
    iget-object p0, v1, Lcn/mhook/npatch/AxmlEncoder$Attr;->value:Ljava/lang/String;

    if-eqz p0, :cond_2

    iget-object p0, v1, Lcn/mhook/npatch/AxmlEncoder$Attr;->value:Ljava/lang/String;

    return-object p0

    :cond_2
    iget-object p0, v1, Lcn/mhook/npatch/AxmlEncoder$Attr;->raw:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private static idx(Ljava/util/Map;Ljava/lang/String;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    const/4 v0, -0x1

    if-nez p1, :cond_0

    return v0

    .line 499
    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_1

    return v0

    .line 500
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public static inject([BLjava/lang/String;I)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 98
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 99
    invoke-static {p0, v0, v1}, Lcn/mhook/npatch/AxmlEncoder;->parse([BLjava/util/Map;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    const v1, 0x101057a

    .line 101
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "appComponentFactory"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x101000c

    .line 102
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "hasCode"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x101020c

    .line 103
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "minSdkVersion"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    invoke-static {p0, p1, p2}, Lcn/mhook/npatch/AxmlEncoder;->patch(Ljava/util/List;Ljava/lang/String;I)V

    .line 106
    invoke-static {p0, v0}, Lcn/mhook/npatch/AxmlEncoder;->sortAttrs(Ljava/util/List;Ljava/util/Map;)V

    .line 107
    invoke-static {p0, v0}, Lcn/mhook/npatch/AxmlEncoder;->encode(Ljava/util/List;Ljava/util/Map;)[B

    move-result-object p0

    return-object p0
.end method

.method private static intAttr(Ljava/lang/String;Ljava/lang/String;II)Lcn/mhook/npatch/AxmlEncoder$Attr;
    .locals 2

    .line 328
    new-instance v0, Lcn/mhook/npatch/AxmlEncoder$Attr;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcn/mhook/npatch/AxmlEncoder$Attr;-><init>(Lcn/mhook/npatch/AxmlEncoder-IA;)V

    .line 329
    iput-object p0, v0, Lcn/mhook/npatch/AxmlEncoder$Attr;->ns:Ljava/lang/String;

    .line 330
    iput-object p1, v0, Lcn/mhook/npatch/AxmlEncoder$Attr;->name:Ljava/lang/String;

    .line 331
    iput p2, v0, Lcn/mhook/npatch/AxmlEncoder$Attr;->type:I

    .line 332
    iput p3, v0, Lcn/mhook/npatch/AxmlEncoder$Attr;->data:I

    return-object v0
.end method

.method static synthetic lambda$sortAttrs$0(Ljava/util/Map;Lcn/mhook/npatch/AxmlEncoder$Attr;Lcn/mhook/npatch/AxmlEncoder$Attr;)I
    .locals 0

    .line 342
    iget-object p1, p1, Lcn/mhook/npatch/AxmlEncoder$Attr;->name:Ljava/lang/String;

    invoke-static {p0, p1}, Lcn/mhook/npatch/AxmlEncoder;->rid(Ljava/util/Map;Ljava/lang/String;)I

    move-result p1

    iget-object p2, p2, Lcn/mhook/npatch/AxmlEncoder$Attr;->name:Ljava/lang/String;

    invoke-static {p0, p2}, Lcn/mhook/npatch/AxmlEncoder;->rid(Ljava/util/Map;Ljava/lang/String;)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method private static parse([BLjava/util/Map;Ljava/util/List;)Ljava/util/List;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcn/mhook/npatch/AxmlEncoder$Node;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 156
    array-length v2, v0

    const/16 v3, 0x8

    if-lt v2, v3, :cond_11

    const/16 v2, 0xa

    .line 158
    invoke-static {v0, v2}, Lcn/mhook/npatch/AxmlEncoder;->u16([BI)I

    move-result v2

    const/16 v4, 0xc

    .line 159
    invoke-static {v0, v4}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v4

    const/16 v5, 0x10

    .line 160
    invoke-static {v0, v5}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v6

    const/16 v7, 0x18

    .line 161
    invoke-static {v0, v7}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v7

    const/16 v8, 0x1c

    .line 162
    invoke-static {v0, v8}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v8

    const/16 v9, 0x100

    and-int/2addr v7, v9

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v7, :cond_0

    move v7, v10

    goto :goto_0

    :cond_0
    move v7, v11

    .line 165
    :goto_0
    new-array v12, v6, [I

    move v13, v11

    :goto_1
    if-ge v13, v6, :cond_1

    add-int v14, v3, v2

    mul-int/lit8 v15, v13, 0x4

    add-int/2addr v14, v15

    .line 167
    invoke-static {v0, v14}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v14

    aput v14, v12, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    :cond_1
    move v2, v11

    :goto_2
    if-ge v2, v6, :cond_4

    .line 169
    aget v13, v12, v2

    add-int v14, v3, v8

    add-int/2addr v14, v13

    if-eqz v7, :cond_2

    .line 172
    invoke-static {v0, v14}, Lcn/mhook/npatch/AxmlEncoder;->readLen8([BI)[I

    move-result-object v13

    .line 173
    aget v14, v13, v11

    .line 174
    aget v13, v13, v10

    .line 175
    invoke-static {v0, v13}, Lcn/mhook/npatch/AxmlEncoder;->readLen8([BI)[I

    move-result-object v13

    .line 176
    aget v14, v13, v11

    .line 177
    aget v13, v13, v10

    .line 178
    new-instance v15, Ljava/lang/String;

    move/from16 v16, v3

    const-string v3, "UTF-8"

    invoke-direct {v15, v0, v13, v14, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v18, v5

    goto :goto_4

    :cond_2
    move/from16 v16, v3

    .line 180
    invoke-static {v0, v14}, Lcn/mhook/npatch/AxmlEncoder;->readLen16([BI)[I

    move-result-object v3

    .line 181
    aget v13, v3, v11

    .line 182
    aget v3, v3, v10

    .line 183
    new-array v14, v13, [C

    move v15, v11

    :goto_3
    if-ge v15, v13, :cond_3

    mul-int/lit8 v17, v15, 0x2

    move/from16 v18, v5

    add-int v5, v3, v17

    .line 185
    invoke-static {v0, v5}, Lcn/mhook/npatch/AxmlEncoder;->u16([BI)I

    move-result v5

    int-to-char v5, v5

    aput-char v5, v14, v15

    add-int/lit8 v15, v15, 0x1

    move/from16 v5, v18

    goto :goto_3

    :cond_3
    move/from16 v18, v5

    .line 187
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v14}, Ljava/lang/String;-><init>([C)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_4
    add-int/lit8 v2, v2, 0x1

    move/from16 v3, v16

    move/from16 v5, v18

    goto :goto_2

    :cond_4
    move/from16 v16, v3

    move/from16 v18, v5

    .line 191
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    add-int/lit8 v4, v4, 0x8

    :goto_5
    add-int/lit8 v3, v4, 0x8

    .line 194
    array-length v5, v0

    if-gt v3, v5, :cond_10

    .line 195
    invoke-static {v0, v4}, Lcn/mhook/npatch/AxmlEncoder;->u16([BI)I

    move-result v5

    add-int/lit8 v6, v4, 0x2

    .line 196
    invoke-static {v0, v6}, Lcn/mhook/npatch/AxmlEncoder;->u16([BI)I

    move-result v6

    add-int/lit8 v7, v4, 0x4

    .line 197
    invoke-static {v0, v7}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v7

    if-gtz v7, :cond_5

    goto/16 :goto_c

    :cond_5
    const/16 v8, 0x180

    if-ne v5, v8, :cond_8

    sub-int v3, v7, v6

    .line 200
    div-int/lit8 v3, v3, 0x4

    move v5, v11

    :goto_6
    if-ge v5, v3, :cond_7

    add-int v8, v4, v6

    mul-int/lit8 v10, v5, 0x4

    add-int/2addr v8, v10

    .line 203
    invoke-static {v0, v8}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v8

    if-eqz v8, :cond_6

    .line 204
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v10

    if-ge v5, v10, :cond_6

    .line 205
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move-object/from16 v12, p1

    invoke-interface {v12, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    :cond_6
    move-object/from16 v12, p1

    :goto_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    :cond_7
    move-object/from16 v12, p1

    goto/16 :goto_b

    :cond_8
    move-object/from16 v12, p1

    const/4 v8, 0x0

    if-eq v5, v9, :cond_e

    const/16 v10, 0x101

    if-ne v5, v10, :cond_9

    goto/16 :goto_a

    :cond_9
    const/16 v10, 0x102

    if-ne v5, v10, :cond_d

    .line 216
    new-instance v10, Lcn/mhook/npatch/AxmlEncoder$Node;

    invoke-direct {v10, v8}, Lcn/mhook/npatch/AxmlEncoder$Node;-><init>(Lcn/mhook/npatch/AxmlEncoder-IA;)V

    .line 217
    iput v5, v10, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    .line 218
    invoke-static {v0, v3}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v3

    iput v3, v10, Lcn/mhook/npatch/AxmlEncoder$Node;->line:I

    add-int/2addr v6, v4

    .line 219
    invoke-static {v0, v6}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v3

    invoke-static {v1, v3}, Lcn/mhook/npatch/AxmlEncoder;->str(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v10, Lcn/mhook/npatch/AxmlEncoder$Node;->ns:Ljava/lang/String;

    add-int/lit8 v3, v6, 0x4

    .line 220
    invoke-static {v0, v3}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v3

    invoke-static {v1, v3}, Lcn/mhook/npatch/AxmlEncoder;->str(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v10, Lcn/mhook/npatch/AxmlEncoder$Node;->name:Ljava/lang/String;

    add-int/lit8 v3, v6, 0x8

    .line 221
    invoke-static {v0, v3}, Lcn/mhook/npatch/AxmlEncoder;->u16([BI)I

    move-result v3

    add-int/lit8 v5, v6, 0xa

    .line 222
    invoke-static {v0, v5}, Lcn/mhook/npatch/AxmlEncoder;->u16([BI)I

    move-result v5

    add-int/lit8 v13, v6, 0xc

    .line 223
    invoke-static {v0, v13}, Lcn/mhook/npatch/AxmlEncoder;->u16([BI)I

    move-result v13

    move v14, v11

    :goto_8
    if-ge v14, v13, :cond_c

    add-int v15, v6, v3

    mul-int v16, v14, v5

    add-int v15, v15, v16

    .line 226
    new-instance v9, Lcn/mhook/npatch/AxmlEncoder$Attr;

    invoke-direct {v9, v8}, Lcn/mhook/npatch/AxmlEncoder$Attr;-><init>(Lcn/mhook/npatch/AxmlEncoder-IA;)V

    .line 227
    invoke-static {v0, v15}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v11

    invoke-static {v1, v11}, Lcn/mhook/npatch/AxmlEncoder;->str(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v9, Lcn/mhook/npatch/AxmlEncoder$Attr;->ns:Ljava/lang/String;

    add-int/lit8 v11, v15, 0x4

    .line 228
    invoke-static {v0, v11}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v11

    invoke-static {v1, v11}, Lcn/mhook/npatch/AxmlEncoder;->str(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v9, Lcn/mhook/npatch/AxmlEncoder$Attr;->name:Ljava/lang/String;

    add-int/lit8 v11, v15, 0x8

    .line 229
    invoke-static {v0, v11}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v11

    invoke-static {v1, v11}, Lcn/mhook/npatch/AxmlEncoder;->str(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v9, Lcn/mhook/npatch/AxmlEncoder$Attr;->raw:Ljava/lang/String;

    add-int/lit8 v11, v15, 0xf

    .line 230
    aget-byte v11, v0, v11

    and-int/lit16 v11, v11, 0xff

    iput v11, v9, Lcn/mhook/npatch/AxmlEncoder$Attr;->type:I

    add-int/lit8 v15, v15, 0x10

    .line 231
    invoke-static {v0, v15}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v11

    .line 232
    iget v15, v9, Lcn/mhook/npatch/AxmlEncoder$Attr;->type:I

    const/4 v8, 0x3

    if-ne v15, v8, :cond_a

    .line 233
    invoke-static {v1, v11}, Lcn/mhook/npatch/AxmlEncoder;->str(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v9, Lcn/mhook/npatch/AxmlEncoder$Attr;->value:Ljava/lang/String;

    goto :goto_9

    .line 235
    :cond_a
    iput v11, v9, Lcn/mhook/npatch/AxmlEncoder$Attr;->data:I

    .line 237
    :goto_9
    iget-object v8, v9, Lcn/mhook/npatch/AxmlEncoder$Attr;->name:Ljava/lang/String;

    if-nez v8, :cond_b

    const-string v8, ""

    iput-object v8, v9, Lcn/mhook/npatch/AxmlEncoder$Attr;->name:Ljava/lang/String;

    .line 238
    :cond_b
    iget-object v8, v10, Lcn/mhook/npatch/AxmlEncoder$Node;->attrs:Ljava/util/List;

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    const/4 v8, 0x0

    const/16 v9, 0x100

    const/4 v11, 0x0

    goto :goto_8

    .line 240
    :cond_c
    invoke-interface {v2, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_d
    const/16 v8, 0x103

    if-ne v5, v8, :cond_f

    .line 242
    new-instance v8, Lcn/mhook/npatch/AxmlEncoder$Node;

    const/4 v9, 0x0

    invoke-direct {v8, v9}, Lcn/mhook/npatch/AxmlEncoder$Node;-><init>(Lcn/mhook/npatch/AxmlEncoder-IA;)V

    .line 243
    iput v5, v8, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    .line 244
    invoke-static {v0, v3}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v3

    iput v3, v8, Lcn/mhook/npatch/AxmlEncoder$Node;->line:I

    add-int/2addr v6, v4

    .line 245
    invoke-static {v0, v6}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v3

    invoke-static {v1, v3}, Lcn/mhook/npatch/AxmlEncoder;->str(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v8, Lcn/mhook/npatch/AxmlEncoder$Node;->ns:Ljava/lang/String;

    add-int/lit8 v6, v6, 0x4

    .line 246
    invoke-static {v0, v6}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v3

    invoke-static {v1, v3}, Lcn/mhook/npatch/AxmlEncoder;->str(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v8, Lcn/mhook/npatch/AxmlEncoder$Node;->name:Ljava/lang/String;

    .line 247
    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 209
    :cond_e
    :goto_a
    new-instance v8, Lcn/mhook/npatch/AxmlEncoder$Node;

    const/4 v9, 0x0

    invoke-direct {v8, v9}, Lcn/mhook/npatch/AxmlEncoder$Node;-><init>(Lcn/mhook/npatch/AxmlEncoder-IA;)V

    .line 210
    iput v5, v8, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    .line 211
    invoke-static {v0, v3}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v3

    iput v3, v8, Lcn/mhook/npatch/AxmlEncoder$Node;->line:I

    add-int/2addr v6, v4

    .line 212
    invoke-static {v0, v6}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v3

    invoke-static {v1, v3}, Lcn/mhook/npatch/AxmlEncoder;->str(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v8, Lcn/mhook/npatch/AxmlEncoder$Node;->prefix:Ljava/lang/String;

    add-int/lit8 v6, v6, 0x4

    .line 213
    invoke-static {v0, v6}, Lcn/mhook/npatch/AxmlEncoder;->u32([BI)I

    move-result v3

    invoke-static {v1, v3}, Lcn/mhook/npatch/AxmlEncoder;->str(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v8, Lcn/mhook/npatch/AxmlEncoder$Node;->uri:Ljava/lang/String;

    .line 214
    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_f
    :goto_b
    add-int/2addr v4, v7

    const/16 v9, 0x100

    const/4 v11, 0x0

    goto/16 :goto_5

    :cond_10
    :goto_c
    return-object v2

    .line 156
    :cond_11
    new-instance v0, Ljava/io/IOException;

    const-string v1, "AXML too short"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static patch(Ljava/util/List;Ljava/lang/String;I)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/mhook/npatch/AxmlEncoder$Node;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 261
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v4, v1

    move v3, v2

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/16 v6, 0x10

    const-string v7, "minSdkVersion"

    const-string/jumbo v8, "uses-sdk"

    const/16 v9, 0x102

    const-string v10, "http://schemas.android.com/apk/res/android"

    const/4 v11, 0x1

    if-eqz v5, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcn/mhook/npatch/AxmlEncoder$Node;

    .line 262
    iget v12, v5, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    if-eq v12, v9, :cond_1

    goto :goto_0

    .line 263
    :cond_1
    const-string v9, "application"

    iget-object v12, v5, Lcn/mhook/npatch/AxmlEncoder$Node;->name:Ljava/lang/String;

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    move-object v4, v5

    .line 264
    :cond_2
    iget-object v9, v5, Lcn/mhook/npatch/AxmlEncoder$Node;->name:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 267
    iget-object v3, v5, Lcn/mhook/npatch/AxmlEncoder$Node;->attrs:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v8, v2

    :cond_3
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcn/mhook/npatch/AxmlEncoder$Attr;

    .line 268
    iget-object v12, v9, Lcn/mhook/npatch/AxmlEncoder$Attr;->name:Ljava/lang/String;

    invoke-virtual {v7, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_3

    .line 269
    iput v6, v9, Lcn/mhook/npatch/AxmlEncoder$Attr;->type:I

    .line 270
    iput p2, v9, Lcn/mhook/npatch/AxmlEncoder$Attr;->data:I

    .line 271
    iput-object v1, v9, Lcn/mhook/npatch/AxmlEncoder$Attr;->raw:Ljava/lang/String;

    .line 272
    iput-object v1, v9, Lcn/mhook/npatch/AxmlEncoder$Attr;->value:Ljava/lang/String;

    move v8, v11

    goto :goto_1

    :cond_4
    if-nez v8, :cond_5

    .line 276
    iget-object v3, v5, Lcn/mhook/npatch/AxmlEncoder$Node;->attrs:Ljava/util/List;

    invoke-static {v10, v7, v6, p2}, Lcn/mhook/npatch/AxmlEncoder;->intAttr(Ljava/lang/String;Ljava/lang/String;II)Lcn/mhook/npatch/AxmlEncoder$Attr;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    move v3, v11

    goto :goto_0

    :cond_6
    if-nez v3, :cond_8

    move v0, v2

    .line 281
    :goto_2
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_8

    .line 282
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcn/mhook/npatch/AxmlEncoder$Node;

    .line 283
    iget v5, v3, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    if-ne v5, v9, :cond_7

    const-string v5, "manifest"

    iget-object v12, v3, Lcn/mhook/npatch/AxmlEncoder$Node;->name:Ljava/lang/String;

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 284
    new-instance v5, Lcn/mhook/npatch/AxmlEncoder$Node;

    invoke-direct {v5, v1}, Lcn/mhook/npatch/AxmlEncoder$Node;-><init>(Lcn/mhook/npatch/AxmlEncoder-IA;)V

    .line 285
    iput v9, v5, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    .line 286
    iget v9, v3, Lcn/mhook/npatch/AxmlEncoder$Node;->line:I

    iput v9, v5, Lcn/mhook/npatch/AxmlEncoder$Node;->line:I

    .line 287
    iget-object v9, v3, Lcn/mhook/npatch/AxmlEncoder$Node;->ns:Ljava/lang/String;

    iput-object v9, v5, Lcn/mhook/npatch/AxmlEncoder$Node;->ns:Ljava/lang/String;

    .line 288
    iput-object v8, v5, Lcn/mhook/npatch/AxmlEncoder$Node;->name:Ljava/lang/String;

    .line 289
    iget-object v9, v5, Lcn/mhook/npatch/AxmlEncoder$Node;->attrs:Ljava/util/List;

    invoke-static {v10, v7, v6, p2}, Lcn/mhook/npatch/AxmlEncoder;->intAttr(Ljava/lang/String;Ljava/lang/String;II)Lcn/mhook/npatch/AxmlEncoder$Attr;

    move-result-object p2

    invoke-interface {v9, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 290
    new-instance p2, Lcn/mhook/npatch/AxmlEncoder$Node;

    invoke-direct {p2, v1}, Lcn/mhook/npatch/AxmlEncoder$Node;-><init>(Lcn/mhook/npatch/AxmlEncoder-IA;)V

    const/16 v6, 0x103

    .line 291
    iput v6, p2, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    .line 292
    iget v6, v3, Lcn/mhook/npatch/AxmlEncoder$Node;->line:I

    iput v6, p2, Lcn/mhook/npatch/AxmlEncoder$Node;->line:I

    .line 293
    iget-object v3, v3, Lcn/mhook/npatch/AxmlEncoder$Node;->ns:Ljava/lang/String;

    iput-object v3, p2, Lcn/mhook/npatch/AxmlEncoder$Node;->ns:Ljava/lang/String;

    .line 294
    iput-object v8, p2, Lcn/mhook/npatch/AxmlEncoder$Node;->name:Ljava/lang/String;

    add-int/2addr v0, v11

    .line 295
    invoke-interface {p0, v0, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 296
    invoke-interface {p0, v0, v5}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_3

    :cond_7
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_8
    :goto_3
    if-eqz v4, :cond_e

    .line 305
    iget-object p0, v4, Lcn/mhook/npatch/AxmlEncoder$Node;->attrs:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move-object v0, v1

    move p2, v2

    :cond_9
    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v5, "appComponentFactory"

    const-string v6, "hasCode"

    if-eqz v3, :cond_b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcn/mhook/npatch/AxmlEncoder$Attr;

    .line 306
    iget-object v7, v3, Lcn/mhook/npatch/AxmlEncoder$Attr;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    move p2, v11

    .line 307
    :cond_a
    iget-object v6, v3, Lcn/mhook/npatch/AxmlEncoder$Attr;->name:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    move-object v0, v3

    goto :goto_4

    :cond_b
    if-nez p2, :cond_c

    .line 310
    iget-object p0, v4, Lcn/mhook/npatch/AxmlEncoder$Node;->attrs:Ljava/util/List;

    const/16 p2, 0x12

    const/4 v3, -0x1

    invoke-static {v10, v6, p2, v3}, Lcn/mhook/npatch/AxmlEncoder;->intAttr(Ljava/lang/String;Ljava/lang/String;II)Lcn/mhook/npatch/AxmlEncoder$Attr;

    move-result-object p2

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_c
    if-nez v0, :cond_d

    .line 315
    new-instance v0, Lcn/mhook/npatch/AxmlEncoder$Attr;

    invoke-direct {v0, v1}, Lcn/mhook/npatch/AxmlEncoder$Attr;-><init>(Lcn/mhook/npatch/AxmlEncoder-IA;)V

    .line 316
    iput-object v10, v0, Lcn/mhook/npatch/AxmlEncoder$Attr;->ns:Ljava/lang/String;

    .line 317
    iput-object v5, v0, Lcn/mhook/npatch/AxmlEncoder$Attr;->name:Ljava/lang/String;

    .line 318
    iget-object p0, v4, Lcn/mhook/npatch/AxmlEncoder$Node;->attrs:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_d
    const/4 p0, 0x3

    .line 320
    iput p0, v0, Lcn/mhook/npatch/AxmlEncoder$Attr;->type:I

    .line 321
    iput-object p1, v0, Lcn/mhook/npatch/AxmlEncoder$Attr;->value:Ljava/lang/String;

    .line 322
    iput v2, v0, Lcn/mhook/npatch/AxmlEncoder$Attr;->data:I

    .line 323
    iput-object v1, v0, Lcn/mhook/npatch/AxmlEncoder$Attr;->raw:Ljava/lang/String;

    :cond_e
    return-void
.end method

.method private static readLen16([BI)[I
    .locals 2

    .line 521
    invoke-static {p0, p1}, Lcn/mhook/npatch/AxmlEncoder;->u16([BI)I

    move-result v0

    const v1, 0x8000

    and-int/2addr v1, v0

    if-eqz v1, :cond_0

    and-int/lit16 v0, v0, 0x7fff

    shl-int/lit8 v0, v0, 0x10

    add-int/lit8 v1, p1, 0x2

    .line 523
    invoke-static {p0, v1}, Lcn/mhook/npatch/AxmlEncoder;->u16([BI)I

    move-result p0

    or-int/2addr p0, v0

    add-int/lit8 p1, p1, 0x4

    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 p1, p1, 0x2

    .line 525
    filled-new-array {v0, p1}, [I

    move-result-object p0

    return-object p0
.end method

.method private static readLen8([BI)[I
    .locals 3

    .line 513
    aget-byte v0, p0, p1

    and-int/lit16 v1, v0, 0xff

    and-int/lit16 v2, v0, 0x80

    if-eqz v2, :cond_0

    and-int/lit8 v0, v0, 0x7f

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 v1, p1, 0x1

    .line 515
    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    add-int/lit8 p1, p1, 0x2

    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    .line 517
    filled-new-array {v1, p1}, [I

    move-result-object p0

    return-object p0
.end method

.method private static rid(Ljava/util/Map;Ljava/lang/String;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    .line 348
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 349
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static sortAttrs(Ljava/util/List;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/mhook/npatch/AxmlEncoder$Node;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 338
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/mhook/npatch/AxmlEncoder$Node;

    .line 339
    iget v1, v0, Lcn/mhook/npatch/AxmlEncoder$Node;->type:I

    const/16 v2, 0x102

    if-ne v1, v2, :cond_0

    iget-object v1, v0, Lcn/mhook/npatch/AxmlEncoder$Node;->attrs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_1

    goto :goto_0

    .line 340
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, v0, Lcn/mhook/npatch/AxmlEncoder$Node;->attrs:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 341
    new-instance v2, Lcn/mhook/npatch/AxmlEncoder$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1}, Lcn/mhook/npatch/AxmlEncoder$$ExternalSyntheticLambda0;-><init>(Ljava/util/Map;)V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 343
    iput-object v1, v0, Lcn/mhook/npatch/AxmlEncoder$Node;->attrs:Ljava/util/List;

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static str(Ljava/util/List;I)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    if-ltz p1, :cond_1

    .line 508
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 509
    :cond_0
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static u16([BI)I
    .locals 1

    .line 538
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static u32([BI)I
    .locals 2

    .line 542
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private static w16(Ljava/io/ByteArrayOutputStream;I)V
    .locals 1

    and-int/lit16 v0, p1, 0xff

    .line 547
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 p1, p1, 0x8

    and-int/lit16 p1, p1, 0xff

    .line 548
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void
.end method

.method private static w32(Ljava/io/ByteArrayOutputStream;I)V
    .locals 1

    and-int/lit16 v0, p1, 0xff

    .line 552
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    .line 553
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    .line 554
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    .line 555
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void
.end method

.method private static writeLen8(Ljava/io/ByteArrayOutputStream;I)V
    .locals 2

    const/16 v0, 0x80

    if-ge p1, v0, :cond_0

    .line 530
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void

    :cond_0
    shr-int/lit8 v1, p1, 0x8

    or-int/2addr v0, v1

    .line 532
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 p1, p1, 0xff

    .line 533
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void
.end method
