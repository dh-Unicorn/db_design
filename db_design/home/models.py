import datetime

from django.db import models
from django.utils import timezone

# Create your models here.
class User(models.Model):
    no = models.CharField(max_length=10)
    name = models.CharField(max_length=20)
    def __str__(self):
        return self.name

class pub_date(models.Model):
    pub_date = models.DateField()
    name = models.CharField(max_length=20,default='jd')

    def __str__(self):
        return self.name