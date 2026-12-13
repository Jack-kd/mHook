.class public final Lcom/tamsiree/rxkit/model/ModelSpider;
.super Ljava/lang/Object;
.source "ModelSpider.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\n\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006R\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000e\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/model/ModelSpider;",
        "",
        "spiderName",
        "",
        "spiderLevel",
        "",
        "(Ljava/lang/String;F)V",
        "getSpiderLevel",
        "()F",
        "setSpiderLevel",
        "(F)V",
        "getSpiderName",
        "()Ljava/lang/String;",
        "setSpiderName",
        "(Ljava/lang/String;)V",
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
.field private spiderLevel:F

.field private spiderName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;F)V
    .locals 1

    const-string v0, "spiderName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxkit/model/ModelSpider;->spiderName:Ljava/lang/String;

    iput p2, p0, Lcom/tamsiree/rxkit/model/ModelSpider;->spiderLevel:F

    return-void
.end method


# virtual methods
.method public final getSpiderLevel()F
    .locals 1

    .line 7
    iget v0, p0, Lcom/tamsiree/rxkit/model/ModelSpider;->spiderLevel:F

    return v0
.end method

.method public final getSpiderName()Ljava/lang/String;
    .locals 1

    .line 7
    iget-object v0, p0, Lcom/tamsiree/rxkit/model/ModelSpider;->spiderName:Ljava/lang/String;

    return-object v0
.end method

.method public final setSpiderLevel(F)V
    .locals 0

    .line 7
    iput p1, p0, Lcom/tamsiree/rxkit/model/ModelSpider;->spiderLevel:F

    return-void
.end method

.method public final setSpiderName(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    iput-object p1, p0, Lcom/tamsiree/rxkit/model/ModelSpider;->spiderName:Ljava/lang/String;

    return-void
.end method
