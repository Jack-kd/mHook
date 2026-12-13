.class public final Lcn/mhook/sodump/core/MapsEntry;
.super Ljava/lang/Object;
.source "MapsEntry.java"


# instance fields
.field public final dev:Ljava/lang/String;

.field public final end:J

.field public final inode:J

.field public final offset:J

.field public final path:Ljava/lang/String;

.field public final perms:Ljava/lang/String;

.field public final start:J


# direct methods
.method public constructor <init>(JJJLjava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-wide p1, p0, Lcn/mhook/sodump/core/MapsEntry;->start:J

    .line 18
    iput-wide p3, p0, Lcn/mhook/sodump/core/MapsEntry;->end:J

    .line 19
    iput-wide p5, p0, Lcn/mhook/sodump/core/MapsEntry;->offset:J

    .line 20
    const-string p1, ""

    if-nez p7, :cond_0

    move-object p7, p1

    :cond_0
    iput-object p7, p0, Lcn/mhook/sodump/core/MapsEntry;->perms:Ljava/lang/String;

    if-nez p8, :cond_1

    move-object p8, p1

    .line 21
    :cond_1
    iput-object p8, p0, Lcn/mhook/sodump/core/MapsEntry;->dev:Ljava/lang/String;

    .line 22
    iput-wide p9, p0, Lcn/mhook/sodump/core/MapsEntry;->inode:J

    if-nez p11, :cond_2

    move-object p11, p1

    .line 23
    :cond_2
    iput-object p11, p0, Lcn/mhook/sodump/core/MapsEntry;->path:Ljava/lang/String;

    return-void
.end method

.method public static parse(Ljava/lang/String;)Ljava/util/List;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcn/mhook/sodump/core/MapsEntry;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 52
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 54
    :cond_0
    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 55
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_5

    aget-object v5, v0, v4

    .line 56
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 57
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_1

    goto :goto_3

    .line 58
    :cond_1
    const-string v6, "\\s+"

    const/4 v7, 0x6

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    .line 59
    array-length v6, v5

    const/4 v7, 0x5

    if-ge v6, v7, :cond_2

    goto :goto_3

    .line 61
    :cond_2
    :try_start_0
    aget-object v6, v5, v3

    const/16 v8, 0x2d

    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-gtz v6, :cond_3

    goto :goto_3

    .line 63
    :cond_3
    aget-object v8, v5, v3

    invoke-virtual {v8, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x10

    invoke-static {v8, v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v11

    .line 64
    aget-object v8, v5, v3

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v8, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v13

    const/4 v6, 0x2

    .line 65
    aget-object v6, v5, v6

    invoke-static {v6, v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v15
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v6, 0x4

    .line 68
    :try_start_1
    aget-object v6, v5, v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    const-wide/16 v8, 0x0

    :goto_1
    move-wide/from16 v19, v8

    .line 71
    :try_start_2
    array-length v6, v5

    if-le v6, v7, :cond_4

    aget-object v6, v5, v7

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    goto :goto_2

    :cond_4
    const-string v6, ""

    :goto_2
    move-object/from16 v21, v6

    .line 72
    new-instance v10, Lcn/mhook/sodump/core/MapsEntry;

    const/4 v6, 0x1

    aget-object v17, v5, v6

    const/4 v6, 0x3

    aget-object v18, v5, v6

    invoke-direct/range {v10 .. v21}, Lcn/mhook/sodump/core/MapsEntry;-><init>(JJJLjava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    invoke-interface {v1, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_5
    :goto_4
    return-object v1
.end method


# virtual methods
.method public executable()Z
    .locals 2

    .line 39
    iget-object v0, p0, Lcn/mhook/sodump/core/MapsEntry;->perms:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lcn/mhook/sodump/core/MapsEntry;->perms:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x78

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public fileBacked()Z
    .locals 2

    .line 44
    iget-object v0, p0, Lcn/mhook/sodump/core/MapsEntry;->path:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcn/mhook/sodump/core/MapsEntry;->path:Ljava/lang/String;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public range()Ljava/lang/String;
    .locals 3

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Lcn/mhook/sodump/core/MapsEntry;->start:J

    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcn/mhook/sodump/core/MapsEntry;->end:J

    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public readable()Z
    .locals 3

    .line 31
    iget-object v0, p0, Lcn/mhook/sodump/core/MapsEntry;->perms:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcn/mhook/sodump/core/MapsEntry;->perms:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x72

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    return v1
.end method

.method public size()J
    .locals 4

    .line 27
    iget-wide v0, p0, Lcn/mhook/sodump/core/MapsEntry;->end:J

    iget-wide v2, p0, Lcn/mhook/sodump/core/MapsEntry;->start:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public writable()Z
    .locals 3

    .line 35
    iget-object v0, p0, Lcn/mhook/sodump/core/MapsEntry;->perms:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lcn/mhook/sodump/core/MapsEntry;->perms:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x77

    if-ne v0, v2, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
