
local function all_factors(n)
    local factors = {}

    for i = 2, math.floor(math.sqrt(n)) do   -- START FROM 2
        if n % i == 0 then
            table.insert(factors, i)
            local other = n // i
            if other ~= i then
                table.insert(factors, other)
            end
        end
    end

    if n ~= 1 then table.insert(factors, n) end  -- include n

    table.sort(factors)
    return factors
end

local function all_nines(s)
    return s:match("^9+$") ~= nil
end

local function next_invalid(id)
    -- easy to handle the transition by catching "all-nine" numbers
    if all_nines(tostring(id)) then id=id+1 end
    if id<10 then id=10 end
    local n -- length of id
    if id==0 then n =1 else n = #tostring(id) end
    -- Get factors of length
    local nfactors = all_factors(n)
    -- Proceed to compute next invalid id of all types
    local next_invalids = {}
    local fhs
    local candidate
    for _, factor in ipairs(nfactors) do
        fhs = string.sub(tostring(id),1,n//factor)
        candidate = string.rep(fhs,factor)
        if tonumber(candidate) > tonumber(id) then
            table.insert(next_invalids, tonumber(candidate)) else
            table.insert(next_invalids,tonumber(string.rep(tostring(tonumber(fhs)+1),factor)))
        end
    end
    -- Pick Minimum
    table.sort(next_invalids)
    return next_invalids[1]
end

local function return_ids(range)
   local lower, upper = (range):match("([^%-]+)%-(.+)")
   local invalid_ids = {}
   local id = lower - 1
   upper = tonumber(upper)
   repeat
      id = next_invalid(id)
      table.insert(invalid_ids, id)
   until tonumber(id) > tonumber(upper)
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
