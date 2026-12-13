.class public interface abstract Landroid/app/job/IJobCallback;
.super Ljava/lang/Object;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/job/IJobCallback$_Parcel;,
        Landroid/app/job/IJobCallback$Stub;,
        Landroid/app/job/IJobCallback$Default;
    }
.end annotation


# virtual methods
.method public abstract acknowledgeStartMessage(IZ)V
.end method

.method public abstract acknowledgeStopMessage(IZ)V
.end method

.method public abstract completeWork(II)Z
.end method

.method public abstract dequeueWork(I)Landroid/app/job/JobWorkItem;
.end method

.method public abstract jobFinished(IZ)V
.end method
