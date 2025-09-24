from django.shortcuts import render, redirect
from django.http import HttpResponse
from .models import pub_date
from django.template import loader
from django.views import View
from django.contrib.auth.mixins import LoginRequiredMixin


# Create your views here.
def detail(request, pub_date_id):
    return redirect('/home/')


def purchase(request, pub_date_id):
    return HttpResponse("Are you sure to buy %s" % pub_date_id)


def index(request):
    lastest_product = pub_date.objects.order_by('-pub_date')[:5]
    template = loader.get_template("home/index.html")
    context = {'lastest_product': lastest_product}
    #print(request.META)
    print('#########################################')
    print(request.COOKIES.get('sessionid'))
    return HttpResponse(template.render(context, request))


def get_headers(request):
    print(request.META['CONTENT_TYPE'])
    return HttpResponse('OK')


def set_cookie(request):
    username = request.GET.get('username')
    response = HttpResponse('set_cookie')
    response.set_cookie('username', username)
    return response


def get_cookie(request):
    cookies = request.COOKIES
    username = cookies.get('username')

    return HttpResponse(username)


def set_session(request):
    print(request.COOKIES)
    user_id = 666
    request.session['user_id'] = user_id

    return HttpResponse('set_session')


def get_session(request):
    print(request.COOKIES)
    user_id = request.session['user_id']
    return HttpResponse('get_session')


class LoginView(View):
    def get(self, request):
        return HttpResponse('get')

    def post(self, request):
        return HttpResponse('post')


class CenterView(LoginRequiredMixin, View):

    def get(self):
        pass

    def post(self):
        pass


class HomeView(View):
    def get(self, request):
        sessionid = request.COOKIES.get('sessionid')
        template = loader.get_template("home/index.html")
        context = {
            'sessionid': sessionid,
        }
        return HttpResponse(template.render(context, request))

    def post(self, request):
        pass
