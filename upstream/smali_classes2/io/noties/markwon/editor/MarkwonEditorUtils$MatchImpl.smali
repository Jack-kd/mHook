.class Lio/noties/markwon/editor/MarkwonEditorUtils$MatchImpl;
.super Ljava/lang/Object;
.source "MarkwonEditorUtils.java"

# interfaces
.implements Lio/noties/markwon/editor/MarkwonEditorUtils$Match;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/noties/markwon/editor/MarkwonEditorUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MatchImpl"
.end annotation


# instance fields
.field private final delimiter:Ljava/lang/String;

.field private final end:I

.field private final start:I


# direct methods
.method constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditorUtils$MatchImpl;->delimiter:Ljava/lang/String;

    .line 153
    iput p2, p0, Lio/noties/markwon/editor/MarkwonEditorUtils$MatchImpl;->start:I

    .line 154
    iput p3, p0, Lio/noties/markwon/editor/MarkwonEditorUtils$MatchImpl;->end:I

    return-void
.end method


# virtual methods
.method public delimiter()Ljava/lang/String;
    .locals 1

    .line 160
    iget-object v0, p0, Lio/noties/markwon/editor/MarkwonEditorUtils$MatchImpl;->delimiter:Ljava/lang/String;

    return-object v0
.end method

.method public end()I
    .locals 1

    .line 170
    iget v0, p0, Lio/noties/markwon/editor/MarkwonEditorUtils$MatchImpl;->end:I

    return v0
.end method

.method public start()I
    .locals 1

    .line 165
    iget v0, p0, Lio/noties/markwon/editor/MarkwonEditorUtils$MatchImpl;->start:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 176
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MatchImpl{delimiter=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lio/noties/markwon/editor/MarkwonEditorUtils$MatchImpl;->delimiter:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', start="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lio/noties/markwon/editor/MarkwonEditorUtils$MatchImpl;->start:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", end="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lio/noties/markwon/editor/MarkwonEditorUtils$MatchImpl;->end:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
