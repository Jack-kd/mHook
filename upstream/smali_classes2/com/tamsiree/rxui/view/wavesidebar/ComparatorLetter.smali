.class public Lcom/tamsiree/rxui/view/wavesidebar/ComparatorLetter;
.super Ljava/lang/Object;
.source "ComparatorLetter.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/tamsiree/rxui/model/ModelContactCity;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/tamsiree/rxui/model/ModelContactCity;Lcom/tamsiree/rxui/model/ModelContactCity;)I
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    .line 22
    :cond_0
    iget-object p1, p1, Lcom/tamsiree/rxui/model/ModelContactCity;->pys:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    .line 23
    iget-object p2, p2, Lcom/tamsiree/rxui/model/ModelContactCity;->pys:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p2

    if-eqz p1, :cond_2

    if-nez p2, :cond_1

    goto :goto_0

    .line 27
    :cond_1
    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_2
    :goto_0
    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 14
    check-cast p1, Lcom/tamsiree/rxui/model/ModelContactCity;

    check-cast p2, Lcom/tamsiree/rxui/model/ModelContactCity;

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/wavesidebar/ComparatorLetter;->compare(Lcom/tamsiree/rxui/model/ModelContactCity;Lcom/tamsiree/rxui/model/ModelContactCity;)I

    move-result p1

    return p1
.end method
