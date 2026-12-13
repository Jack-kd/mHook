.class public Lcn/mhook/activity/selectapp/SelectAppItem;
.super Ljava/lang/Object;
.source "SelectAppItem.java"


# instance fields
.field appName:Ljava/lang/String;

.field header:Z

.field headerText:Ljava/lang/String;

.field pkg:Ljava/lang/String;

.field select:Ljava/lang/Boolean;

.field ver:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 17
    iput-boolean v0, p0, Lcn/mhook/activity/selectapp/SelectAppItem;->header:Z

    .line 18
    iput-object p1, p0, Lcn/mhook/activity/selectapp/SelectAppItem;->headerText:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, Lcn/mhook/activity/selectapp/SelectAppItem;->pkg:Ljava/lang/String;

    .line 11
    iput-object p2, p0, Lcn/mhook/activity/selectapp/SelectAppItem;->ver:Ljava/lang/String;

    .line 12
    iput-object p3, p0, Lcn/mhook/activity/selectapp/SelectAppItem;->appName:Ljava/lang/String;

    .line 13
    iput-object p4, p0, Lcn/mhook/activity/selectapp/SelectAppItem;->select:Ljava/lang/Boolean;

    return-void
.end method


# virtual methods
.method public getAppName()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcn/mhook/activity/selectapp/SelectAppItem;->appName:Ljava/lang/String;

    return-object v0
.end method

.method public getHeaderText()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lcn/mhook/activity/selectapp/SelectAppItem;->headerText:Ljava/lang/String;

    return-object v0
.end method

.method public getPkg()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcn/mhook/activity/selectapp/SelectAppItem;->pkg:Ljava/lang/String;

    return-object v0
.end method

.method public getSelect()Ljava/lang/Boolean;
    .locals 1

    .line 42
    iget-object v0, p0, Lcn/mhook/activity/selectapp/SelectAppItem;->select:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getVer()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lcn/mhook/activity/selectapp/SelectAppItem;->ver:Ljava/lang/String;

    return-object v0
.end method

.method public isHeader()Z
    .locals 1

    .line 22
    iget-boolean v0, p0, Lcn/mhook/activity/selectapp/SelectAppItem;->header:Z

    return v0
.end method
