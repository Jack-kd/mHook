.class Lcn/mhook/fragment/HomePageBuilder$18;
.super Ljava/lang/Object;
.source "HomePageBuilder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/HomePageBuilder;->buildSettings(Landroid/content/Context;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 217
    iput-object p1, p0, Lcn/mhook/fragment/HomePageBuilder$18;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 218
    iget-object p1, p0, Lcn/mhook/fragment/HomePageBuilder$18;->val$context:Landroid/content/Context;

    const/16 v0, 0x17

    invoke-static {p1, v0}, Lcn/mhook/fragment/HomePageBuilder;->-$$Nest$smopenInlinePage(Landroid/content/Context;I)V

    return-void
.end method
