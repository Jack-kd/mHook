.class Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$2;
.super Ljava/lang/Object;
.source "QMUIFragmentEffectRegistry.java"

# interfaces
.implements Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistration;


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

    .line 77
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$2;->this$0:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;

    iput p2, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$2;->val$rc:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public unregister()V
    .locals 2

    .line 81
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$2;->this$0:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;

    iget v1, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$2;->val$rc:I

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;->unregister(I)V

    return-void
.end method
