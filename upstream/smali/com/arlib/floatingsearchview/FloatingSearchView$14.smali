.class Lcom/arlib/floatingsearchview/FloatingSearchView$14;
.super Lcom/arlib/floatingsearchview/util/adapter/OnItemTouchListenerAdapter;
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

.field final synthetic val$gestureDetector:Landroid/view/GestureDetector;


# direct methods
.method constructor <init>(Lcom/arlib/floatingsearchview/FloatingSearchView;Landroid/view/GestureDetector;)V
    .locals 0

    .line 1275
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$14;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    iput-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$14;->val$gestureDetector:Landroid/view/GestureDetector;

    invoke-direct {p0}, Lcom/arlib/floatingsearchview/util/adapter/OnItemTouchListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onInterceptTouchEvent(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 1278
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$14;->val$gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {p1, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x0

    return p1
.end method
