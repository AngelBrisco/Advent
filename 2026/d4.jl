bcode_list = open("2026/d4.txt") do file
    readlines(file)
end
bcode_list

bcode=bcode_list[1]

function combinador(c_list,prev_comb)
    out = []
    for c in c_list
        for pcomb in prev_comb
            push!(out,c*pcomb)
        end
    end
    out
end

function patcheck(bcode, tcode)
    #println("bcode:", bcode)
    #println("tcode:", tcode)
    for i in 1:length(bcode)
        #println(bcode[i],"   ",bcode[i]=='?')
        (bcode[i]=='?') && continue
        #println(bcode[i],"   ",tcode[i])
        (bcode[i]!=tcode[i]) && return false
    end
    return true   
end


function min_inst(bcode)
    c_list = unique(join(split(bcode,"?")))
    combs = c_list
    if length(c_list)==1
        return c_list[1]
    end
    if length(c_list)==0
        return "a"
    end
    out=""
    while true
        for pat in combs
            patcheck(bcode, (pat^length(bcode))[1:length(bcode)]) && (out=pat)
        end
        if out!=""
            break
        end
        combs = combinador(c_list,combs)
    end
    return out
end


sum(length.(min_inst.(bcode_list)))

#ejercicio 2 

function char_com(c1,c2)
    (c2=='?') && return true
    (c1=='?')&(c2!='?') &&  return true
    c1==c2 ? (return true) : (return false)    
end


function pat_comp(pat,code)
    pat=collect(pat)
    code=collect(code)
    for i in 1:length(pat)
        if char_com(pat[i],code[i])==false
            return false, pat
        end
        if pat[i]=='?'
            pat[i]=code[i]
        end
    end
    return true, pat
end


function checker2(code)
    for pat_l in 1:length(code)
        pat = '?'^pat_l
        code_exp = code * ("?"^((((length(code)÷pat_l)*pat_l)+pat_l)-(length(code))))
        posible = true
        for i in 1:Int(length(code_exp)/pat_l)
            posible, pat = pat_comp(pat,code_exp[(pat_l*(i-1))+1:(pat_l*i)])
            if posible == false
                break
            end
        end
        if posible==true
            return posible,pat
        end
    end
end


#pruebo que anda para el ejercicio 1
out = [x[2] for x in checker2.(bcode_list)]
sum(length.(out))

#pruebo que anda para el ejercicio 2
code = "rro???g?g?????r???????g???yy?v?o???vb?g???y??v?or????r?o????????r??v?r"
out = checker2(code)
for i in 1:length(out[2])
    if out[2][i] == '?'
        out[2][i]='v'
    end
end
pat = reduce(*,out[2])^10
pat = pat[1:length(code)]
patcheck(code,pat)

long_bcode = reduce(*,bcode_list)
length(long_bcode)
t, pat = checker2(long_bcode)
length(pat)



@time min_inst.(bcode_list)

@time checker2.(bcode_list)

@time checker2(long_bcode)



function fast_min_period_vec(code)
    chars = collect(code)
    n = length(chars)
    
    for L in 1:n
        valid = true
        for offset in 1:L
            expected = '?'
            for idx in offset:L:n
                c = chars[idx]
                if c != '?'
                    if expected == '?'
                        expected = c
                    elseif c != expected
                        valid = false
                        break
                    end
                end
            end
            !valid && break
        end
        valid && return L
    end
    return n
end

@time checker2.(bcode_list)

@time checker2(long_bcode)

@time fast_min_period_vec.(bcode_list)

@time fast_min_period_vec(long_bcode)