.class public final Lcom/tamsiree/rxkit/RxShellTool$CommandResult;
.super Ljava/lang/Object;
.source "RxShellTool.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxkit/RxShellTool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CommandResult"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u000c\u0018\u00002\u00020\u0001B\u000f\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004B#\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0002\u0010\u0008R\u001c\u0010\u0007\u001a\u0004\u0018\u00010\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0004R\u001c\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\n\"\u0004\u0008\u0011\u0010\u000c\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/RxShellTool$CommandResult;",
        "",
        "result",
        "",
        "(I)V",
        "successMsg",
        "",
        "errorMsg",
        "(ILjava/lang/String;Ljava/lang/String;)V",
        "getErrorMsg",
        "()Ljava/lang/String;",
        "setErrorMsg",
        "(Ljava/lang/String;)V",
        "getResult",
        "()I",
        "setResult",
        "getSuccessMsg",
        "setSuccessMsg",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private errorMsg:Ljava/lang/String;

.field private result:I

.field private successMsg:Ljava/lang/String;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 166
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/tamsiree/rxkit/RxShellTool$CommandResult;->result:I

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/tamsiree/rxkit/RxShellTool$CommandResult;->result:I

    .line 171
    iput-object p2, p0, Lcom/tamsiree/rxkit/RxShellTool$CommandResult;->successMsg:Ljava/lang/String;

    .line 172
    iput-object p3, p0, Lcom/tamsiree/rxkit/RxShellTool$CommandResult;->errorMsg:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getErrorMsg()Ljava/lang/String;
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/tamsiree/rxkit/RxShellTool$CommandResult;->errorMsg:Ljava/lang/String;

    return-object v0
.end method

.method public final getResult()I
    .locals 1

    .line 153
    iget v0, p0, Lcom/tamsiree/rxkit/RxShellTool$CommandResult;->result:I

    return v0
.end method

.method public final getSuccessMsg()Ljava/lang/String;
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/tamsiree/rxkit/RxShellTool$CommandResult;->successMsg:Ljava/lang/String;

    return-object v0
.end method

.method public final setErrorMsg(Ljava/lang/String;)V
    .locals 0

    .line 163
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxShellTool$CommandResult;->errorMsg:Ljava/lang/String;

    return-void
.end method

.method public final setResult(I)V
    .locals 0

    .line 153
    iput p1, p0, Lcom/tamsiree/rxkit/RxShellTool$CommandResult;->result:I

    return-void
.end method

.method public final setSuccessMsg(Ljava/lang/String;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxShellTool$CommandResult;->successMsg:Ljava/lang/String;

    return-void
.end method
