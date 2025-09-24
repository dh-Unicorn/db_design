from django.urls import path

# import views
from . import views

urlpatterns = [
    path("", views.index, name="index"),
    path("<int:pub_date_id>/", views.detail, name='detail'),
    path("<int:pub_date_id>/purchase", views.purchase, name='purchase'),
    path("set_cookie/", views.set_cookie, name='set_cookie'),
    path("get_cookie/", views.get_cookie, name='get_cookie'),
    path("set_session/", views.set_session, name='set_session'),
    path("get_session/", views.get_session, name='get_session'),
    path("login/", views.LoginView.as_view()),
    path("personal/", views.CenterView.as_view()),
    path("home/", views.HomeView.as_view()),
]
