.class public final synthetic Lcom/reandroid/dex/debug/DebugElementType$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/reandroid/arsc/base/BlockCreator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 1

    .line 0
    new-instance v0, Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;

    invoke-direct {v0}, Lcom/reandroid/dex/debug/DebugSetSourceFileBlock;-><init>()V

    return-object v0
.end method
