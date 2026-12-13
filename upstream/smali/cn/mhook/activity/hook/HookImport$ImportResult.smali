.class public Lcn/mhook/activity/hook/HookImport$ImportResult;
.super Ljava/lang/Object;
.source "HookImport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/activity/hook/HookImport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ImportResult"
.end annotation


# instance fields
.field public duplicate:I

.field public onDone:Ljava/lang/Runnable;

.field public overwriteAll:Z

.field public skipAll:Z

.field public success:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 340
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
