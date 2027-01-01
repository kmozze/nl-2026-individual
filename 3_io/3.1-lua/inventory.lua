local function report(path, date)
    local loans = {}
    for line in io.lines(path) do
        local fields = {}
        for word in line:gmatch("%S+") do
            table.insert(fields, word)
        end
        local action, day, item, name, due = table.unpack(fields)
        if day <= date then
            if action == "issue" then
                table.insert(loans, {item = item, name = name, due = due})
            elseif action == "return" then
                for i, loan in ipairs(loans) do
                    if loan.item == item and loan.name == name then
                        table.remove(loans, i)
                        break
                    end
                end
            end
        end
    end

    local rows = {}
    for _, loan in ipairs(loans) do
        if loan.due < date then
            local row = loan.item .. "\t" .. loan.name .. "\t" .. loan.due
            table.insert(rows, row)
        end
    end
    if #rows == 0 then
        return "Просрочек нет."
    end
    return table.concat(rows, "\n")
end

local path, command, date = arg[1], arg[2], arg[3]
if command == "issue" or command == "return" then
    local file = io.open(path, "a")
    file:write(table.concat(arg, " ", 2), "\n")
    file:close()
elseif command == "overdue" then
    local result = report(path, date)
    print(result)
    local file = io.open("overdue.txt", "w")
    file:write(result, "\n")
    file:close()
end
