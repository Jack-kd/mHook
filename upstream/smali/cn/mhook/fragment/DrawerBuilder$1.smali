.class Lcn/mhook/fragment/DrawerBuilder$1;
.super Ljava/lang/Object;
.source "DrawerBuilder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/DrawerBuilder;->render(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/util/List;Lcn/mhook/fragment/DrawerBuilder$OnEntryClick;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$entry:Lcn/mhook/fragment/NavEntry;

.field final synthetic val$listener:Lcn/mhook/fragment/DrawerBuilder$OnEntryClick;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/DrawerBuilder$OnEntryClick;Lcn/mhook/fragment/NavEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 41
    iput-object p1, p0, Lcn/mhook/fragment/DrawerBuilder$1;->val$listener:Lcn/mhook/fragment/DrawerBuilder$OnEntryClick;

    iput-object p2, p0, Lcn/mhook/fragment/DrawerBuilder$1;->val$entry:Lcn/mhook/fragment/NavEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 44
    iget-object p1, p0, Lcn/mhook/fragment/DrawerBuilder$1;->val$listener:Lcn/mhook/fragment/DrawerBuilder$OnEntryClick;

    iget-object v0, p0, Lcn/mhook/fragment/DrawerBuilder$1;->val$entry:Lcn/mhook/fragment/NavEntry;

    invoke-interface {p1, v0}, Lcn/mhook/fragment/DrawerBuilder$OnEntryClick;->onClick(Lcn/mhook/fragment/NavEntry;)V

    return-void
.end method
