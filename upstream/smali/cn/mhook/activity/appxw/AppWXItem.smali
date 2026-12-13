.class public Lcn/mhook/activity/appxw/AppWXItem;
.super Ljava/lang/Object;
.source "AppWXItem.java"


# instance fields
.field appName:Ljava/lang/String;

.field pkg:Ljava/lang/String;

.field ver:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object p1, p0, Lcn/mhook/activity/appxw/AppWXItem;->pkg:Ljava/lang/String;

    .line 8
    iput-object p2, p0, Lcn/mhook/activity/appxw/AppWXItem;->ver:Ljava/lang/String;

    .line 9
    iput-object p3, p0, Lcn/mhook/activity/appxw/AppWXItem;->appName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAppName()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppWXItem;->appName:Ljava/lang/String;

    return-object v0
.end method

.method public getPkg()Ljava/lang/String;
    .locals 1

    .line 13
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppWXItem;->pkg:Ljava/lang/String;

    return-object v0
.end method

.method public getVer()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppWXItem;->ver:Ljava/lang/String;

    return-object v0
.end method
