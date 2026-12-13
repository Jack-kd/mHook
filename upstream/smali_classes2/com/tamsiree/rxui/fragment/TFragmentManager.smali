.class public final Lcom/tamsiree/rxui/fragment/TFragmentManager;
.super Ljava/lang/Object;
.source "TFragmentManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/fragment/TFragmentManager$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTFragmentManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TFragmentManager.kt\ncom/tamsiree/rxui/fragment/TFragmentManager\n*L\n1#1,139:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u0018\u0000 \u00142\u00020\u0001:\u0001\u0014B#\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007\u00a2\u0006\u0002\u0010\tJ\u000e\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0005R\u0011\u0010\n\u001a\u00020\u00088F\u00a2\u0006\u0006\u001a\u0004\u0008\u000b\u0010\u000cR\u001e\u0010\u000e\u001a\u00020\u00052\u0006\u0010\r\u001a\u00020\u0005@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/tamsiree/rxui/fragment/TFragmentManager;",
        "",
        "mFragmentManager",
        "Landroidx/fragment/app/FragmentManager;",
        "mContainerViewId",
        "",
        "mFragments",
        "",
        "Landroidx/fragment/app/Fragment;",
        "(Landroidx/fragment/app/FragmentManager;ILjava/util/List;)V",
        "currentFragment",
        "getCurrentFragment",
        "()Landroidx/fragment/app/Fragment;",
        "<set-?>",
        "currentTab",
        "getCurrentTab",
        "()I",
        "setFragments",
        "",
        "index",
        "Companion",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final Companion:Lcom/tamsiree/rxui/fragment/TFragmentManager$Companion;


# instance fields
.field private currentTab:I

.field private final mContainerViewId:I

.field private final mFragmentManager:Landroidx/fragment/app/FragmentManager;

.field private final mFragments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/fragment/app/Fragment;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/tamsiree/rxui/fragment/TFragmentManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/tamsiree/rxui/fragment/TFragmentManager$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/tamsiree/rxui/fragment/TFragmentManager;->Companion:Lcom/tamsiree/rxui/fragment/TFragmentManager$Companion;

    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/FragmentManager;ILjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/fragment/app/FragmentManager;",
            "I",
            "Ljava/util/List<",
            "+",
            "Landroidx/fragment/app/Fragment;",
            ">;)V"
        }
    .end annotation

    const-string v0, "mFragmentManager"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mFragments"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/fragment/TFragmentManager;->mFragmentManager:Landroidx/fragment/app/FragmentManager;

    iput p2, p0, Lcom/tamsiree/rxui/fragment/TFragmentManager;->mContainerViewId:I

    iput-object p3, p0, Lcom/tamsiree/rxui/fragment/TFragmentManager;->mFragments:Ljava/util/List;

    .line 135
    check-cast p3, Ljava/util/Collection;

    invoke-interface {p3}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 136
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/fragment/TFragmentManager;->setFragments(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final getCurrentFragment()Landroidx/fragment/app/Fragment;
    .locals 2

    .line 21
    iget-object v0, p0, Lcom/tamsiree/rxui/fragment/TFragmentManager;->mFragments:Ljava/util/List;

    iget v1, p0, Lcom/tamsiree/rxui/fragment/TFragmentManager;->currentTab:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/Fragment;

    return-object v0
.end method

.method public final getCurrentTab()I
    .locals 1

    .line 17
    iget v0, p0, Lcom/tamsiree/rxui/fragment/TFragmentManager;->currentTab:I

    return v0
.end method

.method public final setFragments(I)V
    .locals 4

    .line 27
    iget-object v0, p0, Lcom/tamsiree/rxui/fragment/TFragmentManager;->mFragments:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/Fragment;

    .line 28
    sget-object v1, Lcom/tamsiree/rxui/fragment/TFragmentManager;->Companion:Lcom/tamsiree/rxui/fragment/TFragmentManager$Companion;

    iget-object v2, p0, Lcom/tamsiree/rxui/fragment/TFragmentManager;->mFragmentManager:Landroidx/fragment/app/FragmentManager;

    iget v3, p0, Lcom/tamsiree/rxui/fragment/TFragmentManager;->mContainerViewId:I

    invoke-virtual {v1, v2, v0, v3}, Lcom/tamsiree/rxui/fragment/TFragmentManager$Companion;->showFragment(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;I)V

    .line 29
    iput p1, p0, Lcom/tamsiree/rxui/fragment/TFragmentManager;->currentTab:I

    return-void
.end method
