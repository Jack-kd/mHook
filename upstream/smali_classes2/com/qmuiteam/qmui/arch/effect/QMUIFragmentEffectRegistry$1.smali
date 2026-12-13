.class Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$1;
.super Ljava/lang/Object;
.source "QMUIFragmentEffectRegistry.java"

# interfaces
.implements Landroidx/lifecycle/LifecycleEventObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;->register(Landroidx/lifecycle/LifecycleOwner;Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;)Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;

.field final synthetic val$rc:I


# direct methods
.method constructor <init>(Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;I)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$1;->this$0:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;

    iput p2, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$1;->val$rc:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStateChanged(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V
    .locals 0

    .line 72
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_DESTROY:Landroidx/lifecycle/Lifecycle$Event;

    invoke-virtual {p1, p2}, Landroidx/lifecycle/Lifecycle$Event;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 73
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$1;->this$0:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;

    iget p2, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$1;->val$rc:I

    invoke-virtual {p1, p2}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;->unregister(I)V

    :cond_0
    return-void
.end method
