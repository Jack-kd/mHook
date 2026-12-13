.class Lcn/mhook/fragment/page/ForumPage$4;
.super Ljava/lang/Object;
.source "ForumPage.java"

# interfaces
.implements Landroid/webkit/DownloadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/ForumPage;->load()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/ForumPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/ForumPage;)V
    .locals 0

    .line 268
    iput-object p1, p0, Lcn/mhook/fragment/page/ForumPage$4;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDownloadStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 272
    iget-object p2, p0, Lcn/mhook/fragment/page/ForumPage$4;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-static {p2, p1}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$mopenExternal(Lcn/mhook/fragment/page/ForumPage;Landroid/net/Uri;)V

    return-void
.end method
