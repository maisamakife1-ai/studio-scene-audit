-- Run in the Studio Command Bar in Edit mode. No instance writes.
local root = workspace
local limit = 12
local function scan(container)
    local rows = {}
    for _, branch in ipairs(container:GetChildren()) do
        local row = {name = branch:GetFullName(), parts = 0, unanchored = 0,
            meshes = 0, lights = 0, shadows = 0, rate = 0}
        local function count(item)
            if item:IsA("BasePart") then
                row.parts = row.parts + 1
                if not item.Anchored then row.unanchored = row.unanchored + 1 end
                if item:IsA("MeshPart") then row.meshes = row.meshes + 1 end
            elseif item:IsA("Light") and item.Enabled then
                row.lights = row.lights + 1
                if item.Shadows then row.shadows = row.shadows + 1 end
            elseif item:IsA("ParticleEmitter") and item.Enabled then
                row.rate = row.rate + item.Rate
            end
        end
        count(branch)
        for _, item in ipairs(branch:GetDescendants()) do count(item) end
        if row.parts + row.lights + row.rate > 0 then
            table.insert(rows, row)
        end
    end
    return rows
end

local rows = scan(root)
for _, metric in ipairs({"parts", "unanchored", "meshes", "lights", "shadows", "rate"}) do
    table.sort(rows, function(a, b)
        if a[metric] == b[metric] then return a.name < b.name end
        return a[metric] > b[metric]
    end)
    local total = 0
    for _, row in ipairs(rows) do total = total + row[metric] end
    print(string.format("[%s] total %g", metric, total))
    for i = 1, math.min(limit, #rows) do
        local row = rows[i]
        if row[metric] == 0 then break end
        print(string.format("  %g  %s", row[metric], row.name))
    end
end
