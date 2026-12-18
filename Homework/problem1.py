def count(nums:list):
    sonlar=dict()
    if len(nums)==0:
        print(-1)
        return
    for i in nums:
        sonlar[i]=sonlar.get(i,0) + 1
    max2=max(sonlar.values())
    for i,j in sonlar.items():
        if j==max2:
            son=i
            print(son)
nums=list()
count(nums)