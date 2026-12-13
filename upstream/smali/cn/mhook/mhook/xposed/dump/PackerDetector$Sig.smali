.class public Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;
.super Ljava/lang/Object;
.source "PackerDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/mhook/xposed/dump/PackerDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Sig"
.end annotation


# instance fields
.field final app:[Ljava/lang/String;

.field final asset:[Ljava/lang/String;

.field final gen:I

.field final lib:[Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final soregex:[Ljava/util/regex/Pattern;


# direct methods
.method constructor <init>(Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;->name:Ljava/lang/String;

    .line 37
    iput p2, p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;->gen:I

    .line 38
    iput-object p3, p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;->app:[Ljava/lang/String;

    .line 39
    iput-object p4, p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;->lib:[Ljava/lang/String;

    .line 40
    iput-object p5, p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;->asset:[Ljava/lang/String;

    if-eqz p6, :cond_1

    .line 41
    array-length p1, p6

    if-lez p1, :cond_1

    .line 42
    array-length p1, p6

    new-array p1, p1, [Ljava/util/regex/Pattern;

    iput-object p1, p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;->soregex:[Ljava/util/regex/Pattern;

    const/4 p1, 0x0

    .line 43
    :goto_0
    array-length p2, p6

    if-ge p1, p2, :cond_0

    .line 45
    :try_start_0
    iget-object p2, p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;->soregex:[Ljava/util/regex/Pattern;

    aget-object p3, p6, p1

    invoke-static {p3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p3

    aput-object p3, p2, p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    const/4 p1, 0x0

    .line 50
    iput-object p1, p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;->soregex:[Ljava/util/regex/Pattern;

    return-void
.end method

.method private static assetMatch(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 60
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x6

    if-lt v0, v1, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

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

.method private static libMatch(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 56
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x6

    if-lt v0, v1, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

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


# virtual methods
.method matches(Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;Ljava/util/List;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;->app:[Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 64
    array-length v3, v0

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v0, v4

    invoke-virtual {p1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_0

    return v2

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 66
    :cond_1
    iget-object p1, p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;->lib:[Ljava/lang/String;

    if-eqz p1, :cond_4

    .line 67
    array-length v0, p1

    move v3, v1

    :goto_1
    if-ge v3, v0, :cond_4

    aget-object v4, p1, v3

    .line 68
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6, v4}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;->libMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    return v2

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 70
    :cond_4
    iget-object p1, p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;->asset:[Ljava/lang/String;

    if-eqz p1, :cond_7

    .line 71
    array-length p2, p1

    move v0, v1

    :goto_2
    if-ge v0, p2, :cond_7

    aget-object v3, p1, v0

    .line 72
    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5, v3}, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;->assetMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    return v2

    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 74
    :cond_7
    iget-object p1, p0, Lcn/mhook/mhook/xposed/dump/PackerDetector$Sig;->soregex:[Ljava/util/regex/Pattern;

    if-eqz p1, :cond_b

    .line 75
    array-length p2, p1

    move p3, v1

    :goto_3
    if-ge p3, p2, :cond_b

    aget-object v0, p1, p3

    if-nez v0, :cond_8

    goto :goto_4

    .line 77
    :cond_8
    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_9

    return v2

    :cond_a
    :goto_4
    add-int/lit8 p3, p3, 0x1

    goto :goto_3

    :cond_b
    return v1
.end method
