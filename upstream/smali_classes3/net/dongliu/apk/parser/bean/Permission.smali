.class public Lnet/dongliu/apk/parser/bean/Permission;
.super Ljava/lang/Object;
.source "Permission.java"


# instance fields
.field private final description:Ljava/lang/String;

.field private final group:Ljava/lang/String;

.field private final icon:Ljava/lang/String;

.field private final label:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final protectionLevel:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/Permission;->name:Ljava/lang/String;

    .line 22
    iput-object p2, p0, Lnet/dongliu/apk/parser/bean/Permission;->label:Ljava/lang/String;

    .line 23
    iput-object p3, p0, Lnet/dongliu/apk/parser/bean/Permission;->icon:Ljava/lang/String;

    .line 24
    iput-object p4, p0, Lnet/dongliu/apk/parser/bean/Permission;->description:Ljava/lang/String;

    .line 25
    iput-object p5, p0, Lnet/dongliu/apk/parser/bean/Permission;->group:Ljava/lang/String;

    .line 26
    iput-object p6, p0, Lnet/dongliu/apk/parser/bean/Permission;->protectionLevel:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/Permission;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getGroup()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/Permission;->group:Ljava/lang/String;

    return-object v0
.end method

.method public getIcon()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/Permission;->icon:Ljava/lang/String;

    return-object v0
.end method

.method public getLabel()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/Permission;->label:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/Permission;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getProtectionLevel()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 51
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/Permission;->protectionLevel:Ljava/lang/String;

    return-object v0
.end method
