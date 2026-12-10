prog = open("2026/d2.txt") do file
    readlines(file)
end
prog=collect(prog[1])

pat="roygbv"
function cont_pasos(prog, pat, pasos=0)
    for i in prog
        if pat[1]==i
            pasos += 6
        end
        pasos += length(split(pat, i)[1])
        pat = i*split(pat,i)[2]*split(pat,i)[1]
    end
    return pasos
end
cont_pasos(prog, pat)


function prog_sort(prog, pat)
    d=Dict([keys=>0 for keys in pat])
    for i in prog
        d[i] = d[i]+1
    end
    out=""
    rpat=reverse(pat)
    fl = 'r'
    while true
        out = out*reduce(*,fill(fl,d[fl]))
        rpat = split(rpat,fl)[2]*split(rpat,fl)[1]
        if length(rpat)==0
            break
        end
        fl = rpat[1]
    end
    return out
end
pat
d = prog_sort(prog, pat)
cont_pasos(d, pat)
