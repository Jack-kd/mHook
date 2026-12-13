.class Lcom/arlib/floatingsearchview/FloatingSearchView$13;
.super Lcom/arlib/floatingsearchview/util/adapter/GestureDetectorListenerAdapter;
.source "FloatingSearchView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arlib/floatingsearchview/FloatingSearchView;->setupSuggestionSection()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;


# direct methods
.method constructor <init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V
    .locals 0

    .line 1265
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$13;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-direct {p0}, Lcom/arlib/floatingsearchview/util/adapter/GestureDetectorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 1269
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$13;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$2600(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1270
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$13;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$2600(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lcom/arlib/floatingsearchview/util/Util;->closeSoftKeyboard(Landroid/app/Activity;)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
