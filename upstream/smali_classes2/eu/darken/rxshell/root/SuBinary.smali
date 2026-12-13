.class public Leu/darken/rxshell/root/SuBinary;
.super Ljava/lang/Object;
.source "SuBinary.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leu/darken/rxshell/root/SuBinary$Builder;,
        Leu/darken/rxshell/root/SuBinary$Type;
    }
.end annotation


# instance fields
.field private final extra:Ljava/lang/String;

.field private final path:Ljava/lang/String;

.field private final raw:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final type:Leu/darken/rxshell/root/SuBinary$Type;

.field private final version:Ljava/lang/String;


# direct methods
.method public constructor <init>(Leu/darken/rxshell/root/SuBinary$Type;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Leu/darken/rxshell/root/SuBinary$Type;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Leu/darken/rxshell/root/SuBinary;->type:Leu/darken/rxshell/root/SuBinary$Type;

    .line 54
    iput-object p2, p0, Leu/darken/rxshell/root/SuBinary;->path:Ljava/lang/String;

    .line 55
    iput-object p3, p0, Leu/darken/rxshell/root/SuBinary;->version:Ljava/lang/String;

    .line 56
    iput-object p4, p0, Leu/darken/rxshell/root/SuBinary;->extra:Ljava/lang/String;

    .line 57
    iput-object p5, p0, Leu/darken/rxshell/root/SuBinary;->raw:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_a

    .line 91
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_3

    .line 93
    :cond_1
    check-cast p1, Leu/darken/rxshell/root/SuBinary;

    .line 95
    iget-object v2, p0, Leu/darken/rxshell/root/SuBinary;->type:Leu/darken/rxshell/root/SuBinary$Type;

    iget-object v3, p1, Leu/darken/rxshell/root/SuBinary;->type:Leu/darken/rxshell/root/SuBinary$Type;

    if-eq v2, v3, :cond_2

    return v1

    .line 96
    :cond_2
    iget-object v2, p0, Leu/darken/rxshell/root/SuBinary;->path:Ljava/lang/String;

    if-eqz v2, :cond_3

    iget-object v3, p1, Leu/darken/rxshell/root/SuBinary;->path:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_0

    :cond_3
    iget-object v2, p1, Leu/darken/rxshell/root/SuBinary;->path:Ljava/lang/String;

    if-eqz v2, :cond_4

    :goto_0
    return v1

    .line 97
    :cond_4
    iget-object v2, p0, Leu/darken/rxshell/root/SuBinary;->extra:Ljava/lang/String;

    if-eqz v2, :cond_5

    iget-object v3, p1, Leu/darken/rxshell/root/SuBinary;->extra:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    goto :goto_1

    :cond_5
    iget-object v2, p1, Leu/darken/rxshell/root/SuBinary;->extra:Ljava/lang/String;

    if-eqz v2, :cond_6

    :goto_1
    return v1

    .line 98
    :cond_6
    iget-object v2, p0, Leu/darken/rxshell/root/SuBinary;->version:Ljava/lang/String;

    if-eqz v2, :cond_7

    iget-object v3, p1, Leu/darken/rxshell/root/SuBinary;->version:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    goto :goto_2

    :cond_7
    iget-object v2, p1, Leu/darken/rxshell/root/SuBinary;->version:Ljava/lang/String;

    if-eqz v2, :cond_8

    :goto_2
    return v1

    .line 99
    :cond_8
    iget-object v2, p0, Leu/darken/rxshell/root/SuBinary;->raw:Ljava/util/List;

    iget-object p1, p1, Leu/darken/rxshell/root/SuBinary;->raw:Ljava/util/List;

    if-eqz v2, :cond_9

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_9
    if-nez p1, :cond_a

    return v0

    :cond_a
    :goto_3
    return v1
.end method

.method public getExtra()Ljava/lang/String;
    .locals 1

    .line 71
    iget-object v0, p0, Leu/darken/rxshell/root/SuBinary;->extra:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 67
    iget-object v0, p0, Leu/darken/rxshell/root/SuBinary;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getRaw()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 80
    iget-object v0, p0, Leu/darken/rxshell/root/SuBinary;->raw:Ljava/util/List;

    return-object v0
.end method

.method public getType()Leu/darken/rxshell/root/SuBinary$Type;
    .locals 1

    .line 62
    iget-object v0, p0, Leu/darken/rxshell/root/SuBinary;->type:Leu/darken/rxshell/root/SuBinary$Type;

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    .line 76
    iget-object v0, p0, Leu/darken/rxshell/root/SuBinary;->version:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    .line 104
    iget-object v0, p0, Leu/darken/rxshell/root/SuBinary;->type:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-virtual {v0}, Leu/darken/rxshell/root/SuBinary$Type;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 105
    iget-object v1, p0, Leu/darken/rxshell/root/SuBinary;->path:Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 106
    iget-object v1, p0, Leu/darken/rxshell/root/SuBinary;->extra:Ljava/lang/String;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 107
    iget-object v1, p0, Leu/darken/rxshell/root/SuBinary;->version:Ljava/lang/String;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 108
    iget-object v1, p0, Leu/darken/rxshell/root/SuBinary;->raw:Ljava/util/List;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :cond_3
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 85
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v1, p0, Leu/darken/rxshell/root/SuBinary;->type:Leu/darken/rxshell/root/SuBinary$Type;

    iget-object v2, p0, Leu/darken/rxshell/root/SuBinary;->path:Ljava/lang/String;

    iget-object v3, p0, Leu/darken/rxshell/root/SuBinary;->version:Ljava/lang/String;

    iget-object v4, p0, Leu/darken/rxshell/root/SuBinary;->extra:Ljava/lang/String;

    iget-object v5, p0, Leu/darken/rxshell/root/SuBinary;->raw:Ljava/util/List;

    filled-new-array {v1, v2, v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "SuBinary(type=%s, path=%s, version=%s, extra=%s, raw=%s)"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
