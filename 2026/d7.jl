instrucciones = open("2026/d7.txt") do file
    readlines(file)
end
instrucciones
inst_dict = Dict(split(inst," ")[1]=>inst for inst in instrucciones )

function solve_instruction(inst,x=0,y=0,inst_dict=inst_dict)
    inst = inst_dict[inst]
    if occursin("is at",inst)
        nx, ny = parse.(Int,split(split(inst, "is at ")[2],","))
        x = x+nx
        y = y+ny
        return x,y
    end
    if occursin("from",inst)
        inst = split(inst, "is ")[2]
        inst, ref =  split(inst, " from ")
        nx, ny = parse.(Int,split(inst,","))
        x = x+nx
        y = y+ny
        return solve_instruction(ref,x,y)
    end
    if occursin("between",inst)
        ref1, ref2 = split(split(inst, "between ")[2]," and ")
        x1, y1 = solve_instruction(ref1,x,y)
        x2, y2 = solve_instruction(ref2,x,y)
        x = Int((x1+x2)/2)
        y = Int((y1+y2)/2)
        return x,y
    end
end

keys(inst_dict)
inst = "SHOVEL"

solve_instruction(inst)

#ejercicio 1
solve_instruction("SHOVEL")


#ejercicio 2

using LinearAlgebra

instrucciones = readlines("2026/d7.txt")

# 1. Recolectar todos los nombres únicos de ubicaciones
nodos = Set{String}()
for linea in instrucciones
    p = split(linea)
    push!(nodos, String(p[1]))
    if p[3] == "between"
        push!(nodos, String(p[4]), String(p[6]))
    elseif p[3] != "at"
        push!(nodos, String(p[5]))
    end
end

lista_nodos = sort(collect(nodos))
idx = Dict(nombre => i for (i, nombre) in enumerate(lista_nodos))
n = length(lista_nodos)
m = length(instrucciones)

# 2. Construir el sistema lineal A * vars = bx, by
A = zeros(Float64, m, n)
bx = zeros(Float64, m)
by = zeros(Float64, m)

for (fila, linea) in enumerate(instrucciones)
    p = split(linea)
    dest = String(p[1])
    if p[3] == "at"
        x, y = parse.(Float64, split(p[4], ","))
        A[fila, idx[dest]] = 1.0
        bx[fila] = x
        by[fila] = y
    elseif p[3] == "between"
        r1, r2 = String(p[4]), String(p[6])
        A[fila, idx[dest]] = 2.0
        A[fila, idx[r1]]   = -1.0
        A[fila, idx[r2]]   = -1.0
    else
        dx, dy = parse.(Float64, split(p[3], ","))
        ref = String(p[5])
        A[fila, idx[dest]] = 1.0
        A[fila, idx[ref]]  = -1.0
        bx[fila] = dx
        by[fila] = dy
    end
end

# 3. Resolver por mínimos cuadrados / eliminación (A \ b)
sol_x = round.(Int, A \ bx)
sol_y = round.(Int, A \ by)

ix = idx["X"]
println("Parte 2 (X): $(sol_x[ix]),$(sol_y[ix])")

A
bx
by
