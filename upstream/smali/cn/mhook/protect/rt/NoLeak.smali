.class public Lcn/mhook/protect/rt/NoLeak;
.super Ljava/lang/Object;
.source "NoLeak.java"


# static fields
.field public static final err:Ljava/io/PrintStream;

.field public static final out:Ljava/io/PrintStream;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 12
    new-instance v0, Ljava/io/PrintStream;

    new-instance v1, Lcn/mhook/protect/rt/NoLeak$1;

    invoke-direct {v1}, Lcn/mhook/protect/rt/NoLeak$1;-><init>()V

    invoke-direct {v0, v1}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;)V

    sput-object v0, Lcn/mhook/protect/rt/NoLeak;->out:Ljava/io/PrintStream;

    .line 22
    new-instance v0, Ljava/io/PrintStream;

    new-instance v1, Lcn/mhook/protect/rt/NoLeak$2;

    invoke-direct {v1}, Lcn/mhook/protect/rt/NoLeak$2;-><init>()V

    invoke-direct {v0, v1}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;)V

    sput-object v0, Lcn/mhook/protect/rt/NoLeak;->err:Ljava/io/PrintStream;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static tr(Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method
