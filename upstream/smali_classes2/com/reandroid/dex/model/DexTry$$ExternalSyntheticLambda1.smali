.class public final synthetic Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/model/DexTry;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/model/DexTry;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/dex/model/DexTry;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/reandroid/dex/model/DexTry$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/dex/model/DexTry;

    check-cast p1, Lcom/reandroid/dex/ins/ExceptionHandler;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/model/DexTry;->create(Lcom/reandroid/dex/ins/ExceptionHandler;)Lcom/reandroid/dex/model/DexCatch;

    move-result-object p1

    return-object p1
.end method
