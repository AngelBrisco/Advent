using DataStructures # Required for PriorityQueue

"""
    parse_grid(filepath::String) -> Matrix{Int}

Parses the input file into a 2D matrix of integers.
"""
function parse_grid(filepath::String)
    lines = readlines(filepath)
    # Convert each line to a vector of ints, hcat them into a matrix, and transpose.
    return hcat([parse.(Int, collect(line)) for line in lines]...)'
end

"""
    expand_grid(initial_grid::Matrix{Int}, factor::Int=5) -> Matrix{Int}

Expands the grid by the given factor, increasing risk levels for each tile.
"""
function expand_grid(initial_grid::Matrix{Int}, factor::Int = 5)
    rows, cols = size(initial_grid)
    new_rows, new_cols = rows * factor, cols * factor
    expanded = Matrix{Int}(undef, new_rows, new_cols)

    for tile_r in 0:factor-1, tile_c in 0:factor-1
        # The risk increase for this tile
        risk_increase = tile_r + tile_c

        # Calculate the destination range for this tile
        row_range = (1:rows) .+ tile_r * rows
        col_range = (1:cols) .+ tile_c * cols

        # Calculate new values, wrapping around 9.
        # The formula (value + increase - 1) % 9 + 1 handles wrapping 9 -> 1 correctly.
        expanded[row_range, col_range] = ((initial_grid .- 1) .+ risk_increase) .% 9 .+ 1
    end
    return expanded
end

"""
    find_lowest_risk_path(risk_grid::Matrix{Int}) -> Int

Finds the lowest total risk from the top-left to the bottom-right of the grid
using Dijkstra's algorithm with a Priority Queue.
"""
function find_lowest_risk_path(risk_grid::Matrix{Int})
    rows, cols = size(risk_grid)
    start_node = CartesianIndex(1, 1)
    end_node = CartesianIndex(rows, cols)

    # A priority queue stores nodes to visit, ordered by their distance.
    # We store CartesianIndex for the node and its distance as the priority.
    pq = PriorityQueue{CartesianIndex{2},Int}()
    enqueue!(pq, start_node, 0)

    # A dictionary stores the minimum distance found so far to each node.
    distances = Dict{CartesianIndex{2},Int}(start_node => 0)

    while !isempty(pq)
        current_node = dequeue!(pq)

        # Optimization: if we dequeue the end node, we've found the shortest path.
        if current_node == end_node
            return distances[end_node]
        end

        current_dist = distances[current_node]

        # Check neighbors (up, down, left, right)
        for offset in [CartesianIndex(-1, 0), CartesianIndex(1, 0), CartesianIndex(0, -1), CartesianIndex(0, 1)]
            neighbor = current_node + offset

            # Check if the neighbor is within the grid bounds
            if checkbounds(Bool, risk_grid, neighbor)
                new_dist = current_dist + risk_grid[neighbor]

                # If we found a shorter path to the neighbor, update its distance and add to queue.
                if new_dist < get(distances, neighbor, typemax(Int))
                    distances[neighbor] = new_dist
                    enqueue!(pq, neighbor, new_dist)
                end
            end
        end
    end

    return -1 # Should not be reached if a path exists
end

function main()
    # Part 1
    grid_part1 = Matrix(parse_grid("p15.txt"))
    risk_part1 = find_lowest_risk_path(grid_part1)
    println("Part 1: Lowest total risk is $risk_part1")

    # Part 2
    grid_part2 = expand_grid(grid_part1)
    risk_part2 = find_lowest_risk_path(grid_part2)
    println("Part 2: Lowest total risk is $risk_part2")
end



grid_part1 = parse_grid("G:\\Advent\\2021\\15.txt")
risk_part1 = find_lowest_risk_path(grid_part1)
println("Part 1: Lowest total risk is $risk_part1")