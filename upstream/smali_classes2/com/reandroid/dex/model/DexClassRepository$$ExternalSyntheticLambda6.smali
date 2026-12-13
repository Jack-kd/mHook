.class public final synthetic Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/key/FieldKey;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/key/FieldKey;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda6;->f$0:Lcom/reandroid/dex/key/FieldKey;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/reandroid/dex/model/DexClassRepository$$ExternalSyntheticLambda6;->f$0:Lcom/reandroid/dex/key/FieldKey;

    check-cast p1, Lcom/reandroid/dex/model/DexClass;

    invoke-static {v0, p1}, Lcom/reandroid/dex/model/DexClassRepository;->lambda$findEquivalentFields$5(Lcom/reandroid/dex/key/FieldKey;Lcom/reandroid/dex/model/DexClass;)Lcom/reandroid/dex/key/FieldKey;

    move-result-object p1

    return-object p1
.end method
