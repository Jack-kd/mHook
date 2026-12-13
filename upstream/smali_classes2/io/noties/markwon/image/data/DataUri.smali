.class public Lio/noties/markwon/image/data/DataUri;
.super Ljava/lang/Object;
.source "DataUri.java"


# instance fields
.field private final base64:Z

.field private final contentType:Ljava/lang/String;

.field private final data:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;ZLjava/lang/String;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lio/noties/markwon/image/data/DataUri;->contentType:Ljava/lang/String;

    .line 13
    iput-boolean p2, p0, Lio/noties/markwon/image/data/DataUri;->base64:Z

    .line 14
    iput-object p3, p0, Lio/noties/markwon/image/data/DataUri;->data:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public base64()Z
    .locals 1

    .line 23
    iget-boolean v0, p0, Lio/noties/markwon/image/data/DataUri;->base64:Z

    return v0
.end method

.method public contentType()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lio/noties/markwon/image/data/DataUri;->contentType:Ljava/lang/String;

    return-object v0
.end method

.method public data()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lio/noties/markwon/image/data/DataUri;->data:Ljava/lang/String;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_6

    .line 43
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 45
    :cond_1
    check-cast p1, Lio/noties/markwon/image/data/DataUri;

    .line 47
    iget-boolean v2, p0, Lio/noties/markwon/image/data/DataUri;->base64:Z

    iget-boolean v3, p1, Lio/noties/markwon/image/data/DataUri;->base64:Z

    if-eq v2, v3, :cond_2

    return v1

    .line 48
    :cond_2
    iget-object v2, p0, Lio/noties/markwon/image/data/DataUri;->contentType:Ljava/lang/String;

    if-eqz v2, :cond_3

    iget-object v3, p1, Lio/noties/markwon/image/data/DataUri;->contentType:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_0

    :cond_3
    iget-object v2, p1, Lio/noties/markwon/image/data/DataUri;->contentType:Ljava/lang/String;

    if-eqz v2, :cond_4

    :goto_0
    return v1

    .line 50
    :cond_4
    iget-object v2, p0, Lio/noties/markwon/image/data/DataUri;->data:Ljava/lang/String;

    iget-object p1, p1, Lio/noties/markwon/image/data/DataUri;->data:Ljava/lang/String;

    if-eqz v2, :cond_5

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_5
    if-nez p1, :cond_6

    return v0

    :cond_6
    :goto_1
    return v1
.end method

.method public hashCode()I
    .locals 3

    .line 55
    iget-object v0, p0, Lio/noties/markwon/image/data/DataUri;->contentType:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    .line 56
    iget-boolean v2, p0, Lio/noties/markwon/image/data/DataUri;->base64:Z

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 57
    iget-object v2, p0, Lio/noties/markwon/image/data/DataUri;->data:Ljava/lang/String;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :cond_1
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 33
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DataUri{contentType=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lio/noties/markwon/image/data/DataUri;->contentType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', base64="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lio/noties/markwon/image/data/DataUri;->base64:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", data=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lio/noties/markwon/image/data/DataUri;->data:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
