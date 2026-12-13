.class Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$7;
.super Ljava/lang/Object;
.source "ConsolePageBuilder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->apply(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

.field final synthetic val$prevHeight:I


# direct methods
.method constructor <init>(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 347
    iput-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$7;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    iput p2, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$7;->val$prevHeight:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 350
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$7;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    iget-object v0, v0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    iget v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$7;->val$prevHeight:I

    sub-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 352
    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$7;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    iget-object v1, v1, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->scroll:Landroid/widget/ScrollView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Landroid/widget/ScrollView;->scrollBy(II)V

    :cond_0
    return-void
.end method
