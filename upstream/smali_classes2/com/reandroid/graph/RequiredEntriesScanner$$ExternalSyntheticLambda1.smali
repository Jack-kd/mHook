.class public final synthetic Lcom/reandroid/graph/RequiredEntriesScanner$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/graph/RequiredEntriesScanner;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/graph/RequiredEntriesScanner;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/graph/RequiredEntriesScanner$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/graph/RequiredEntriesScanner;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/reandroid/graph/RequiredEntriesScanner$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/graph/RequiredEntriesScanner;

    check-cast p1, Lcom/reandroid/arsc/item/IntegerReference;

    invoke-virtual {v0, p1}, Lcom/reandroid/graph/RequiredEntriesScanner;->lambda$scanIdOnDexClasses$1$com-reandroid-graph-RequiredEntriesScanner(Lcom/reandroid/arsc/item/IntegerReference;)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object p1

    return-object p1
.end method
