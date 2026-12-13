.class public final enum Lio/noties/markwon/editor/diff_match_patch$Operation;
.super Ljava/lang/Enum;
.source "diff_match_patch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/noties/markwon/editor/diff_match_patch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Operation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/noties/markwon/editor/diff_match_patch$Operation;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/noties/markwon/editor/diff_match_patch$Operation;

.field public static final enum DELETE:Lio/noties/markwon/editor/diff_match_patch$Operation;

.field public static final enum EQUAL:Lio/noties/markwon/editor/diff_match_patch$Operation;

.field public static final enum INSERT:Lio/noties/markwon/editor/diff_match_patch$Operation;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 111
    new-instance v0, Lio/noties/markwon/editor/diff_match_patch$Operation;

    const-string v1, "DELETE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/noties/markwon/editor/diff_match_patch$Operation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/noties/markwon/editor/diff_match_patch$Operation;->DELETE:Lio/noties/markwon/editor/diff_match_patch$Operation;

    .line 112
    new-instance v1, Lio/noties/markwon/editor/diff_match_patch$Operation;

    const-string v2, "INSERT"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lio/noties/markwon/editor/diff_match_patch$Operation;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lio/noties/markwon/editor/diff_match_patch$Operation;->INSERT:Lio/noties/markwon/editor/diff_match_patch$Operation;

    .line 113
    new-instance v2, Lio/noties/markwon/editor/diff_match_patch$Operation;

    const-string v3, "EQUAL"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lio/noties/markwon/editor/diff_match_patch$Operation;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lio/noties/markwon/editor/diff_match_patch$Operation;->EQUAL:Lio/noties/markwon/editor/diff_match_patch$Operation;

    .line 110
    filled-new-array {v0, v1, v2}, [Lio/noties/markwon/editor/diff_match_patch$Operation;

    move-result-object v0

    sput-object v0, Lio/noties/markwon/editor/diff_match_patch$Operation;->$VALUES:[Lio/noties/markwon/editor/diff_match_patch$Operation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 110
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/noties/markwon/editor/diff_match_patch$Operation;
    .locals 1

    .line 110
    const-class v0, Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/noties/markwon/editor/diff_match_patch$Operation;

    return-object p0
.end method

.method public static values()[Lio/noties/markwon/editor/diff_match_patch$Operation;
    .locals 1

    .line 110
    sget-object v0, Lio/noties/markwon/editor/diff_match_patch$Operation;->$VALUES:[Lio/noties/markwon/editor/diff_match_patch$Operation;

    invoke-virtual {v0}, [Lio/noties/markwon/editor/diff_match_patch$Operation;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/noties/markwon/editor/diff_match_patch$Operation;

    return-object v0
.end method
