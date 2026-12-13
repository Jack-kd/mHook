.class public interface abstract Lcn/mhook/sodump/core/ElfImage$MemoryReader;
.super Ljava/lang/Object;
.source "ElfImage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/sodump/core/ElfImage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "MemoryReader"
.end annotation


# virtual methods
.method public abstract read(J[BII)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
