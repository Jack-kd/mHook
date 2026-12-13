.class Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$2;
.super Landroid/view/ViewOutlineProvider;
.source "RxPopupViewManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->setTipViewElevation(Landroid/widget/TextView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;)V
    .locals 0

    .line 138
    iput-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$2;->this$0:Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 0

    .line 142
    invoke-virtual {p2}, Landroid/graphics/Outline;->setEmpty()V

    return-void
.end method
