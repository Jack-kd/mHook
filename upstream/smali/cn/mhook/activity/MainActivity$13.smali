.class Lcn/mhook/activity/MainActivity$13;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/MainActivity;->showSearch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/MainActivity;

.field final synthetic val$adapter:Landroid/widget/ArrayAdapter;

.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$shown:Ljava/util/List;


# direct methods
.method constructor <init>(Lcn/mhook/activity/MainActivity;Landroid/widget/EditText;Ljava/util/List;Landroid/widget/ArrayAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 698
    iput-object p1, p0, Lcn/mhook/activity/MainActivity$13;->this$0:Lcn/mhook/activity/MainActivity;

    iput-object p2, p0, Lcn/mhook/activity/MainActivity$13;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lcn/mhook/activity/MainActivity$13;->val$shown:Ljava/util/List;

    iput-object p4, p0, Lcn/mhook/activity/MainActivity$13;->val$adapter:Landroid/widget/ArrayAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 701
    iget-object v0, p0, Lcn/mhook/activity/MainActivity$13;->val$input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 702
    iget-object v1, p0, Lcn/mhook/activity/MainActivity$13;->val$shown:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 703
    iget-object v1, p0, Lcn/mhook/activity/MainActivity$13;->val$adapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v1}, Landroid/widget/ArrayAdapter;->clear()V

    .line 704
    iget-object v1, p0, Lcn/mhook/activity/MainActivity$13;->this$0:Lcn/mhook/activity/MainActivity;

    invoke-static {v1}, Lcn/mhook/activity/MainActivity;->-$$Nest$fgetsections(Lcn/mhook/activity/MainActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcn/mhook/fragment/FunctionCatalog$Section;

    .line 705
    iget-object v2, v2, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcn/mhook/fragment/NavEntry;

    .line 706
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, v3, Lcn/mhook/fragment/NavEntry;->title:Ljava/lang/String;

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, v3, Lcn/mhook/fragment/NavEntry;->subtitle:Ljava/lang/String;

    if-eqz v4, :cond_1

    iget-object v4, v3, Lcn/mhook/fragment/NavEntry;->subtitle:Ljava/lang/String;

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 707
    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 708
    :cond_2
    iget-object v4, p0, Lcn/mhook/activity/MainActivity$13;->val$shown:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 709
    iget-object v4, p0, Lcn/mhook/activity/MainActivity$13;->val$adapter:Landroid/widget/ArrayAdapter;

    iget-object v3, v3, Lcn/mhook/fragment/NavEntry;->title:Ljava/lang/String;

    invoke-virtual {v4, v3}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    goto :goto_0

    .line 713
    :cond_3
    iget-object v0, p0, Lcn/mhook/activity/MainActivity$13;->val$adapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    return-void
.end method
