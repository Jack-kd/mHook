.class public Lcn/mhook/activity/hook/HookActivityItem;
.super Ljava/lang/Object;
.source "HookActivityItem.java"


# instance fields
.field appName:Ljava/lang/String;

.field author:Ljava/lang/String;

.field cfgId:Ljava/lang/String;

.field cfgKey:Ljava/lang/String;

.field detail:Ljava/lang/String;

.field enable:Ljava/lang/Boolean;

.field pkg:Ljava/lang/String;

.field time:Ljava/lang/String;

.field ver:Ljava/lang/String;

.field verification:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object p1, p0, Lcn/mhook/activity/hook/HookActivityItem;->pkg:Ljava/lang/String;

    .line 10
    iput-object p2, p0, Lcn/mhook/activity/hook/HookActivityItem;->appName:Ljava/lang/String;

    .line 11
    iput-object p3, p0, Lcn/mhook/activity/hook/HookActivityItem;->detail:Ljava/lang/String;

    .line 12
    iput-object p4, p0, Lcn/mhook/activity/hook/HookActivityItem;->author:Ljava/lang/String;

    .line 13
    iput-object p5, p0, Lcn/mhook/activity/hook/HookActivityItem;->time:Ljava/lang/String;

    .line 14
    iput-object p6, p0, Lcn/mhook/activity/hook/HookActivityItem;->ver:Ljava/lang/String;

    .line 15
    iput-object p7, p0, Lcn/mhook/activity/hook/HookActivityItem;->cfgKey:Ljava/lang/String;

    .line 16
    iput-object p8, p0, Lcn/mhook/activity/hook/HookActivityItem;->cfgId:Ljava/lang/String;

    .line 17
    iput-object p9, p0, Lcn/mhook/activity/hook/HookActivityItem;->verification:Ljava/lang/Boolean;

    .line 18
    iput-object p10, p0, Lcn/mhook/activity/hook/HookActivityItem;->enable:Ljava/lang/Boolean;

    return-void
.end method


# virtual methods
.method public getAppName()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityItem;->appName:Ljava/lang/String;

    return-object v0
.end method

.method public getAuthor()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityItem;->author:Ljava/lang/String;

    return-object v0
.end method

.method public getCfgId()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityItem;->cfgId:Ljava/lang/String;

    return-object v0
.end method

.method public getCfgKey()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityItem;->cfgKey:Ljava/lang/String;

    return-object v0
.end method

.method public getDetail()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityItem;->detail:Ljava/lang/String;

    return-object v0
.end method

.method public getEnable()Ljava/lang/Boolean;
    .locals 1

    .line 58
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityItem;->enable:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getPkg()Ljava/lang/String;
    .locals 1

    .line 22
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityItem;->pkg:Ljava/lang/String;

    return-object v0
.end method

.method public getTime()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityItem;->time:Ljava/lang/String;

    return-object v0
.end method

.method public getVer()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityItem;->ver:Ljava/lang/String;

    return-object v0
.end method

.method public getVerification()Ljava/lang/Boolean;
    .locals 1

    .line 54
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityItem;->verification:Ljava/lang/Boolean;

    return-object v0
.end method
