"""
Quaternion Multiplication Program
Prompts for two quaternions (a, b, c, d) where q = a + bi + cj + dk
Multiplies them and displays the result.
Type 'E' at any prompt to exit.
"""

function multiply_quaternions(q1, q2)
    a1, b1, c1, d1 = q1
    a2, b2, c2, d2 = q2
    
    a = a1*a2 - b1*b2 - c1*c2 - d1*d2
    b = a1*b2 + b1*a2 + c1*d2 - d1*c2
    c = a1*c2 - b1*d2 + c1*a2 + d1*b2
    d = a1*d2 + b1*c2 - c1*b2 + d1*a2
    
    return (a, b, c, d)
end

function parse_quaternion(input_str)
    # Remove brackets or spaces and split by commas or spaces
    clean_str = replace(input_str, r"[\[\]\(\)]" => "")
    parts = split(clean_str, r"[\s,]+")
    filter!(p -> !isempty(p), parts)
    
    if length(parts) != 4
        return nothing
    end
    
    try
        return ntuple(i -> parse(Float64, parts[i]), 4)
    catch
        return nothing
    end
end

function main()
    println("--- Quaternion Multiplication ---")
    println("Enter quaternions as 4 numbers: a b c d (where q = a + bi + cj + dk)")
    println("Type 'E' to exit at any time.\n")

    while true
        print("Enter first quaternion (q1): ")
        input1 = readline()
        if uppercase(strip(input1)) == "E" break end
        
        q1 = parse_quaternion(input1)
        if isnothing(q1)
            println("Invalid input. Please enter 4 numbers separated by spaces or commas.")
            continue
        end

        print("Enter second quaternion (q2): ")
        input2 = readline()
        if uppercase(strip(input2)) == "E" break end
        
        q2 = parse_quaternion(input2)
        if isnothing(q2)
            println("Invalid input. Please enter 4 numbers separated by spaces or commas.")
            continue
        end

        result = multiply_quaternions(q1, q2)
        println("\nResult (q1 * q2):")
        println("$(result[1]) + $(result[2])i + $(result[3])j + $(result[4])k")
        println("-"^30, "\n")
    end
    
    println("Exiting. Goodbye!")
end

if abspath(PROGRAM_FILE) == @__FILE__
    main()
end
