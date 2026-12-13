.class Lnet/dongliu/apk/parser/ApkFile$1;
.super Ljava/lang/Object;
.source "ApkFile.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/dongliu/apk/parser/ApkFile;->close()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/dongliu/apk/parser/ApkFile;


# direct methods
.method constructor <init>(Lnet/dongliu/apk/parser/ApkFile;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lnet/dongliu/apk/parser/ApkFile$1;->this$0:Lnet/dongliu/apk/parser/ApkFile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 119
    iget-object v0, p0, Lnet/dongliu/apk/parser/ApkFile$1;->this$0:Lnet/dongliu/apk/parser/ApkFile;

    invoke-static {v0}, Lnet/dongliu/apk/parser/ApkFile;->access$001(Lnet/dongliu/apk/parser/ApkFile;)V

    return-void
.end method
