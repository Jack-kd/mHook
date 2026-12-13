.class Lcn/mhook/activity/debug/FridaAiActivity$9;
.super Ljava/lang/Object;
.source "FridaAiActivity.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaAiActivity;->loadInstalledApps()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaAiActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaAiActivity;)V
    .locals 0

    .line 230
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity$9;->this$0:Lcn/mhook/activity/debug/FridaAiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;)I
    .locals 0

    .line 233
    iget-object p1, p1, Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;->name:Ljava/lang/String;

    iget-object p2, p2, Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 230
    check-cast p1, Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;

    check-cast p2, Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;

    invoke-virtual {p0, p1, p2}, Lcn/mhook/activity/debug/FridaAiActivity$9;->compare(Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;)I

    move-result p1

    return p1
.end method
