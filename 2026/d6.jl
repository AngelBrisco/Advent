instrucciones = open("2026/d6.txt") do file
    readlines(file)
end
instrucciones

function gen_conex(instrucciones)
    conexiones = Dict()
    for l in instrucciones
        o, d = split(l, "-")
        d = split(d,",")
        o = parse(Int,o)
        d = parse.(Int,d)
        for i in d
            if o in keys(conexiones)
                append!(conexiones[o],i)
            else
                conexiones[o] = [i]
            end
            if i in keys(conexiones)
                append!(conexiones[i],o)
            else
                conexiones[i] = [o]
            end
        end
    end    
    return conexiones
end

dict_con = gen_conex(instrucciones)
dict_val = Dict([k=>length(dict_con[k]) for k in keys(dict_con)])
sort(collect(dict_val), by=last)

dict_val_aug=Dict(k=>0 for k in keys(dict_val))

while length(dict_val_aug)>1
    for k in keys(dict_val_aug)
        for d in dict_con[k]
            dict_val_aug[k]=dict_val_aug[k]+dict_val[d]
        end
    end
    a1 = unique(values(dict_val_aug))
    a1 = sort(a1)
    dict_val=dict_val_aug
    dict_val_aug=Dict(k=>dict_val[k] for k in keys(dict_val) if dict_val[k]==maximum(a1))
end

collect(keys(dict_val_aug))[1]


dict_con




#ahora los hdp te hacen formar la grilla y rotarla y te preguntan que hay en cada posicion
#asi que hay que hacer la grilla



dict_con
#largo por lado
sqrt(length(dict_con))  

esquinas = [x for x in keys(dict_con) if length(dict_con[x])==2]
ubic_desc = collect(keys(dict_con))

#busca primera linea

function generador_linea(esquinas,pos,fl,dict_con)
    linea = [esquinas[pos]]
    fl = fl=="f" ? 1 : 2
    pos = dict_con[esquinas[pos]][fl]
    while !in(pos,esquinas)
        push!(linea,pos)
        for new_pos in dict_con[pos]
            if new_pos in linea
                    continue
            end
            if length(dict_con[new_pos])==3
                pos = new_pos
                continue
            end
            if length(dict_con[new_pos])==2
                pos = new_pos
                push!(linea,pos)
            end
        end
    end
    linea
end

generador_linea(esquinas,1,"f",dict_con)
generador_linea(esquinas,1,"c",dict_con)
generador_linea(esquinas,2,"f",dict_con)
generador_linea(esquinas,2,"c",dict_con)

function gen_grid(esquinas,dict_con)
    #genero grilla vacia
    lado = Int(sqrt(length(dict_con)))
    grid = zeros(Int32,lado,lado)
    #fila1
    grid[1,:]= generador_linea(esquinas,1,"f",dict_con)
    #columna1
    grid[:,1]= generador_linea(esquinas,1,"c",dict_con)
    #esquina opuesta faltante
    esq_falt = [x for x in 1:4 if !in(esquinas[x],grid)][1]
    #ultima fila
    grid[end,:]= reverse(generador_linea(esquinas,esq_falt,"f",dict_con))
    #ultima columna
    grid[:,end]= reverse(generador_linea(esquinas,esq_falt,"c",dict_con))
    #fila 2
    for i in 2:lado-1
        grid[2,i] = [x for x in dict_con[grid[1,i]] if !in(x,grid[1:2,i-1:i+1])][1]
    end
    #demas filas 
    for f in 2:lado-2
        for c in 2:lado-1
            println(f,c)
            grid[f+1,c] = [x for x in dict_con[grid[f,c]] if !in(x,grid[f-1:f+1,c-1:c+1])][1]
        end
    end
    grid
end


grid = gen_grid(esquinas,dict_con)
#controlamos que da el mismo resultado que antes 
grid[21,21]


#donde esta 1
[47,30]
findfirst(isequal(1), grid)
47-28
30-5

#donde esta 2
[29,59]
findfirst(isequal(2), grid)
29-10
59-34

#donde esta 3
[56,35]
findfirst(isequal(3), grid)
56-37
35-10

#los tres numeros se trasladaron +19, +25

findfirst(isequal(2026), grid)
22+19
28+25