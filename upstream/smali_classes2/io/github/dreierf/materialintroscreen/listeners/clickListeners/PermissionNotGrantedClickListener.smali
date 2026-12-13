.class public Lio/github/dreierf/materialintroscreen/listeners/clickListeners/PermissionNotGrantedClickListener;
.super Ljava/lang/Object;
.source "PermissionNotGrantedClickListener.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final activity:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

.field private final translationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;


# direct methods
.method public constructor <init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/listeners/clickListeners/PermissionNotGrantedClickListener;->activity:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    .line 14
    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/listeners/clickListeners/PermissionNotGrantedClickListener;->translationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 19
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/listeners/clickListeners/PermissionNotGrantedClickListener;->translationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->error()V

    .line 20
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/listeners/clickListeners/PermissionNotGrantedClickListener;->activity:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->showPermissionsNotGrantedError()V

    return-void
.end method
