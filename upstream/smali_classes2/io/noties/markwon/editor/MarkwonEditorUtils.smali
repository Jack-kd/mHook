.class public abstract Lio/noties/markwon/editor/MarkwonEditorUtils;
.super Ljava/lang/Object;
.source "MarkwonEditorUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/noties/markwon/editor/MarkwonEditorUtils$MatchImpl;,
        Lio/noties/markwon/editor/MarkwonEditorUtils$Match;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static extractSpans(Landroid/text/Spanned;Ljava/util/Collection;)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/text/Spanned;",
            "Ljava/util/Collection<",
            "Ljava/lang/Class<",
            "*>;>;)",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 22
    invoke-interface {p0}, Landroid/text/Spanned;->length()I

    move-result v0

    const-class v1, Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-interface {p0, v2, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p0

    .line 23
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 27
    array-length v3, p0

    :goto_0
    if-ge v2, v3, :cond_2

    aget-object v4, p0, v2

    .line 28
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    .line 29
    invoke-interface {p1, v5}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 30
    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    if-nez v6, :cond_0

    .line 32
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 33
    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    :cond_0
    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static findDelimited(Ljava/lang/String;ILjava/lang/String;)Lio/noties/markwon/editor/MarkwonEditorUtils$Match;
    .locals 3

    .line 54
    invoke-virtual {p0, p2, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p1

    const/4 v0, -0x1

    if-le p1, v0, :cond_0

    .line 56
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    add-int v2, p1, v1

    .line 57
    invoke-virtual {p0, p2, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p0

    if-le p0, v0, :cond_0

    .line 59
    new-instance v0, Lio/noties/markwon/editor/MarkwonEditorUtils$MatchImpl;

    add-int/2addr p0, v1

    invoke-direct {v0, p2, p1, p0}, Lio/noties/markwon/editor/MarkwonEditorUtils$MatchImpl;-><init>(Ljava/lang/String;II)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static findDelimited(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Lio/noties/markwon/editor/MarkwonEditorUtils$Match;
    .locals 7

    .line 72
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    .line 73
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    .line 75
    invoke-virtual {p2, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 76
    invoke-virtual {p3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 83
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    :goto_0
    if-ge p1, v5, :cond_3

    .line 84
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v2, :cond_0

    goto :goto_1

    :cond_0
    if-ne v6, v3, :cond_1

    .line 92
    invoke-static {p0, p1, v5, p2, v0}, Lio/noties/markwon/editor/MarkwonEditorUtils;->matchDelimiter(Ljava/lang/String;IILjava/lang/String;I)Lio/noties/markwon/editor/MarkwonEditorUtils$Match;

    move-result-object v2

    if-eqz v2, :cond_2

    return-object v2

    :cond_1
    if-ne v6, v4, :cond_2

    .line 97
    invoke-static {p0, p1, v5, p3, v1}, Lio/noties/markwon/editor/MarkwonEditorUtils;->matchDelimiter(Ljava/lang/String;IILjava/lang/String;I)Lio/noties/markwon/editor/MarkwonEditorUtils$Match;

    move-result-object v2

    if-eqz v2, :cond_2

    return-object v2

    :cond_2
    move v2, v6

    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private static matchDelimiter(Ljava/lang/String;IILjava/lang/String;I)Lio/noties/markwon/editor/MarkwonEditorUtils$Match;
    .locals 3

    add-int v0, p1, p4

    if-ge v0, p2, :cond_2

    const/4 p2, 0x1

    :goto_0
    if-ge p2, p4, :cond_1

    add-int v1, p1, p2

    .line 123
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {p3, p2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-eq v1, v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 131
    :cond_1
    invoke-virtual {p0, p3, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p0

    const/4 p2, -0x1

    if-le p0, p2, :cond_2

    sub-int p2, p0, p1

    if-le p2, p4, :cond_2

    .line 134
    new-instance p2, Lio/noties/markwon/editor/MarkwonEditorUtils$MatchImpl;

    add-int/2addr p0, p4

    invoke-direct {p2, p3, p1, p0}, Lio/noties/markwon/editor/MarkwonEditorUtils$MatchImpl;-><init>(Ljava/lang/String;II)V

    return-object p2

    :cond_2
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method
