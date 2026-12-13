.class public Lnet/dongliu/apk/parser/struct/resource/LibraryEntry;
.super Ljava/lang/Object;
.source "LibraryEntry.java"


# instance fields
.field private name:Ljava/lang/String;

.field private packageId:I


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/LibraryEntry;->packageId:I

    .line 17
    iput-object p2, p0, Lnet/dongliu/apk/parser/struct/resource/LibraryEntry;->name:Ljava/lang/String;

    return-void
.end method
