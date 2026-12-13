.class Lcn/mhook/fragment/HomePageBuilder$1;
.super Ljava/lang/Object;
.source "HomePageBuilder.java"

# interfaces
.implements Lcn/mhook/fragment/GlassListAdapter$ToggleListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/HomePageBuilder;->build(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroid/view/View;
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

    .line 82
    iput-object p1, p0, Lcn/mhook/fragment/HomePageBuilder$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onToggle(Z)Z
    .locals 2

    .line 85
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "debug"

    invoke-static {v1, v0}, Lcn/mhook/App;->setEnable(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 86
    invoke-static {v1}, Lcn/mhook/App;->enable(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-ne v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 88
    iget-object v1, p0, Lcn/mhook/fragment/HomePageBuilder$1;->val$context:Landroid/content/Context;

    if-eqz p1, :cond_1

    const-string/jumbo p1, "\u5df2\u542f\u7528\u8c03\u8bd5"

    goto :goto_1

    :cond_1
    const-string/jumbo p1, "\u5df2\u7981\u7528\u8c03\u8bd5"

    :goto_1
    invoke-static {v1, p1}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    return v0

    .line 90
    :cond_2
    iget-object v1, p0, Lcn/mhook/fragment/HomePageBuilder$1;->val$context:Landroid/content/Context;

    if-eqz p1, :cond_3

    const-string/jumbo p1, "\u8c03\u8bd5\u6a21\u5f0f\u5f00\u542f\u5931\u8d25"

    goto :goto_2

    :cond_3
    const-string/jumbo p1, "\u8c03\u8bd5\u6a21\u5f0f\u5173\u95ed\u5931\u8d25"

    :goto_2
    invoke-static {v1, p1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return v0
.end method
