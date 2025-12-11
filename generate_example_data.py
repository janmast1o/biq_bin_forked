if __name__ == "__main__":
    F_sparse = [
        (4, 5, 3), (1, 5, 5), (1, 7, 4), 
        (2, 7, 6), (2, 6, 5), (3, 6, 7), 
        (4, 7, 1), (5, 7, 1), (1, 2, 1), 
        (2, 3, 2)
    ]

    n = 7
    print(f"{n**2} {2*n}")

    # QAP Problem variable remapping x_ik = x'_a, where a = (i-1)*n + k
    # Adding constraints: for each i: sum_{k=1}{n} x_ik = 1
    # i.e. only one facility per object
    print("A")
    for row in range(1, n+1):
        column_offset = (row-1) * n
        for j in range(1, n+1):
            print(f"{row} {column_offset+j} {1}")

    #Adding constraints: for each k: sum_{i=1}{n} x_ik = 1   
    # # i.e. only one object per facility
    for row in range(n+1, 2*n+1):
        k = row - n
        for j in range(1, n+1):
            print(f"{row} {k + (j-1)*n} {1}")

    print("b")
    for row in range(1, 2*n+1):
        print(f"{row} {1}")

    print("F")
    for i, j, value in F_sparse:
        if i > j: 
            i, j = j, i

        for k in range(1, n+1):
            for l in range(1, n+1):
                if k == l: continue
                print(f"{(i-1)*n + k} {(j-1)*n + l} {value * abs(k-l)}")   

    print("c")
    for i in range(1, n**2+1):
        print(f"{i} {0}")

