local ModelSanitizer = {}

local VISUAL_CLASSES = {
    ParticleEmitter = true,
    PointLight = true,
    SpotLight = true,
    Sound = true,
    Beam = true,
    Trail = true,
}

function ModelSanitizer.Sanitize(root, options)
    assert(typeof(root) == "Instance" and not root:IsA("LuaSourceContainer"), "Expected a non-script Instance.")
    options = type(options) == "table" and options or {}

    local report = {
        RemovedScripts = {},
        VisualObjects = {},
    }

    for _, descendant in ipairs(root:GetDescendants()) do
        if descendant.Parent and descendant:IsA("LuaSourceContainer") then
            table.insert(report.RemovedScripts, {
                ClassName = descendant.ClassName,
                Path = descendant:GetFullName(),
            })
            descendant:Destroy()
        elseif descendant.Parent and VISUAL_CLASSES[descendant.ClassName] then
            table.insert(report.VisualObjects, {
                ClassName = descendant.ClassName,
                Path = descendant:GetFullName(),
            })
        end
    end

    if options.LogVisuals == true and type(options.Logger) == "function" then
        for _, item in ipairs(report.VisualObjects) do
            options.Logger(("Visual object retained | Class=%s | Path=%s"):format(item.ClassName, item.Path))
        end
    end

    return report
end

return ModelSanitizer
