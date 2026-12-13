.class public final Lcom/tamsiree/rxkit/RxZipTool$CompressKeys;
.super Ljava/lang/Object;
.source "RxZipTool.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxkit/RxZipTool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CompressKeys"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0006"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/RxZipTool$CompressKeys;",
        "",
        "()V",
        "ERROR",
        "",
        "PERCENT",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final ERROR:Ljava/lang/String; = "ERROR"

.field public static final INSTANCE:Lcom/tamsiree/rxkit/RxZipTool$CompressKeys;

.field public static final PERCENT:Ljava/lang/String; = "PERCENT"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 760
    new-instance v0, Lcom/tamsiree/rxkit/RxZipTool$CompressKeys;

    invoke-direct {v0}, Lcom/tamsiree/rxkit/RxZipTool$CompressKeys;-><init>()V

    sput-object v0, Lcom/tamsiree/rxkit/RxZipTool$CompressKeys;->INSTANCE:Lcom/tamsiree/rxkit/RxZipTool$CompressKeys;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 760
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
