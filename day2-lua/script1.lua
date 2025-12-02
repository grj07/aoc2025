local function pow10(n)
    local r = 1
    for i = 1, n do
        r = r * 10
    end
    return r
end
--

local function next_invalid(id)
    local n -- length of id
    if id==0 then n =1 else n = #tostring(id) end
    if n % 2 ~= 0 then return pow10((n-1)/2)*(pow10((n+1)/2) +1) end
    -- factor is  10^n/2 + 1 so it goes 11, 101, 1001, 
    local factor = pow10(n/2) + 1
    local coefficient = id // factor +1
    -- divide id+1 by this number and add 1 for second factor, check length, should be n/2, if not next id is 10^n/2*(10^(n+1)/2 +1)
    if #tostring(coefficient) == n/2 then return factor*coefficient else return coefficient*(pow10((n/2)+1) +1) end
end

local function return_ids(range)
   local lower, upper = (range):match("([^%-]+)%-(.+)")
   local invalid_ids = {}
   local id = lower - 1
   upper = tonumber(upper)
   repeat
      id = next_invalid(id)
      table.insert(invalid_ids, id)
   until id > tonumber(upper)
   table.remove(invalid_ids)
   return invalid_ids
end

local function sum_list(t)
    local s = 0
    for _, v in ipairs(t) do
        s = s + v
    end
    return s
end

local function main()
    local file = io.open("input.txt", "r")
    local id_total = 0
    local invalid_ids
    local line = file:read("*l")
    for range in line:gmatch("([^,]+)") do
        invalid_ids = return_ids(range)
        if #invalid_ids ~= 0 then
            print(string.format("For %s found %s.", range, table.concat(invalid_ids, ",")))
            id_total = id_total + sum_list(invalid_ids)
        end
    end
    file:close()
    print(string.format("all other ranges have no invalid ids, the total is %s", id_total))
end

main()
