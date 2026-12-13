.class public Lcom/qmuiteam/qmui/arch/effect/MapEffect;
.super Lcom/qmuiteam/qmui/arch/effect/Effect;
.source "MapEffect.java"


# instance fields
.field private final mMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 24
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/effect/Effect;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/effect/MapEffect;->mMap:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public getValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/MapEffect;->mMap:Ljava/util/Map;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 33
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
