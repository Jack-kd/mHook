.class public Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;
.super Ljava/lang/Object;
.source "MessageButtonBehaviourOnPageSelected.java"

# interfaces
.implements Lio/github/dreierf/materialintroscreen/listeners/IPageSelectedListener;


# instance fields
.field private adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

.field private messageButton:Landroid/widget/Button;

.field private messageButtonBehaviours:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lio/github/dreierf/materialintroscreen/MessageButtonBehaviour;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/widget/Button;Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;Landroid/util/SparseArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/Button;",
            "Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;",
            "Landroid/util/SparseArray<",
            "Lio/github/dreierf/materialintroscreen/MessageButtonBehaviour;",
            ">;)V"
        }
    .end annotation

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->messageButton:Landroid/widget/Button;

    .line 22
    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    .line 23
    iput-object p3, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->messageButtonBehaviours:Landroid/util/SparseArray;

    return-void
.end method

.method private checkIfMessageButtonHasBehaviour(I)Z
    .locals 1

    .line 50
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->messageButtonBehaviours:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->messageButtonBehaviours:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/github/dreierf/materialintroscreen/MessageButtonBehaviour;

    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/MessageButtonBehaviour;->getMessageButtonText()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/github/dreierf/materialintroscreen/SlideFragment;->isNotNullOrEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private showMessageButton(Lio/github/dreierf/materialintroscreen/SlideFragment;)V
    .locals 2

    .line 54
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->messageButton:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->messageButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 56
    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/SlideFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 57
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->messageButton:Landroid/widget/Button;

    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/SlideFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    sget v1, Lio/github/dreierf/materialintroscreen/R$anim;->fade_in:I

    invoke-static {p1, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public pageSelected(I)V
    .locals 3

    .line 28
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    invoke-virtual {v0, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object v0

    .line 30
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->hasAnyPermissionsToGrant()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 31
    invoke-direct {p0, v0}, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->showMessageButton(Lio/github/dreierf/materialintroscreen/SlideFragment;)V

    .line 32
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->messageButton:Landroid/widget/Button;

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget v2, Lio/github/dreierf/materialintroscreen/R$string;->grant_permissions:I

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 33
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->messageButton:Landroid/widget/Button;

    new-instance v1, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected$1;

    invoke-direct {v1, p0, v0}, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected$1;-><init>(Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;Lio/github/dreierf/materialintroscreen/SlideFragment;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    .line 39
    :cond_0
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->checkIfMessageButtonHasBehaviour(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 40
    invoke-direct {p0, v0}, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->showMessageButton(Lio/github/dreierf/materialintroscreen/SlideFragment;)V

    .line 41
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->messageButton:Landroid/widget/Button;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->messageButtonBehaviours:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/github/dreierf/materialintroscreen/MessageButtonBehaviour;

    invoke-virtual {v1}, Lio/github/dreierf/materialintroscreen/MessageButtonBehaviour;->getMessageButtonText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 42
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->messageButton:Landroid/widget/Button;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->messageButtonBehaviours:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/github/dreierf/materialintroscreen/MessageButtonBehaviour;

    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/MessageButtonBehaviour;->getClickListener()Landroid/view/View$OnClickListener;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    .line 43
    :cond_1
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->messageButton:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->getVisibility()I

    move-result p1

    const/4 v1, 0x4

    if-eq p1, v1, :cond_2

    .line 44
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->messageButton:Landroid/widget/Button;

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lio/github/dreierf/materialintroscreen/R$anim;->fade_out:I

    invoke-static {v0, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->startAnimation(Landroid/view/animation/Animation;)V

    .line 45
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->messageButton:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    :cond_2
    return-void
.end method
