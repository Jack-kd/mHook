.class public Lcn/mhook/fragment/GlassItem;
.super Ljava/lang/Object;
.source "GlassItem.java"


# static fields
.field public static final TYPE_NAV:I = 0x0

.field public static final TYPE_TOGGLE:I = 0x1


# instance fields
.field public accentColor:I

.field public badge:Ljava/lang/String;

.field public badgeColor:I

.field public icon:I

.field public name:Ljava/lang/String;

.field public onClick:Landroid/view/View$OnClickListener;

.field public subtitle:Ljava/lang/String;

.field public type:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 9

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    .line 20
    invoke-direct/range {v0 .. v8}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcn/mhook/fragment/GlassItem;->name:Ljava/lang/String;

    .line 26
    iput-object p2, p0, Lcn/mhook/fragment/GlassItem;->subtitle:Ljava/lang/String;

    .line 27
    iput p3, p0, Lcn/mhook/fragment/GlassItem;->icon:I

    .line 28
    iput p4, p0, Lcn/mhook/fragment/GlassItem;->accentColor:I

    .line 29
    iput-object p5, p0, Lcn/mhook/fragment/GlassItem;->badge:Ljava/lang/String;

    .line 30
    iput p6, p0, Lcn/mhook/fragment/GlassItem;->badgeColor:I

    .line 31
    iput p7, p0, Lcn/mhook/fragment/GlassItem;->type:I

    .line 32
    iput-object p8, p0, Lcn/mhook/fragment/GlassItem;->onClick:Landroid/view/View$OnClickListener;

    return-void
.end method
