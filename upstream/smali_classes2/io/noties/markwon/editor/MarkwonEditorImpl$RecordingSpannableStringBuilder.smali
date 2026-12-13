.class Lio/noties/markwon/editor/MarkwonEditorImpl$RecordingSpannableStringBuilder;
.super Landroid/text/SpannableStringBuilder;
.source "MarkwonEditorImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/noties/markwon/editor/MarkwonEditorImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RecordingSpannableStringBuilder"
.end annotation


# instance fields
.field final applied:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/noties/markwon/editor/MarkwonEditorImpl$Span;",
            ">;"
        }
    .end annotation
.end field

.field final removed:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/CharSequence;)V
    .locals 1

    .line 198
    invoke-direct {p0, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 194
    new-instance p1, Ljava/util/ArrayList;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditorImpl$RecordingSpannableStringBuilder;->applied:Ljava/util/List;

    .line 195
    new-instance p1, Ljava/util/ArrayList;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lio/noties/markwon/editor/MarkwonEditorImpl$RecordingSpannableStringBuilder;->removed:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public removeSpan(Ljava/lang/Object;)V
    .locals 1

    .line 209
    invoke-super {p0, p1}, Landroid/text/SpannableStringBuilder;->removeSpan(Ljava/lang/Object;)V

    .line 210
    iget-object v0, p0, Lio/noties/markwon/editor/MarkwonEditorImpl$RecordingSpannableStringBuilder;->removed:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setSpan(Ljava/lang/Object;III)V
    .locals 2

    .line 203
    invoke-super {p0, p1, p2, p3, p4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 204
    iget-object v0, p0, Lio/noties/markwon/editor/MarkwonEditorImpl$RecordingSpannableStringBuilder;->applied:Ljava/util/List;

    new-instance v1, Lio/noties/markwon/editor/MarkwonEditorImpl$Span;

    invoke-direct {v1, p1, p2, p3, p4}, Lio/noties/markwon/editor/MarkwonEditorImpl$Span;-><init>(Ljava/lang/Object;III)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method
