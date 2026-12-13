.class public final synthetic Lcom/reandroid/xml/XMLPath$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/reandroid/xml/XMLPath;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/reandroid/xml/XMLPath;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/reandroid/xml/XMLPath$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/xml/XMLPath;

    iput p2, p0, Lcom/reandroid/xml/XMLPath$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/reandroid/xml/XMLPath$$ExternalSyntheticLambda0;->f$0:Lcom/reandroid/xml/XMLPath;

    iget v1, p0, Lcom/reandroid/xml/XMLPath$$ExternalSyntheticLambda0;->f$1:I

    check-cast p1, Lcom/reandroid/xml/base/NamedNode;

    invoke-virtual {v0, v1, p1}, Lcom/reandroid/xml/XMLPath;->lambda$search$0$com-reandroid-xml-XMLPath(ILcom/reandroid/xml/base/NamedNode;)Z

    move-result p1

    return p1
.end method
