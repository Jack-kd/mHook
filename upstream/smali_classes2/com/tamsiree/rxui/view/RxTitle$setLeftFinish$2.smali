.class final Lcom/tamsiree/rxui/view/RxTitle$setLeftFinish$2;
.super Ljava/lang/Object;
.source "RxTitle.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/RxTitle;->setLeftFinish(Landroid/app/Activity;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "v",
        "Landroid/view/View;",
        "onClick"
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic $activity:Landroid/app/Activity;

.field final synthetic $isFade:Z

.field final synthetic $isTransition:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;ZZ)V
    .locals 0

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxTitle$setLeftFinish$2;->$activity:Landroid/app/Activity;

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/RxTitle$setLeftFinish$2;->$isTransition:Z

    iput-boolean p3, p0, Lcom/tamsiree/rxui/view/RxTitle$setLeftFinish$2;->$isFade:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    .line 463
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTitle$setLeftFinish$2;->$activity:Landroid/app/Activity;

    check-cast p1, Landroid/content/Context;

    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxTitle$setLeftFinish$2;->$isTransition:Z

    invoke-static {p1, v0}, Lcom/tamsiree/rxkit/RxActivityTool;->finishActivity(Landroid/content/Context;Z)V

    .line 464
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/RxTitle$setLeftFinish$2;->$isFade:Z

    if-eqz p1, :cond_0

    .line 465
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTitle$setLeftFinish$2;->$activity:Landroid/app/Activity;

    check-cast p1, Landroid/content/Context;

    invoke-static {p1}, Lcom/tamsiree/rxkit/RxActivityTool;->fadeTransition(Landroid/content/Context;)V

    :cond_0
    return-void
.end method
