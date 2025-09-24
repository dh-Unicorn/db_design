from django.contrib import admin

from .models import User
from .models import pub_date

admin.site.register(User)
admin.site.register(pub_date)
# Register your models here.
