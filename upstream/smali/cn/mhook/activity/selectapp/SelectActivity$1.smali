.class Lcn/mhook/activity/selectapp/SelectActivity$1;
.super Ljava/lang/Object;
.source "SelectActivity.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/activity/selectapp/SelectActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcn/mhook/activity/selectapp/SelectAppItem;",
        ">;"
    }
.end annotation


# instance fields
.field private final collator:Ljava/text/Collator;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    sget-object v0, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-static {v0}, Ljava/text/Collator;->getInstance(Ljava/util/Locale;)Ljava/text/Collator;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/selectapp/SelectActivity$1;->collator:Ljava/text/Collator;

    return-void
.end method


# virtual methods
.method public compare(Lcn/mhook/activity/selectapp/SelectAppItem;Lcn/mhook/activity/selectapp/SelectAppItem;)I
    .locals 2

    .line 45
    invoke-virtual {p1}, Lcn/mhook/activity/selectapp/SelectAppItem;->getAppName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    if-nez v0, :cond_0

    move-object p1, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcn/mhook/activity/selectapp/SelectAppItem;->getAppName()Ljava/lang/String;

    move-result-object p1

    .line 46
    :goto_0
    invoke-virtual {p2}, Lcn/mhook/activity/selectapp/SelectAppItem;->getAppName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Lcn/mhook/activity/selectapp/SelectAppItem;->getAppName()Ljava/lang/String;

    move-result-object v1

    .line 47
    :goto_1
    iget-object p2, p0, Lcn/mhook/activity/selectapp/SelectActivity$1;->collator:Ljava/text/Collator;

    invoke-virtual {p2, p1, v1}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 40
    check-cast p1, Lcn/mhook/activity/selectapp/SelectAppItem;

    check-cast p2, Lcn/mhook/activity/selectapp/SelectAppItem;

    invoke-virtual {p0, p1, p2}, Lcn/mhook/activity/selectapp/SelectActivity$1;->compare(Lcn/mhook/activity/selectapp/SelectAppItem;Lcn/mhook/activity/selectapp/SelectAppItem;)I

    move-result p1

    return p1
.end method
