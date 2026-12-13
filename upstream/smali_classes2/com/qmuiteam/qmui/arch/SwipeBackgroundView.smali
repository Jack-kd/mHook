.class Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;
.super Landroid/view/View;
.source "SwipeBackgroundView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;
    }
.end annotation


# instance fields
.field private mDoRotate:Z

.field private mViewWeakReference:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 42
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mDoRotate:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 42
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mDoRotate:Z

    return-void
.end method


# virtual methods
.method public bind(Landroid/app/Activity;Landroid/app/Activity;Z)V
    .locals 12

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mDoRotate:Z

    .line 54
    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    if-eqz v1, :cond_0

    .line 55
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 57
    :cond_0
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    .line 58
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x1

    if-eq v1, v2, :cond_3

    .line 60
    invoke-virtual {p1}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result v1

    if-eqz v1, :cond_2

    if-ne v1, v3, :cond_1

    goto :goto_0

    .line 66
    :cond_1
    instance-of v1, p2, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;

    if-eqz v1, :cond_3

    .line 67
    invoke-virtual {p2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 68
    check-cast p2, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;

    invoke-virtual {p2}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->convertToTranslucentCauseOrientationChanged()V

    .line 69
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->invalidate()V

    return-void

    .line 65
    :cond_2
    :goto_0
    iput-boolean v3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mDoRotate:Z

    :cond_3
    const/4 p2, 0x0

    const v1, 0x1020002

    if-nez p3, :cond_5

    .line 75
    invoke-virtual {p1, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 76
    iget-object p3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    if-nez p3, :cond_4

    .line 77
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    .line 79
    :cond_4
    iget-object p3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    new-instance v0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;

    invoke-direct {v0, p1, p2, v3}, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;-><init>(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Z)V

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 80
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->invalidate()V

    return-void

    .line 85
    :cond_5
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p3

    .line 86
    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "mGlobal"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 87
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 88
    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_d

    .line 90
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "mViews"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 91
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 92
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "mParams"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 93
    invoke-virtual {v5, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 94
    invoke-virtual {v5, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 95
    invoke-virtual {v4, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 98
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v3

    :goto_1
    if-ltz v4, :cond_7

    .line 99
    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/WindowManager$LayoutParams;

    .line 100
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    .line 101
    invoke-virtual {v7}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v7

    if-ne v7, p3, :cond_6

    .line 102
    iget-object v4, v6, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    goto :goto_2

    :cond_6
    add-int/lit8 v4, v4, -0x1

    goto :goto_1

    :cond_7
    move-object v4, p2

    :goto_2
    if-eqz v4, :cond_d

    .line 108
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v3

    :goto_3
    if-ltz v6, :cond_d

    .line 109
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/WindowManager$LayoutParams;

    .line 110
    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    .line 111
    invoke-virtual {v8}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v9

    if-ne v9, p3, :cond_8

    move v9, v3

    goto :goto_4

    :cond_8
    move v9, v0

    :goto_4
    if-nez v9, :cond_9

    .line 114
    iget-object v10, v7, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    if-eq v10, v4, :cond_9

    iget-object v10, v7, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    if-ne v10, p3, :cond_c

    .line 115
    :cond_9
    invoke-virtual {v8, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    .line 116
    iget-object v11, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    if-nez v11, :cond_a

    .line 117
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    iput-object v11, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    :cond_a
    if-eqz v10, :cond_b

    .line 120
    iget-object v8, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    new-instance v11, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;

    invoke-direct {v11, v10, v7, v9}, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;-><init>(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Z)V

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 123
    :cond_b
    iget-object v10, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    new-instance v11, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;

    invoke-direct {v11, v8, v7, v9}, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;-><init>(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Z)V

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_c
    :goto_5
    add-int/lit8 v6, v6, -0x1

    goto :goto_3

    .line 134
    :cond_d
    iget-object p3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    if-eqz p3, :cond_e

    invoke-virtual {p3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_15

    .line 135
    :cond_e
    invoke-virtual {p1, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 136
    iget-object p3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    if-nez p3, :cond_f

    .line 137
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    .line 139
    :cond_f
    iget-object p3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    new-instance v0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;

    invoke-direct {v0, p1, p2, v3}, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;-><init>(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Z)V

    goto :goto_6

    :catchall_0
    move-exception p3

    .line 134
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 135
    :cond_10
    invoke-virtual {p1, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 136
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    if-nez v0, :cond_11

    .line 137
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    .line 139
    :cond_11
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    new-instance v1, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;

    invoke-direct {v1, p1, p2, v3}, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;-><init>(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Z)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 141
    :cond_12
    throw p3

    .line 134
    :catch_0
    iget-object p3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    if-eqz p3, :cond_13

    invoke-virtual {p3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_15

    .line 135
    :cond_13
    invoke-virtual {p1, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 136
    iget-object p3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    if-nez p3, :cond_14

    .line 137
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    .line 139
    :cond_14
    iget-object p3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    new-instance v0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;

    invoke-direct {v0, p1, p2, v3}, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;-><init>(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;Z)V

    :goto_6
    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 142
    :cond_15
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->invalidate()V

    return-void
.end method

.method hasChildWindow()Z
    .locals 2

    .line 154
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 159
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 160
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 161
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mDoRotate:Z

    if-eqz v0, :cond_0

    .line 162
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    const/high16 v0, -0x3d4c0000    # -90.0f

    .line 163
    invoke-virtual {p1, v0, v1, v1}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 166
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    .line 167
    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;

    invoke-virtual {v1, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView$ViewInfo;->draw(Landroid/graphics/Canvas;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public unBind()V
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 147
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_0
    const/4 v0, 0x0

    .line 149
    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mViewWeakReference:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 150
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->mDoRotate:Z

    return-void
.end method
