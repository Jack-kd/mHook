.class Lcom/qmuiteam/qmui/arch/QMUIFragment$3;
.super Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentResultEffectHandler;
.source "QMUIFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qmuiteam/qmui/arch/QMUIFragment;->onAttach(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;


# direct methods
.method constructor <init>(Lcom/qmuiteam/qmui/arch/QMUIFragment;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$3;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentResultEffectHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic handleEffect(Lcom/qmuiteam/qmui/arch/effect/Effect;)V
    .locals 0

    .line 169
    check-cast p1, Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;

    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment$3;->handleEffect(Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;)V

    return-void
.end method

.method public handleEffect(Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;)V
    .locals 3

    .line 177
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$3;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;->getRequestCode()I

    move-result v1

    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;->getResultCode()I

    move-result v2

    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {v0, v1, v2, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onFragmentResult(IILandroid/content/Intent;)V

    .line 178
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$3;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$102(Lcom/qmuiteam/qmui/arch/QMUIFragment;I)I

    return-void
.end method

.method public handleEffect(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;",
            ">;)V"
        }
    .end annotation

    .line 184
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;

    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment$3;->handleEffect(Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;)V

    return-void
.end method

.method public bridge synthetic shouldHandleEffect(Lcom/qmuiteam/qmui/arch/effect/Effect;)Z
    .locals 0

    .line 169
    check-cast p1, Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;

    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment$3;->shouldHandleEffect(Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;)Z

    move-result p1

    return p1
.end method

.method public shouldHandleEffect(Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;)Z
    .locals 2

    .line 172
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;->getRequestCode()I

    move-result v0

    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$3;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-static {v1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$100(Lcom/qmuiteam/qmui/arch/QMUIFragment;)I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;->getRequestFragmentUUid()I

    move-result p1

    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$3;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-static {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$200(Lcom/qmuiteam/qmui/arch/QMUIFragment;)I

    move-result v0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
