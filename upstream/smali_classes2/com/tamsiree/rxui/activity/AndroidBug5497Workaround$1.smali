.class final Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround$1;
.super Ljava/lang/Object;
.source "AndroidBug5497Workaround.kt"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;-><init>(Landroid/app/Activity;)V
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
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
        "onGlobalLayout"
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;)V
    .locals 0

    iput-object p1, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround$1;->this$0:Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onGlobalLayout()V
    .locals 2

    .line 70
    iget-object v0, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround$1;->this$0:Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;

    invoke-static {v0}, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->access$getIsfirst$p(Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    iget-object v0, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround$1;->this$0:Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;

    invoke-static {v0}, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->access$getMChildOfContent$p(Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->access$setContentHeight$p(Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;I)V

    .line 72
    iget-object v0, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround$1;->this$0:Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->access$setIsfirst$p(Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;Z)V

    .line 74
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround$1;->this$0:Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;

    invoke-static {v0}, Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;->access$possiblyResizeChildOfContent(Lcom/tamsiree/rxui/activity/AndroidBug5497Workaround;)V

    return-void
.end method
