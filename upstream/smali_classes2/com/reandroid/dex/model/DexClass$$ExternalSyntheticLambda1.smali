.class public final synthetic Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/model/DexClass;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/model/DexClass;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/dex/model/DexClass;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/reandroid/dex/model/DexClass$$ExternalSyntheticLambda1;->f$0:Lcom/reandroid/dex/model/DexClass;

    check-cast p1, Lcom/reandroid/dex/data/FieldDef;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/model/DexClass;->initializeField(Lcom/reandroid/dex/data/FieldDef;)Lcom/reandroid/dex/model/DexField;

    move-result-object p1

    return-object p1
.end method
