.class Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$1;
.super Landroid/database/DataSetObserver;
.source "AbstractWheel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->initData(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;)V
    .locals 0

    .line 133
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$1;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 2

    .line 136
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$1;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->invalidateItemsLayout(Z)V

    return-void
.end method

.method public onInvalidated()V
    .locals 2

    .line 141
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel$1;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->invalidateItemsLayout(Z)V

    return-void
.end method
