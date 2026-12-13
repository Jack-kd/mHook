.class Lcn/mhook/fragment/HomePageBuilder$20;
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

    .line 225
    iput-object p1, p0, Lcn/mhook/fragment/HomePageBuilder$20;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 226
    iget-object p1, p0, Lcn/mhook/fragment/HomePageBuilder$20;->val$context:Landroid/content/Context;

    const-string v0, "https://hooknext.me"

    invoke-static {p1, v0}, Lcn/mhook/fragment/HomePageBuilder;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
