.class public Lcn/mhook/fragment/NavEntry;
.super Ljava/lang/Object;
.source "NavEntry.java"


# instance fields
.field public final action:Ljava/lang/Runnable;

.field public final badge:Ljava/lang/String;

.field public final icon:I

.field public final key:Ljava/lang/String;

.field public final page:I

.field public final subtitle:Ljava/lang/String;

.field public final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Runnable;)V
    .locals 8

    const/4 v1, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    move-object v7, p6

    .line 36
    invoke-direct/range {v0 .. v7}, Lcn/mhook/fragment/NavEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Runnable;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Runnable;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcn/mhook/fragment/NavEntry;->key:Ljava/lang/String;

    .line 26
    iput-object p2, p0, Lcn/mhook/fragment/NavEntry;->title:Ljava/lang/String;

    .line 27
    iput-object p3, p0, Lcn/mhook/fragment/NavEntry;->subtitle:Ljava/lang/String;

    .line 28
    iput p4, p0, Lcn/mhook/fragment/NavEntry;->icon:I

    .line 29
    iput-object p5, p0, Lcn/mhook/fragment/NavEntry;->badge:Ljava/lang/String;

    .line 30
    iput p6, p0, Lcn/mhook/fragment/NavEntry;->page:I

    .line 31
    iput-object p7, p0, Lcn/mhook/fragment/NavEntry;->action:Ljava/lang/Runnable;

    return-void
.end method
