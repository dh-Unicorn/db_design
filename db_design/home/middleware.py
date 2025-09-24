def simple_middleware(get_response):
    def middleware(request):
        username = request.COOKIES.get('username')
        if username is None:
            print('username is None')

        response = get_response(request)
        return response

    return middleware
