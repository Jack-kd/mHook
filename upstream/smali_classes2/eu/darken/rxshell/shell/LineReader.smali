.class public Leu/darken/rxshell/shell/LineReader;
.super Ljava/lang/Object;
.source "LineReader.java"


# instance fields
.field private final lineSeparator:[C


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    invoke-static {}, Leu/darken/rxshell/shell/LineReader;->getLineSeparator()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    iput-object v0, p0, Leu/darken/rxshell/shell/LineReader;->lineSeparator:[C

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    iput-object p1, p0, Leu/darken/rxshell/shell/LineReader;->lineSeparator:[C

    return-void
.end method

.method public static getLineSeparator()Ljava/lang/String;
    .locals 2

    .line 24
    invoke-static {}, Leu/darken/rxshell/extra/ApiWrap;->hasKitKat()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->lineSeparator()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 25
    :cond_0
    const-string v0, "line.separator"

    const-string v1, "\n"

    invoke-static {v0, v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public readLine(Ljava/io/Reader;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x28

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 32
    :goto_0
    invoke-virtual {p1}, Ljava/io/Reader;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_3

    int-to-char v1, v1

    const/16 v2, 0xa

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v2, :cond_0

    .line 34
    iget-object v5, p0, Leu/darken/rxshell/shell/LineReader;->lineSeparator:[C

    array-length v6, v5

    if-ne v6, v4, :cond_0

    aget-char v5, v5, v3

    if-ne v1, v5, :cond_0

    .line 35
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/16 v5, 0xd

    if-ne v1, v5, :cond_1

    .line 36
    iget-object v5, p0, Leu/darken/rxshell/shell/LineReader;->lineSeparator:[C

    array-length v6, v5

    if-ne v6, v4, :cond_1

    aget-char v5, v5, v3

    if-ne v1, v5, :cond_1

    .line 37
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    if-ne v1, v2, :cond_2

    .line 38
    iget-object v2, p0, Leu/darken/rxshell/shell/LineReader;->lineSeparator:[C

    array-length v5, v2

    const/4 v6, 0x2

    if-ne v5, v6, :cond_2

    aget-char v2, v2, v4

    if-ne v1, v2, :cond_2

    .line 39
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_2

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    sub-int/2addr v2, v4

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    iget-object v5, p0, Leu/darken/rxshell/shell/LineReader;->lineSeparator:[C

    aget-char v3, v5, v3

    if-ne v2, v3, :cond_2

    .line 40
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    sub-int/2addr p1, v4

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 41
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 44
    :cond_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 46
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 47
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
