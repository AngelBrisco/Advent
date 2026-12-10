s = open("2026/d1.txt") do file
    readlines(file)
end
s
d = Dict()
for i in s
    if i in keys(d)
        d[i] = d[i] +  1
    else
        d[i] = 1
    end
end

#diccionario a matriz
d_matrix=zeros(length(d),2)
d_matrix[:,1]=parse.(Int32,keys(d))
d_matrix[:,2]=collect(values(d))

#sort de la matriz por filas
dmo=sortslices(d_matrix, dims=1, by=x->x[2])

Int(reduce(*,dmo[:,1][end-2:end]))
Int(reduce(*,dmo[:,1][1:3]))


ordenado = sort(collect(d), by = last)
parte1 = prod(parse.(Int,(first.(ordenado[end-2:end]))))
parte2 = prod(parse.(Int,(first.(ordenado[1:3]))))