.class public final synthetic Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lio/reactivex/functions/Cancellable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/io/InputStream;

.field public final synthetic f$2:Ljava/io/BufferedReader;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/io/InputStream;Ljava/io/BufferedReader;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iput-object p2, p0, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda0;->f$1:Ljava/io/InputStream;

    iput-object p3, p0, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda0;->f$2:Ljava/io/BufferedReader;

    return-void
.end method


# virtual methods
.method public final cancel()V
    .locals 3

    .line 0
    iget-object v0, p0, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iget-object v1, p0, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda0;->f$1:Ljava/io/InputStream;

    iget-object v2, p0, Leu/darken/rxshell/shell/RxShell$$ExternalSyntheticLambda0;->f$2:Ljava/io/BufferedReader;

    invoke-static {v0, v1, v2}, Leu/darken/rxshell/shell/RxShell;->lambda$null$5(Ljava/lang/String;Ljava/io/InputStream;Ljava/io/BufferedReader;)V

    return-void
.end method
