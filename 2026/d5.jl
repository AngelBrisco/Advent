ordenes = open("2026/d5.txt") do file
    readlines(file)
end
ordenes
ordenes = split(ordenes[1])

ordenes=replace.(ordenes,"["=>"","]"=>"")

function procesador(orden)
    out="0"
    for paso in orden
        if paso == "bksp"
            if length(out)==1
                out="0"
            else 
                out=out[1:end-1]
            end
            continue
        end
        if paso == "oct"
            out=parse(Int,out)
            out = string(out, base = 8)
            continue
        end
        if paso == "null"
            continue
        end
        if occursin("*",paso)
            paso = replace(paso, "*"=>"")
            out=parse(Int,out)
            paso=parse(Int,paso)
            out = out * paso
            out = string(out)
            continue
        end
        if occursin("/",paso)
            paso = replace(paso, "/"=>"")
            out=parse(Int,out)
            paso=parse(Int,paso)
            out = out ÷ paso
            out = string(out)
            continue
        end
        if occursin("->",paso)
            paso = split(paso, "->")
            out = replace(out, paso[1]=>paso[2])
            continue
        end
        out = out*paso
    end
    out=parse(Int,out)
end

ordenes
orden_prueba=[ordenes[1],ordenes[2],ordenes[4]]
procesador(orden_prueba)
ordenes

function combinador(ordenes)
    out = []
    push!(ordenes, "null")
    todas = [[a,b,c] for a in ordenes for b in ordenes for c in ordenes]
    for comb in todas
        if comb==[]
            continue
        end
        if occursin("null",comb[1])
            continue
        end
        if occursin("*",comb[1])
            continue
        end
        if occursin("/",comb[1])
            continue
        end
        if occursin("b",comb[1])
            continue
        end
        if occursin("o",comb[1])
            continue
        end
        """if occursin(">",comb[1])
            continue
        end"""
        push!(out,comb)
    end
    out
end


combinaciones = combinador(ordenes)
comb_proc = procesador.(combinaciones)
sort(unique(comb_proc))
sum(unique(comb_proc))


#ahora hay que probar cualquier cantidad de teclas para obtener todas las combinaciones posibles 


ordenes = open("2026/d5.txt") do file
    readlines(file)
end
ordenes
ordenes = split(ordenes[1])

ordenes=replace.(ordenes,"["=>"","]"=>"")

function all_numbers(ordenes)
    numeros = ["0"]
    resultados=[]
    numeros_checkeados=[]
    c=0
    while numeros!=[]
        c+=1
        for n in numeros
            for paso in ordenes
                #println(paso)
                out = n
                if paso == "bksp"
                    if length(out)==1
                        out="0"
                    else 
                        out=out[1:end-1]
                    end
                    push!(resultados,out)
                    continue
                end
                if paso == "oct"
                    out = parse(Int,out)
                    out = string(out, base = 8)
                    push!(resultados,out)
                    continue
                end
                if occursin("*",paso)
                    paso = replace(paso, "*"=>"")
                    out=parse(Int,out)
                    paso=parse(Int,paso)
                    out = out * paso
                    out = string(out)
                    push!(resultados,out)
                    continue
                end
                if occursin("/",paso)
                    paso = replace(paso, "/"=>"")
                    out=parse(Int,out)
                    paso=parse(Int,paso)
                    out = out ÷ paso
                    out = string(out)
                    push!(resultados,out)
                    continue
                end
                if occursin("->",paso)
                    paso = split(paso, "->")
                    out = replace(out, paso[1]=>paso[2])
                    push!(resultados,out)
                    continue
                end
                out = out*paso
                push!(resultados,out)
            end       
        end
        resultados = string.((unique(parse.(Int,resultados))))
        append!(numeros_checkeados,numeros)
        numeros = [x for x in resultados if (!in(x,numeros_checkeados))&(parse(Int,x)<=9999)]
        resultados=[]
    end
    return resultados, numeros_checkeados, numeros
end

resultados, numeros_checkeados, numeros = all_numbers(ordenes)

numeros_checkeados
unique(numeros_checkeados)
sum(parse.(Int32,numeros_checkeados))