def search(cinema,kino):
    toplam=list()
    for i in cinema:
        if i["genre"]==kino:
            toplam.append(i)
        elif len(cinema)==0:
            return -1
    return toplam

cinema = [
    {"title": "Avatar", "genre": "Fantastika", "price": 40000},
    {"title": "Sherlock", "genre": "Detektiv", "price": 30000},
    {"title": "Oq yo‘l", "genre": "Drama", "price": 25000},
    {"title": "Dune", "genre": "Fantastika", "price": 35000}
]
print(search(cinema,"Fantastika"))
