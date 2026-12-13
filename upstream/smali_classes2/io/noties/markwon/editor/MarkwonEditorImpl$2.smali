.class synthetic Lio/noties/markwon/editor/MarkwonEditorImpl$2;
.super Ljava/lang/Object;
.source "MarkwonEditorImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/noties/markwon/editor/MarkwonEditorImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$io$noties$markwon$editor$diff_match_patch$Operation:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 62
    invoke-static {}, Lio/noties/markwon/editor/diff_match_patch$Operation;->values()[Lio/noties/markwon/editor/diff_match_patch$Operation;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lio/noties/markwon/editor/MarkwonEditorImpl$2;->$SwitchMap$io$noties$markwon$editor$diff_match_patch$Operation:[I

    :try_start_0
    sget-object v1, Lio/noties/markwon/editor/diff_match_patch$Operation;->DELETE:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-virtual {v1}, Lio/noties/markwon/editor/diff_match_patch$Operation;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lio/noties/markwon/editor/MarkwonEditorImpl$2;->$SwitchMap$io$noties$markwon$editor$diff_match_patch$Operation:[I

    sget-object v1, Lio/noties/markwon/editor/diff_match_patch$Operation;->INSERT:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-virtual {v1}, Lio/noties/markwon/editor/diff_match_patch$Operation;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lio/noties/markwon/editor/MarkwonEditorImpl$2;->$SwitchMap$io$noties$markwon$editor$diff_match_patch$Operation:[I

    sget-object v1, Lio/noties/markwon/editor/diff_match_patch$Operation;->EQUAL:Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-virtual {v1}, Lio/noties/markwon/editor/diff_match_patch$Operation;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    return-void
.end method
