tfield = open("2026/d3.txt") do file
    readlines(file)
end

function field2mat(tfield)
    N = length(tfield)
    outmat = falses(N, N)
    for l in 1:N, c in 1:N
        if tfield[l][c] == '#'
            outmat[l, c] = true
        end
    end
    return outmat
end

mfield = field2mat(tfield)

function cheker(mfield)
    N = size(mfield, 1)
    total_squares = 0
    for n in 2:N
        limite = N - n + 1
        @inbounds for i1 in 1:limite, i2 in 1:limite
            if mfield[i1, i2] &&
               mfield[i1, i2 + n - 1] &&
               mfield[i1 + n - 1, i2] &&
               mfield[i1 + n - 1, i2 + n - 1]
                total_squares += 1
            end
        end
    end
    return total_squares
end

@time part1 = cheker(mfield)

function cheker2(mfield)
    N = size(mfield, 1)
    total_squares = 0
    for n in 2:N
        for r in 1:(n - 1)
            limite = N - n + 1
            @inbounds for i1 in 1:limite, i2 in 1:limite
                if mfield[i1, i2 + r] && mfield[i1 + r, i2 + n - 1] && mfield[i1 + n - 1 - r, i2] && mfield[i1 + n - 1, i2 + n - 1 - r]
                    total_squares += 1
                end
            end
        end
    end
    return total_squares
end

@time part2 = cheker2(mfield)
