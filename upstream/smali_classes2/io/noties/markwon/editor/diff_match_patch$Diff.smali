.class public Lio/noties/markwon/editor/diff_match_patch$Diff;
.super Ljava/lang/Object;
.source "diff_match_patch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/noties/markwon/editor/diff_match_patch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Diff"
.end annotation


# instance fields
.field public operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

.field public text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lio/noties/markwon/editor/diff_match_patch$Operation;Ljava/lang/String;)V
    .locals 0

    .line 2339
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2341
    iput-object p1, p0, Lio/noties/markwon/editor/diff_match_patch$Diff;->operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

    .line 2342
    iput-object p2, p0, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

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

    if-nez p1, :cond_1

    return v1

    .line 2383
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 2386
    :cond_2
    check-cast p1, Lio/noties/markwon/editor/diff_match_patch$Diff;

    .line 2387
    iget-object v2, p0, Lio/noties/markwon/editor/diff_match_patch$Diff;->operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

    iget-object v3, p1, Lio/noties/markwon/editor/diff_match_patch$Diff;->operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

    if-eq v2, v3, :cond_3

    return v1

    .line 2390
    :cond_3
    iget-object v2, p0, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    if-nez v2, :cond_4

    .line 2391
    iget-object p1, p1, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    if-eqz p1, :cond_5

    return v1

    .line 2394
    :cond_4
    iget-object p1, p1, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    return v1

    :cond_5
    return v0
.end method

.method public hashCode()I
    .locals 3

    .line 2364
    iget-object v0, p0, Lio/noties/markwon/editor/diff_match_patch$Diff;->operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lio/noties/markwon/editor/diff_match_patch$Operation;->hashCode()I

    move-result v0

    .line 2365
    :goto_0
    iget-object v2, p0, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_1
    mul-int/lit8 v1, v1, 0x1f

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 2351
    iget-object v0, p0, Lio/noties/markwon/editor/diff_match_patch$Diff;->text:Ljava/lang/String;

    const/16 v1, 0xa

    const/16 v2, 0xb6

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 2352
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Diff("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lio/noties/markwon/editor/diff_match_patch$Diff;->operation:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
