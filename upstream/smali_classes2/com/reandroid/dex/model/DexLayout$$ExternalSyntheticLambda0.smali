.class public final synthetic Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/dex/model/DexLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/dex/model/DexLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/dex/model/DexLayout;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/reandroid/dex/model/DexLayout$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/dex/model/DexLayout;

    check-cast p1, Lcom/reandroid/dex/id/ClassId;

    invoke-static {v0, p1}, Lcom/reandroid/dex/model/DexLayout;->$r8$lambda$kcCBH9XntkmpRemVcbnPEDzFtGo(Lcom/reandroid/dex/model/DexLayout;Lcom/reandroid/dex/id/ClassId;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p1

    return-object p1
.end method
