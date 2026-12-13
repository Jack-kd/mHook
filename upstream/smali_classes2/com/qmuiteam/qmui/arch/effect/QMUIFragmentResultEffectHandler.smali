.class public abstract Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentResultEffectHandler;
.super Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;
.source "QMUIFragmentResultEffectHandler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler<",
        "Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public provideHandlePolicy()Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler$HandlePolicy;
    .locals 1

    .line 22
    sget-object v0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler$HandlePolicy;->NextStartEvent:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler$HandlePolicy;

    return-object v0
.end method
