.class public final Lcom/tamsiree/rxui/model/ModelTab;
.super Ljava/lang/Object;
.source "ModelTab.kt"

# interfaces
.implements Lcom/tamsiree/rxui/view/tablayout/listener/TabLayoutModel;


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0003\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0007J\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0005H\u00c6\u0003J\'\u0010\u0015\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0016\u001a\u00020\u00172\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0019H\u00d6\u0003J\t\u0010\u001a\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\u001b\u001a\u00020\u0003H\u00d6\u0001R\u001a\u0010\u0004\u001a\u00020\u0005X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000bR\u001a\u0010\u0002\u001a\u00020\u0003X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u001a\u0010\u0006\u001a\u00020\u0005X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\t\"\u0004\u0008\u0011\u0010\u000b\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/tamsiree/rxui/model/ModelTab;",
        "Lcom/tamsiree/rxui/view/tablayout/listener/TabLayoutModel;",
        "tabTitle",
        "",
        "tabSelectedIcon",
        "",
        "tabUnselectedIcon",
        "(Ljava/lang/String;II)V",
        "getTabSelectedIcon",
        "()I",
        "setTabSelectedIcon",
        "(I)V",
        "getTabTitle",
        "()Ljava/lang/String;",
        "setTabTitle",
        "(Ljava/lang/String;)V",
        "getTabUnselectedIcon",
        "setTabUnselectedIcon",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "toString",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private tabSelectedIcon:I

.field private tabTitle:Ljava/lang/String;

.field private tabUnselectedIcon:I


# direct methods
.method public constructor <init>(Ljava/lang/String;II)V
    .locals 1

    const-string v0, "tabTitle"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/model/ModelTab;->tabTitle:Ljava/lang/String;

    iput p2, p0, Lcom/tamsiree/rxui/model/ModelTab;->tabSelectedIcon:I

    iput p3, p0, Lcom/tamsiree/rxui/model/ModelTab;->tabUnselectedIcon:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/tamsiree/rxui/model/ModelTab;Ljava/lang/String;IIILjava/lang/Object;)Lcom/tamsiree/rxui/model/ModelTab;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/model/ModelTab;->getTabTitle()Ljava/lang/String;

    move-result-object p1

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/model/ModelTab;->getTabSelectedIcon()I

    move-result p2

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/model/ModelTab;->getTabUnselectedIcon()I

    move-result p3

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/tamsiree/rxui/model/ModelTab;->copy(Ljava/lang/String;II)Lcom/tamsiree/rxui/model/ModelTab;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/model/ModelTab;->getTabTitle()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final component2()I
    .locals 1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/model/ModelTab;->getTabSelectedIcon()I

    move-result v0

    return v0
.end method

.method public final component3()I
    .locals 1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/model/ModelTab;->getTabUnselectedIcon()I

    move-result v0

    return v0
.end method

.method public final copy(Ljava/lang/String;II)Lcom/tamsiree/rxui/model/ModelTab;
    .locals 1

    const-string v0, "tabTitle"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/tamsiree/rxui/model/ModelTab;

    invoke-direct {v0, p1, p2, p3}, Lcom/tamsiree/rxui/model/ModelTab;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-eq p0, p1, :cond_1

    instance-of v0, p1, Lcom/tamsiree/rxui/model/ModelTab;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/tamsiree/rxui/model/ModelTab;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/model/ModelTab;->getTabTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/tamsiree/rxui/model/ModelTab;->getTabTitle()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/model/ModelTab;->getTabSelectedIcon()I

    move-result v0

    invoke-virtual {p1}, Lcom/tamsiree/rxui/model/ModelTab;->getTabSelectedIcon()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/model/ModelTab;->getTabUnselectedIcon()I

    move-result v0

    invoke-virtual {p1}, Lcom/tamsiree/rxui/model/ModelTab;->getTabUnselectedIcon()I

    move-result p1

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public getTabSelectedIcon()I
    .locals 1

    .line 5
    iget v0, p0, Lcom/tamsiree/rxui/model/ModelTab;->tabSelectedIcon:I

    return v0
.end method

.method public getTabTitle()Ljava/lang/String;
    .locals 1

    .line 5
    iget-object v0, p0, Lcom/tamsiree/rxui/model/ModelTab;->tabTitle:Ljava/lang/String;

    return-object v0
.end method

.method public getTabUnselectedIcon()I
    .locals 1

    .line 5
    iget v0, p0, Lcom/tamsiree/rxui/model/ModelTab;->tabUnselectedIcon:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/model/ModelTab;->getTabTitle()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {p0}, Lcom/tamsiree/rxui/model/ModelTab;->getTabSelectedIcon()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {p0}, Lcom/tamsiree/rxui/model/ModelTab;->getTabUnselectedIcon()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public setTabSelectedIcon(I)V
    .locals 0

    .line 5
    iput p1, p0, Lcom/tamsiree/rxui/model/ModelTab;->tabSelectedIcon:I

    return-void
.end method

.method public setTabTitle(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    iput-object p1, p0, Lcom/tamsiree/rxui/model/ModelTab;->tabTitle:Ljava/lang/String;

    return-void
.end method

.method public setTabUnselectedIcon(I)V
    .locals 0

    .line 5
    iput p1, p0, Lcom/tamsiree/rxui/model/ModelTab;->tabUnselectedIcon:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ModelTab(tabTitle="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/tamsiree/rxui/model/ModelTab;->getTabTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", tabSelectedIcon="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/model/ModelTab;->getTabSelectedIcon()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", tabUnselectedIcon="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/model/ModelTab;->getTabUnselectedIcon()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
