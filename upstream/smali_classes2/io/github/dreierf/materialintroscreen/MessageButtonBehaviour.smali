.class public Lio/github/dreierf/materialintroscreen/MessageButtonBehaviour;
.super Ljava/lang/Object;
.source "MessageButtonBehaviour.java"


# instance fields
.field private clickListener:Landroid/view/View$OnClickListener;

.field private messageButtonText:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/view/View$OnClickListener;Ljava/lang/String;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MessageButtonBehaviour;->clickListener:Landroid/view/View$OnClickListener;

    .line 12
    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/MessageButtonBehaviour;->messageButtonText:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MessageButtonBehaviour;->messageButtonText:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getClickListener()Landroid/view/View$OnClickListener;
    .locals 1

    .line 20
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MessageButtonBehaviour;->clickListener:Landroid/view/View$OnClickListener;

    return-object v0
.end method

.method public getMessageButtonText()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MessageButtonBehaviour;->messageButtonText:Ljava/lang/String;

    return-object v0
.end method
