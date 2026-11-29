-- LinkedStorageCompanion: the Linked Storage companion (UE4SS Lua, client only, optional).
-- Craft from nearby storage in the vanilla bench window (F at a bench) and the Tab crafting menu.
-- One file for UE4SS 3.0.1 and 4.0.x (design decision D16). Blueprint post-hooks only: no native hook, no array write,
-- no array or struct passed from Lua, no file write, no process, no network. Every server action belongs to the pak
-- (BP_LS_PlayerLink_A1); this file asks the pak's client functions, changes what the vanilla windows show, and sends
-- one pull request just before the vanilla Craft click (D1, D2). Between callbacks it keeps only numbers, strings,
-- booleans, the two hooked class objects and the link class of the current controller (D19). On UE4SS 3.x the first
-- error it catches stops it until the next start (3.x cannot recover from one safely). On other UE4SS versions it
-- writes one line and idles. Section numbers in comments: the design spec and notes; "release rule" 1-3: release plan.

-- 1. Constants (7.2) --------------------------------------------------------------------------------------------------
local TAG = "[LinkedStorage] "
local COMPANION_VERSION = "1.0"             -- equals the Linked Storage version; every Linked Storage update sets it
local NEEDS_API = 1                         -- link API this companion speaks (6.2); the T5 variant says 2
local VERBOSE = false                       -- diagnosis only: 'spike:' and 'session: world changed' lines
-- Feature switches, one each: Q1 and Q4 are the owner's answers to the 11.3 questions, H3 a decision listed there.
local POCKETS_FIRST = false                 -- Q1 (owner: boxes first). Fallback only: the pak's CompPocketsFirst decides
local ENABLE_MAX = true                     -- Q4: Max counts storage (H6, H9)
local ENABLE_TOOLTIP = true                 -- H3: tile tooltips count storage
-- Budget and timing (3.3, 3.5); test P1 tunes the first three.
local H1_BUDGET = 48                        -- pak calls per tile pass
local PENDING_POLL = 0.25                   -- s between extra refreshes while tiles have no value yet
local STALE_POLL = 0.5                      -- s between extra refreshes while tiles are stale
local POLL = 1.0                            -- s between storage-version polls of an open window
local RESULT_TIMEOUT = 5.0                  -- s until a pull without an answer is logged
local HOOK_ERROR_LIMIT = 20                 -- 4.x: errors per hook key before it switches itself off (3.x: the first stops all)
local CENTER_TTL, ROW_TTL = 1.0, 1.0        -- LS_PrepareTarget memo per center; box count per (center, item)
local PASS_GAP = 0.02                       -- a tile pass ends after 20 ms without an H1 call
local FORCED_WINDOW, RELEASE_WINDOW = 2.0, 0.5    -- H5/H8 diagnostics
local NOLINK_RECHECK, WIN_TTL, PERF_EVERY = 5.0, 60.0, 10.0
local REOPEN_STALE = 10.0                   -- a center shown again after 10 s or more: every tile value is asked again once
local CLASS_RETRY_MIN, CLASS_RETRY_MAX = 5.0, 60.0   -- link-class lookups while it is not loaded (a miss walks every object)
local FAST_MS, SLOW_MS, FAST_POLLS, MAX_POLLS = 1000, 5000, 120, 2400    -- start-up polls (M2 pattern, 7.5)
local HS_RETRY_MS, HS_RETRIES = 30000, 20   -- handshake retries while the link class or its CDO is missing or loading (7.2 item 5)
local now = os.clock                        -- 3.1 rule 7: MSVC clock(), wall time since the process started, 1 ms steps
local IS_V4 = EGameThreadMethod ~= nil      -- a 4.x-only global (7.3); the error rule of section 2 needs it

-- The link class name carries the API version (D20); a later API lives in BP_LS_PlayerLink_A2 and on.
local LS_DIR = "/Game/BP/Mods/AgentKush/LinkedStorage/"
local LINK_CLASS = "/Game/BP/Mods/AgentKush/LinkedStorage/BP_LS_PlayerLink_A1.BP_LS_PlayerLink_A1_C"
local LINK_CDO = "/Game/BP/Mods/AgentKush/LinkedStorage/BP_LS_PlayerLink_A1.Default__BP_LS_PlayerLink_A1_C"
local OLD_LINK_CLASS = "/Game/BP/Mods/AgentKush/LinkedStorage/BP_LS_PlayerLink.BP_LS_PlayerLink_C"   -- M1/M3 builds
local P_PROCESSOR = "/Game/BP/Objects/World/Items/Deployables/UMG_Processor.UMG_Processor_C"
local P_CRAFTING = "/Game/UI/Windows/UMG_Crafting.UMG_Crafting_C"
local P_LIST = "/Game/UI/Components/UMG_RecipeList.UMG_RecipeList_C"
local P_INPUT = "/Game/UI/Components/UMG_RecipeInputItem.UMG_RecipeInputItem_C"
local P_TOOLTIP = "/Game/UI/Components/UMG_RecipeToolTipElementItem.UMG_RecipeToolTipElementItem_C"
local P_BUTTON = "/Game/UI/Components/UMG_ButtonBase.UMG_ButtonBase_C"
local P_ELEMENT = "/Game/UI/Components/UMG_RecipeElementBase.UMG_RecipeElementBase_C"
local WAIT_LIST = { P_PROCESSOR, P_CRAFTING, P_LIST, P_INPUT, P_TOOLTIP, P_BUTTON }   -- 3.1 rule 1
local T_OBJ, T_NAME, T_INT = "ObjectProperty", "NameProperty", "IntProperty"
local API = {   -- link API v1 (6.2): inputs in order; each function also has one IntProperty ReturnValue
    { "LS_PrepareTarget", { { "Target", T_OBJ } } },
    { "LS_CountInStorage", { { "Target", T_OBJ }, { "ItemRow", T_NAME } } },
    { "LS_CanQueueFromStorage", { { "Target", T_OBJ }, { "Recipe", T_NAME }, { "Count", T_INT } } },
    { "LS_CanQueueWithoutStorage", { { "Target", T_OBJ }, { "Recipe", T_NAME }, { "Count", T_INT } } },
    { "LS_MaxFromStorage", { { "Target", T_OBJ }, { "Recipe", T_NAME } } },
    { "LS_StorageVersion", { { "Target", T_OBJ } } },
    { "LS_IsServer", {} },
    { "LS_RequestPull", { { "Target", T_OBJ }, { "Recipe", T_NAME }, { "Count", T_INT } } },
    { "LS_GetRequestResult", { { "RequestId", T_INT } } },
}
local CALLS = {   -- vanilla Blueprint functions the hooks call; checked like the API before their hooks register
    SetCurrentAmount = { P_ELEMENT, "SetCurrentAmount", { { "CurrentAmount", T_INT } } },
    UpdateCountP = { P_PROCESSOR, "UpdateCount", { { "Count", T_INT } } },
    UpdateCountC = { P_CRAFTING, "UpdateCount", { { "Count", T_INT } } },
    InputInventoryUpdated = { P_PROCESSOR, "InputInventoryUpdated", {} },
    UpdateRecipes = { P_CRAFTING, "UpdateRecipes", {} },
}
local HOOKS = {   -- section 3.2; 'on' false = switched off; 'needs' = the CALLS entry the callback uses
    { key = "H1", class = P_LIST, fn = "CanCraftItem" },
    { key = "H2", class = P_INPUT, fn = "CheckElement", needs = "SetCurrentAmount" },
    { key = "H3", class = P_TOOLTIP, fn = "CheckElement", on = ENABLE_TOOLTIP, needs = "SetCurrentAmount" },
    { key = "H4", class = P_PROCESSOR, fn = "CanQueueItem" },
    { key = "H5", class = P_PROCESSOR, fn = "BndEvt__CraftButton2_K2Node_ComponentBoundEvent_6_Clicked__DelegateSignature" },
    { key = "H6", class = P_PROCESSOR, fn = "BndEvt__UMG_BasicButton_1_K2Node_ComponentBoundEvent_2_Clicked__DelegateSignature",
      on = ENABLE_MAX, needs = "UpdateCountP" },
    { key = "H7", class = P_CRAFTING, fn = "CanQueueItem" },
    { key = "H8", class = P_CRAFTING, fn = "BndEvt__UMG_BasicButton_K2Node_ComponentBoundEvent_0_Clicked__DelegateSignature" },
    { key = "H9", class = P_CRAFTING, fn = "BndEvt__UMG_BasicButton_3_K2Node_ComponentBoundEvent_4_Clicked__DelegateSignature",
      on = ENABLE_MAX, needs = "UpdateCountC" },
    { key = "HR", class = P_BUTTON, fn = "OnReleased" },
    { key = "HT1", class = P_PROCESSOR, fn = "Tick", needs = "InputInventoryUpdated" },
    { key = "HT2", class = P_CRAFTING, fn = "Tick", needs = "UpdateRecipes" },
}
local CONFLICTS = { "NearbyCrafting", "IcarusNearbyCrafting", "IcarusCraftNet", "NearbyStorageCrafting", "CraftFromChests",
    "Craft From Chests", "Craft_From_Chests", "StorageLink", "StorageLinkAndAutoCraft", "AutoCraft", "ThermalInnovation",
    "Thermal Innovation", "LS_Spike", "LS_Spike2" }                    -- 8.1 folder names
local LOCAL_PREFIXES = { "CallFunc_", "K2Node_", "Temp_" }          -- Kismet compiler locals follow a function's parameters
local FUNC_NATIVE = 0x400
local LOADING = EObjectFlags.RF_NeedLoad | EObjectFlags.RF_NeedPostLoad
local HOOK_FN = {}                                                   -- callbacks by hook key (sections 9 and 10)
local reset_world                                                    -- section 8

-- 2. Logging (7.6) and errors (3.1 rule 6) ----------------------------------------------------------------------------
local function ascii(s) return (string.gsub(tostring(s), "[^\32-\126]", "?")) end
local function log(msg) print(TAG .. ascii(msg):sub(1, 600) .. "\n") end   -- 3.0.1 print: one string, no newline added
local function vlog(msg) if VERBOSE then log(msg) end end
local function join(list) local s = "" for i, v in ipairs(list) do s = s .. (i > 1 and ", " or "") .. v end return s end
local ERRS, OFF, ONCE = {}, {}, {}
local STOPPED = false                                                -- 3.x: set by the first caught error; every callback stops
local function err(key, e)                                           -- 'ERROR <key>: <message>', at most 3 per key
    local n = (ERRS[key] or 0) + 1
    ERRS[key] = n
    if n <= 3 then log("ERROR " .. key .. ": " .. ascii(e)) end
    if n == HOOK_ERROR_LIMIT then OFF[key] = true; log("hook " .. key .. " disabled after " .. HOOK_ERROR_LIMIT .. " errors") end
end
local function caught(key, e)                                        -- an error that a pcall caught
    err(key, e)
    if IS_V4 or STOPPED then return end                              -- 4.x raises catchable Lua errors (#833): counted per key
    STOPPED = true                                                   -- 3.x throws a C++ exception through the Lua frames, which
    log("companion stopped after an error (UE4SS 3.x cannot recover from it safely). " ..   -- leaves UE4SS's shared Lua
        "Windows stay vanilla until the next start.")                -- lock unbalanced: fail closed (notes 6.9)
end
local function guard(key, fn)                                        -- 3.1 rule 6: every callback body runs inside pcall
    return function(...)
        if STOPPED or OFF[key] then return end
        local ok, e = pcall(fn, ...)
        if not ok then caught(key, e) end
    end
end
local function spike(key, text_fn)                                   -- VERBOSE: one 'spike:' line per check point
    if not VERBOSE or ONCE[key] then return end
    ONCE[key] = true
    if not IS_V4 then log("spike: " .. key .. " " .. tostring(text_fn())); return end   -- 3.x: no inner pcall (see caught)
    local ok, m = pcall(text_fn)
    log("spike: " .. key .. " " .. (ok and tostring(m) or ("read failed: " .. ascii(m))))
end

-- 3. Environment (7.3) ------------------------------------------------------------------------------------------------
local V_MAJ, V_MIN, V_HOT = 0, 0, 0
do
    local ok, a, b, c = pcall(function() return UE4SS.GetVersion() end)
    if ok then V_MAJ, V_MIN, V_HOT = a or 0, b or 0, c or 0 end
end
local function version_line()                                        -- release rule 1: nil on 3.0.1 or 4.0.x when the version
    if IS_V4 and V_MAJ == 4 and V_MIN == 0 then return nil end       -- read and the 4.x global agree (4.0.x patches: untested)
    if not IS_V4 and V_MAJ == 3 and V_MIN == 0 and V_HOT == 1 then return nil end
    return "UE4SS " .. tostring(V_MAJ) .. "." .. tostring(V_MIN) .. "." .. tostring(V_HOT) .. " (" .. (IS_V4 and "4.x" or "3.x") ..
        " Lua API) is not supported: this companion runs on UE4SS 3.0.1 or 4.0.x only. Idle."
end
local function to_game_thread(fn)                                    -- M2 main.lua L105-110: prefer EngineTick on 4.x
    if not IS_V4 then ExecuteInGameThread(fn)
    elseif EngineTickAvailable then ExecuteInGameThread(fn, EGameThreadMethod.EngineTick)
    elseif ProcessEventAvailable then ExecuteInGameThread(fn, EGameThreadMethod.ProcessEvent)
    else return false end
    return true
end
local function parent(p) return p and p:match("^(.+)[\\/][^\\/]+[\\/]*$") end
local MY_SCRIPT                                                      -- <Mods>\<folder>\Scripts\main.lua, from the chunk name
do                                                                   -- called directly: through pcall, level 1 is pcall's own C
    local info = debug.getinfo(1, "S")                               -- frame ("=[C]") and the folder is never found (SPEC 14.1 A2)
    local src = type(info) == "table" and info.source or nil
    if type(src) == "string" and src:sub(1, 1) == "@" then MY_SCRIPT = src:sub(2) end
end
local MY_FOLDER = parent(parent(MY_SCRIPT))
local MODS_DIR = parent(MY_FOLDER)

-- 4. Start-up guards (OPS 2.1, 8.1); io.open probes only --------------------------------------------------------------
local function probe(path)                                           -- true: a file opened; "dir": exists, cannot open
    if not path then return false end
    local f, _, code = io.open(path, "rb")
    if f then f:close(); return true end
    if code == 13 then return "dir" end                              -- EACCES: CreateFile refuses a folder
    return false
end
local function read_all(path)
    local f = path and io.open(path, "rb")
    if not f then return nil end
    local s = f:read("a")
    f:close()
    return s
end
local function norm(s) return (s:lower():gsub("[^%w]", "")) end
local function server_install()                                      -- the exe folder is Mods' parent (3.x) or grandparent (4.x)
    local w1 = parent(MODS_DIR)
    for _, d in ipairs({ w1 or false, parent(w1) or false }) do
        if d and probe(d .. "\\IcarusServer-Win64-Shipping.exe") == true then return true end
    end
    return false
end
local function single_copy()
    local key, me = "LinkedStorageCompanion.Owner", MY_FOLDER or "unknown folder"
    local ok, other = pcall(function() return ModRef:GetSharedVariable(key) end)
    if ok and type(other) == "string" and other ~= "" and other:lower() ~= me:lower() then
        log("another copy is running from " .. other .. ". This copy is idle.")
        return false
    end
    pcall(function() ModRef:SetSharedVariable(key, me) end)
    return true
end
local CONTROLLING_TXT = nil                                          -- 4.x ControllingModsTxt
local function mods_folders()                                        -- ours; on 4.x also the settings overrides and env
    local list, seen, removed = {}, {}, {}
    local function key(p) return (p:lower():gsub("/", "\\"):gsub("\\+$", "")) end
    local function add(p) if p and p ~= "" and not seen[key(p)] then seen[key(p)] = true; list[#list + 1] = p end end
    add(MODS_DIR)
    if IS_V4 then
        local work = parent(MODS_DIR) or ""
        local function abs(p) if p:match("^%a:[\\/]") or p:match("^[\\/]") then return p end return work .. "\\" .. p end
        local s, section = read_all(work .. "\\UE4SS-settings.ini") or "", ""
        for line in s:gmatch("[^\r\n]+") do
            local sec = line:match("^%s*%[([^%]]+)%]")
            if sec then section = sec:lower()
            elseif section == "overrides" and not line:match("^%s*;") then
                local k, v = line:match("^%s*([%+%-]?[%w_]+)%s*=%s*(.-)%s*$")
                k = k and k:lower()
                if v and v ~= "" then
                    if k == "modsfolderpath" or k == "+modsfolderpaths" then add(abs(v))
                    elseif k == "-modsfolderpaths" then removed[key(abs(v))] = true
                    elseif k == "controllingmodstxt" then CONTROLLING_TXT = abs(v) end
                end
            end
        end
        for p in (os.getenv("UE4SS_MODS_PATHS") or ""):gmatch("[^;]+") do add(p) end
    end
    local out = {}
    for i, p in ipairs(list) do if i == 1 or not removed[key(p)] then out[#out + 1] = p end end
    return out
end
local function mods_txt_on(path)                                     -- UE4SS's parse (OPS 1.3): { [normalised name] = true }
    local s, on = read_all(path), {}
    if not s then return on end
    local bom = s:sub(1, 3) == "\239\187\191"
    if bom and IS_V4 then s = s:sub(4) end                           -- 4.x skips a BOM; 3.0.1 loses that first line
    local first = true
    for line in (s .. "\n"):gmatch("([^\n]*)\n") do
        line = line:gsub("\r", "")
        if not (first and bom and not IS_V4) and not line:find(";", 1, true) and #line > 4 then
            line = line:gsub(" ", "")
            local name, last = line:match("^([^:]*)"), line:match(":([^:]*)$")
            if name and last and last:sub(1, 1) == "1" then on[norm(name)] = true end
        end
        first = false
    end
    return on
end
local function conflict_check()                                      -- true: a craft-from-storage mod is enabled (D11)
    if not MODS_DIR or probe(MY_SCRIPT) ~= true then
        log("conflict check unavailable (" .. (MY_SCRIPT and ("cannot open " .. MY_SCRIPT) or "no script path") ..
            "). Craft hooks stay on.")
        return false
    end
    local dirs, found, told = mods_folders(), false, {}
    for _, dir in ipairs(dirs) do
        local on = mods_txt_on(CONTROLLING_TXT or (dir .. "\\mods.txt"))
        for _, name in ipairs(CONFLICTS) do
            local base = dir .. "\\" .. name
            local state = (probe(base .. "\\enabled.txt") == true and "enabled") or
                ((probe(base .. "\\Scripts\\main.lua") == true or probe(base .. "\\dlls\\main.dll") == true or
                  probe(base) == "dir") and "present") or nil
            local why = (state == "enabled" and "enabled.txt") or (on[norm(name)] and "mods.txt") or nil
            if why and not told[norm(name)] then
                told[norm(name)], found = true, true
                log("conflict: " .. name .. " is enabled in " .. dir .. " (" .. why .. "). Craft hooks OFF. " ..
                    "The X wheel at benches still works.")
            elseif state == "present" and not why then
                log("note: " .. name .. " found in " .. dir .. " but not enabled. Craft hooks stay on.")
            end
        end
    end
    if not found then log("conflict check: none (" .. #dirs .. " Mods folders)") end
    return found
end
local function hook_settings_line()                                  -- release rule 2: nil, or one WARN line. On UE 4.22+ Lua
    local work = parent(MODS_DIR)                                    -- Blueprint hooks run only from the ProcessLocalScriptFunction
    local path = work and (work .. "\\UE4SS-settings.ini")           -- detour (LuaMod.cpp v3.0.1 L4324, v4.0.0 L7262): at 0 they
    local s = read_all(path)                                         -- register and never run; both at 0 make RegisterHook raise.
    if not s then return nil end                                     -- The file sits next to UE4SS.dll, the Mods folder's parent
    if s:sub(1, 3) == "\239\187\191" then s = s:sub(4) end           -- (3.x Win64, 4.x Win64\ue4ss). No file: defaults (both on)
    local section, val, off = "", {}, {}
    for line in s:gmatch("[^\r\n]+") do
        local sec = line:match("^%s*%[([^%]]+)%]")
        if sec then section = sec:lower()
        elseif section == "hooks" and not line:match("^%s*;") then
            local k, v = line:match("^%s*([%w_]+)%s*=%s*([^%s;]*)")
            if k then val[k:lower()] = v end                         -- the last line of a key wins
        end
    end
    for _, k in ipairs({ "HookProcessInternal", "HookProcessLocalScriptFunction" }) do
        local v = val[k:lower()]
        if v == "0" or (v and v:lower() == "false") then off[#off + 1] = k .. " = " .. v end
    end
    if #off == 0 then return nil end
    return "WARN hooks off in " .. path .. ": " .. join(off) .. ". The companion needs HookProcessInternal = 1 and " ..
        "HookProcessLocalScriptFunction = 1; set them and restart the game."
end

-- 5. Pak handshake (8.2) ----------------------------------------------------------------------------------------------
local CLASS_LINK, CLASS_PROCESSOR, CLASS_CRAFTING = nil, nil, nil   -- the only wrappers kept (3.1 rule 4b; notes 5.3)
local function is_local(n)                                           -- FNames ignore case; ToString shows the game's first spelling
    local l = n:lower()
    for _, pre in ipairs(LOCAL_PREFIXES) do if l:sub(1, #pre) == pre:lower() then return true end end
    return false
end
local function prop_type(p) return p:GetClass():GetFName():ToString() end   -- an FFieldClass name such as "IntProperty"
local function params_of(fn)                                         -- 4.x: { {name, type}, ... } before the first compiler local
    local list = {}
    fn:ForEachProperty(function(p)
        local n = p:GetFName():ToString()
        if is_local(n) then return true end
        local ok, t = pcall(prop_type, p)
        list[#list + 1] = { n, ok and t or "?" }
    end)
    return list
end
local function param_line(label, i, got, w_name, w_type)
    return "pak: " .. label .. " parameter " .. i .. " is " .. got .. ", expected " .. w_name .. " (" .. w_type .. "). Idle."
end
local function signature_by_name(fn, label, inputs, with_return)    -- 3.x: a UFunction there is a plain UObject (no UStruct
    local refl, want = fn:Reflection(), {}                           -- methods, v3.0.1 LuaUFunction.cpp L45), so each parameter
    for i, w in ipairs(inputs) do want[i] = w end                    -- is looked up by name; an extra one cannot be seen there
    if with_return then want[#want + 1] = { "ReturnValue", T_INT } end
    for i, w in ipairs(want) do
        local p = refl:GetProperty(w[1])
        local t = p:IsValid() and prop_type(p) or nil
        if t ~= w[2] then return param_line(label, i, t and (w[1] .. " (" .. t .. ")") or "missing", w[1], w[2]) end
    end
    return nil
end
local function signature_error(fn, label, inputs, with_return)      -- nil when the signature matches
    if not fn:IsValid() or (fn:GetFunctionFlags() & FUNC_NATIVE) ~= 0 then
        return "pak: " .. label .. " not found (or native). Idle."
    end
    if type(fn.ForEachProperty) ~= "function" then return signature_by_name(fn, label, inputs, with_return) end   -- never call it
    local got, ins, ret = params_of(fn), {}, nil
    for _, p in ipairs(got) do if with_return and p[1]:lower() == "returnvalue" then ret = p else ins[#ins + 1] = p end end
    local want = #inputs + (with_return and 1 or 0)
    if #got ~= want then return "pak: " .. label .. " has " .. #got .. " parameters, expected " .. want .. ". Idle." end
    for i, w in ipairs(inputs) do
        local p = ins[i]
        if not p or p[1]:lower() ~= w[1]:lower() or (p[2] ~= w[2] and p[2] ~= "?") then   -- names ignore case (FName)
            return param_line(label, i, p and (p[1] .. " (" .. p[2] .. ")") or "missing", w[1], w[2])
        end
    end
    if with_return and (not ret or (ret[2] ~= T_INT and ret[2] ~= "?")) then
        return param_line(label, want, ret and ("ReturnValue (" .. ret[2] .. ")") or "missing", "ReturnValue", T_INT)
    end
    return nil
end
local function api_line(v)
    return "pak: API " .. v .. " on this PC, this companion needs " .. NEEDS_API ..
        ". Update both from the same Linked Storage release. Idle."
end
local function handshake(first)                                      -- state, log line, retry later?
    local d = { a1 = "missing", old = "-", other = "-", cdo = "-", meta = "-", prop = "-", v = "-" }   -- the VERBOSE line
    local function decide(state, line, retry)                        -- VERBOSE: one 'spike: hs' line per decision (8.2)
        if VERBOSE then
            vlog("spike: hs " .. (first and "first" or "again") .. ": a1=" .. d.a1 .. " old=" .. d.old .. " other=" .. d.other ..
                " cdo=" .. d.cdo .. " meta=" .. d.meta .. " prop=" .. d.prop .. " v=" .. d.v .. " -> " .. (state or "keep") ..
                (retry and " (look again)" or " (final)"))
        end
        return state, line, retry
    end
    local cls = StaticFindObject(LINK_CLASS)
    if cls:IsValid() then d.a1 = cls:HasAnyFlags(LOADING) and "loading" or "loaded" end
    if d.a1 ~= "loaded" then
        if not first or d.a1 == "loading" then return decide(nil, nil, true) end   -- keep the last state; look again later
        d.old = StaticFindObject(OLD_LINK_CLASS):IsValid() and "found" or "absent"
        if d.old == "found" then return decide("NO_API", "pak: no API number (old test build). Idle.", true) end
        d.other = "none"
        for a = 2, 4 do                                              -- another API lives in its own class (D20)
            local n = "BP_LS_PlayerLink_A" .. a
            local other = StaticFindObject(LS_DIR .. n .. "." .. n .. "_C")
            if other:IsValid() then
                local cdo = other:GetCDO()
                local v = cdo:IsValid() and cdo.LS_ApiVersion or a
                d.other = "A" .. a
                return decide("API_MISMATCH", api_line(type(v) == "number" and v or a), true)
            end
        end
        return decide("NO_PAK", "pak: not loaded yet, looking again every " .. string.format("%g", HS_RETRY_MS / 1000) .. " s",
            true)                                                    -- release rule 3 (M7's 3.0.1 run: found at the next try)
    end
    -- GetCDO before Reflection, on both versions. The first wrapper made under a type name fixes that name's metatable for the
    -- whole Lua state (transfer_stack_object, LuaMadeSimple.hpp v3.0.1 L663-680, v4.0.0 L648-665). Reflection makes its
    -- ReflectedObject with the base constructor (LuaUObject.hpp v3.0.1 L312, L134-153, L453; v4.0.0 L440, L136-155, L586),
    -- which registers "UObject" without UObject's members or __index handler: every later UObject wrapper, this CDO included,
    -- then reads nil (4.x) or itself (3.x) for any member (LuaMadeSimple.cpp v4.0.0 L541-586, v3.0.1 L363-401). GetCDO makes
    -- the full one (UObjectBase::construct, v3.0.1 L330-352, v4.0.0 L458-483).
    local cdo = cls:GetCDO()
    if not cdo:IsValid() then cdo = StaticFindObject(LINK_CDO) end
    if cdo:IsValid() then d.cdo = cdo:HasAnyFlags(LOADING) and "loading" or "found" else d.cdo = "missing" end
    if d.cdo ~= "found" then return decide(nil, nil, true) end      -- the class is loaded, its CDO not yet: look again later
    if VERBOSE then d.meta = type(cdo.GetFullName) end               -- "function": the CDO has the full UObject metatable
    local has, refl = {}, cls:Reflection()                           -- the CDO members this companion reads (6.2), by name,
    for _, n in ipairs({ "LS_ApiVersion", "CompPocketsFirst" }) do   -- on both versions (a 3.0.1 UClass has ForEachProperty too,
        if refl:GetProperty(n):IsValid() then has[n] = true end      -- LuaUClass.cpp v3.0.1 L57); GetProperty searches the class
    end                                                              -- itself (LuaUObject.hpp v3.0.1 L447-487; SPEC 14.1 A4)
    d.prop = has.LS_ApiVersion and "found" or "missing"
    local v = has.LS_ApiVersion and cdo.LS_ApiVersion or nil
    d.v = type(v) .. ((type(v) == "number" or type(v) == "boolean") and (":" .. tostring(v)) or "")
    if type(v) ~= "number" then return decide("NO_API", "pak: no API number (old test build). Idle.", false) end
    if v ~= NEEDS_API then return decide("API_MISMATCH", api_line(v), false) end
    for _, e in ipairs(API) do
        local m = signature_error(StaticFindObject(LINK_CLASS .. ":" .. e[1]), e[1], e[2], true)
        if m then return decide("SIGNATURE_MISMATCH", m, false) end
    end
    local pf = has.CompPocketsFirst and cdo.CompPocketsFirst
    if type(pf) == "boolean" then POCKETS_FIRST = pf end             -- Q1 is one switch: the pak's (both sides follow it)
    spike("Q1", function() return "CompPocketsFirst=" .. tostring(POCKETS_FIRST) .. (type(pf) == "boolean" and " (pak)" or
        " (companion default)") end)
    return decide("PAK_OK", "pak: found, API " .. v .. " (needs " .. NEEDS_API .. ")", false)
end

-- 6. Registration (once, on the game thread, after PAK_OK) ------------------------------------------------------------
local polls = 0
local function short(class_path, fn) return (class_path:match("%.([^%.]+)$") or class_path) .. ":" .. fn end
local function register()                                            -- false: a target is still loading, poll again
    for _, h in ipairs(HOOKS) do
        local f = h.on ~= false and StaticFindObject(h.class .. ":" .. h.fn)
        if f and f:IsValid() and f:HasAnyFlags(LOADING) then return false end
    end
    local c1, c2 = StaticFindObject(P_PROCESSOR), StaticFindObject(P_CRAFTING)   -- HR's IsA tests (3.1 rule 4b)
    CLASS_PROCESSOR, CLASS_CRAFTING = c1:IsValid() and c1 or nil, c2:IsValid() and c2 or nil
    local calls_ok = {}
    for key, c in pairs(CALLS) do
        local m = signature_error(StaticFindObject(c[1] .. ":" .. c[2]), short(c[1], c[2]), c[3], false)
        if m then err("lookup " .. key, (m:gsub("^pak: ", ""):gsub(" Idle%.$", ""))) else calls_ok[key] = true end
    end
    local k, n, by = 0, 0, {}
    for _, h in ipairs(HOOKS) do
        if h.on ~= false then
            n = n + 1
            local name, f = short(h.class, h.fn), StaticFindObject(h.class .. ":" .. h.fn)
            if not f:IsValid() then err("lookup " .. h.key, "no function " .. name)
            elseif (f:GetFunctionFlags() & FUNC_NATIVE) ~= 0 then err("lookup " .. h.key, name .. " is native, not hooked")
            elseif h.needs and not calls_ok[h.needs] then err("lookup " .. h.key, name .. " not hooked: " .. h.needs .. " changed")
            else
                local ok, e = pcall(RegisterHook, h.class .. ":" .. h.fn, guard(h.key, HOOK_FN[h.key]))
                if ok then by[h.key], k = true, k + 1; vlog("spike: hooked " .. name)
                else caught("RegisterHook " .. h.key, e); if STOPPED then return true end end
            end
        end
    end
    local wins = {}
    if by.H1 and by.H2 and by.H4 and by.HR then wins[#wins + 1] = "bench" end
    if by.H1 and by.H2 and by.H7 and by.HR then wins[#wins + 1] = "crafting menu" end
    log("hooks: " .. k .. " of " .. n .. " registered after " .. polls .. " polls (" .. (#wins > 0 and join(wins) or "none") .. ")")
    if IS_V4 then                                                    -- HL; never on 3.x: there the callback keeps the Lua thread
        local hl = guard("HL", function() reset_world("map") end)    -- it was registered from (this poll's, freed right after it)
        local ok, e = pcall(RegisterLoadMapPostHook, hl)             -- and only the first mod's callback runs; fresh_link's
        if not ok then caught("HL", e) end                           -- controller test resets the tables there (notes 5.2)
        ok, e = pcall(RegisterLoadMapPreHook, hl)
        if not ok then caught("HL", e) end
    end
    return true
end

-- 7. Session (3.1 rule 5, 7.2 item 7) ---------------------------------------------------------------------------------
local SESSION = nil                                                  -- the last state logged: "LINKED" or "NO_LINK"
local LINK_ID, PC_ID, IS_SERVER = nil, nil, false                    -- link + controller identity; the controller's; LS_IsServer
local CLASS_WAIT, CLASS_NEXT = 0, 0                                  -- the back-off of link-class lookups that missed
local function session(state)
    if state == SESSION then return end
    SESSION = state
    if state == "LINKED" then log("session: linked")
    else log("session: no player link yet (no Linked Storage box placed, or the server does not run Linked Storage). " ..
        "Windows stay vanilla.") end
end
local function link_class(t)                                         -- the link class; nil while it is not loaded
    if CLASS_LINK then return CLASS_LINK end
    if t < CLASS_NEXT then return nil end                            -- a miss walks every object: 5 s, doubling to 60 s
    local c = StaticFindObject(LINK_CLASS)
    if c:IsValid() then
        if c:HasAnyFlags(LOADING) then return nil end                -- still loading: a cheap hit next time
        CLASS_LINK, CLASS_WAIT, CLASS_NEXT = c, 0, 0
        return c
    end
    CLASS_WAIT = math.min(math.max(CLASS_WAIT * 2, CLASS_RETRY_MIN), CLASS_RETRY_MAX)
    CLASS_NEXT = t + CLASS_WAIT
    spike("class", function() return "link class not loaded; looked up again in " .. CLASS_WAIT .. " s" end)
    return nil
end
local function fresh_link(widget)                                    -- nil = no link; the window stays vanilla
    local pc = widget:GetOwningPlayer()
    if not pc:IsValid() then return nil end
    local pid = pc:GetAddress() .. "|" .. pc:GetFName():ToString()   -- a spawned actor's name number never repeats in a session
    if pid ~= PC_ID then                                             -- another controller: its world's link class may be another
        CLASS_LINK, PC_ID, CLASS_WAIT, CLASS_NEXT = nil, pid, 0, 0   -- (looked up at once, then with the back-off)
    end
    local cls = link_class(now())
    if not cls then return nil end
    local l = pc:GetComponentByClass(cls)
    if not l:IsValid() then CLASS_LINK = nil; return nil end         -- no link instance keeps the class loaded: look it up again
    local id = l:GetAddress() .. "|" .. pid
    if id == LINK_ID then return l, false end
    reset_world(LINK_ID and "link" or nil)                           -- a new world or a rejoin: every table is empty now
    LINK_ID, IS_SERVER = id, (l:LS_IsServer() == 1)
    return l, true
end
-- Every callback calls fresh_link before it reads or creates a table entry, because a reset clears them all.

-- 8. Caches and budget (3.3); tables hold addresses, numbers, strings and booleans only (3.1 rule 4) -----------------
local CENTERS, GEN, VALS, ROWS, CURSOR, PEND, VER, SEEN = {}, {}, {}, {}, {}, {}, {}, {}   -- by center key (see ckey)
local WIN, RELEASED, PULLS, KIND, PASS = {}, {}, {}, {}, {}             -- by window address, request id, center key
local PERF, LAST_PERF, EXTRA, LAST_SWEEP, WARNS, N_PULLS = nil, 0, 0, 0, 0, 0   -- N_PULLS: entries in PULLS
local function ckey(center) return center:GetAddress() .. "|" .. center:GetFName():ToString() end   -- notes: address reuse
local function owner_of(comp)                                        -- the Tab center: ProcessingComponent:GetOwner()
    if not comp:IsValid() then return nil end
    local o = comp:GetOwner()
    if o:IsValid() then return o end
    return nil
end
local function center_ok(link, center, k, t)                         -- 1 s memo; nil = unsupported (negative codes, 6.2)
    local m = CENTERS[k]
    if not m or t - m.t >= CENTER_TTL then m = { boxes = link:LS_PrepareTarget(center), t = t }; CENTERS[k] = m end
    if m.boxes >= 0 then return m end
    return nil
end
local function close_pass(t_end)                                     -- HT (and H4/H7) after a refresh; H1 before a new pass
    if PASS.list == nil then return end
    if PASS.k then
        PEND[PASS.k] = { new = PASS.new, stale = PASS.stale, t = now() }
        CURSOR[PASS.k] = PASS.ran_out or 0                           -- the budget lasted: the next stale round starts at the top
        PERF = { kind = KIND[PASS.k] or "bench", tiles = PASS.i, calls = PASS.calls, ms = ((t_end or now()) - PASS.t0) * 1000 }
    end
    PASS = {}
end
local function sweep_windows(t)                                      -- H4/H7 drop windows not seen for 60 s
    if t - LAST_SWEEP < PERF_EVERY then return end
    LAST_SWEEP = t
    for wa, r in pairs(WIN) do if t - r.seen > WIN_TTL then WIN[wa], RELEASED[wa] = nil, nil end end
end
reset_world = function(why)                                          -- HL (4.x), or a new link or controller (3.5)
    CENTERS, GEN, VALS, ROWS, CURSOR, PEND, VER, SEEN = {}, {}, {}, {}, {}, {}, {}, {}
    WIN, RELEASED, PULLS, KIND, PASS, N_PULLS = {}, {}, {}, {}, {}, 0
    LINK_ID, IS_SERVER, SESSION, PERF = nil, false, nil, nil         -- the next window logs its session state again
    if why == "map" then CLASS_LINK, PC_ID, CLASS_WAIT, CLASS_NEXT = nil, nil, 0, 0 end   -- the old world's class may go too
    for _, c in ipairs({ { P_PROCESSOR, "P" }, { P_CRAFTING, "C" } }) do   -- the hooked classes stay loaded (3.1 rule 4b)
        local o = StaticFindObject(c[1])
        local found = o:IsValid() and o or nil
        if c[2] == "P" then CLASS_PROCESSOR = found else CLASS_CRAFTING = found end
        if not found then spike("classes " .. c[2], function() return "class not found again after a world change: " .. c[1] end) end
    end
    if why then vlog("session: world changed") end
end

-- 9. Hook callbacks (3.2-3.4) -----------------------------------------------------------------------------------------
HOOK_FN.H1 = function(self, Widget, Inventories, Processing, Valid)  -- tile bright: UMG_RecipeList_C:CanCraftItem
    if Valid:get() then return end                                   -- vanilla says yes: nothing to do
    local list = self:get()
    if not list:IsValid() then return end
    local t, la = now(), list:GetAddress()
    if PASS.list ~= la or t - PASS.last > PASS_GAP then              -- the first tile of a new refresh
        close_pass(PASS.last)
        local center = list.LinkedActor
        local link = center:IsValid() and fresh_link(list) or nil    -- may reset every table: before PASS is built
        PASS = { list = la, i = 0, budget = H1_BUDGET, new = 0, stale = 0, calls = 0, t0 = t }
        if link then
            local k = ckey(center)
            local c = center_ok(link, center, k, t)
            if c and c.boxes > 0 then
                PASS.link, PASS.k, PASS.g = link, k, GEN[k] or 0     -- PASS.link: reused only inside this pass (rule 4a)
                PASS.fill_done = PEND[k] ~= nil and PEND[k].new == 0
                PASS.cursor = CURSOR[k] or 0
                VALS[k] = VALS[k] or {}
            elseif c then PEND[k] = nil end                          -- no box in range: nothing is pending (HT stops poking)
            spike("H1", function() return "LinkedActor=" .. k .. " boxes=" .. (c and c.boxes or "unsupported") end)
        end
    end
    PASS.last, PASS.i = t, PASS.i + 1
    if not PASS.k then return end                                    -- no link, unsupported or no box in range: vanilla
    local tile = Widget:get()
    if not tile:IsValid() then return end
    local rn = tile.ProcessorRecipe.RowName
    local key = rn:ToString()
    if key == "None" then return end
    local vals = VALS[PASS.k]
    local e = vals[key]
    if e == nil then                                                 -- never had a value: first claim on the budget
        if PASS.budget == 0 then PASS.new = PASS.new + 1; return end -- dark for now; HT refreshes again after 250 ms
        PASS.budget, PASS.calls = PASS.budget - 1, PASS.calls + 1
        e = { v = PASS.link:LS_CanQueueFromStorage(list.LinkedActor, rn, 1), gen = PASS.g }
        vals[key] = e
    elseif e.gen ~= PASS.g then                                      -- stale: keep showing it, refresh it in turn
        if PASS.fill_done and PASS.budget > 0 and PASS.i >= PASS.cursor then
            PASS.budget, PASS.calls = PASS.budget - 1, PASS.calls + 1
            if PASS.budget == 0 then PASS.ran_out = PASS.i + 1 end
            e.v, e.gen = PASS.link:LS_CanQueueFromStorage(list.LinkedActor, rn, 1), PASS.g
        else
            PASS.stale = PASS.stale + 1
        end
    end
    if e.v == 1 then Valid:set(true) end
end

local function check_element(self, bCanSatisfy)                      -- H2 rows, H3 tooltip rows: CheckElement
    local w = self:get()
    if not w:IsValid() or w.Output then return end
    local center = w.LinkedActor
    if not center:IsValid() then return end                          -- talent-tree tooltips have none (H3)
    local link = fresh_link(w)
    if not link then return end
    local t, k = now(), ckey(center)
    local c = center_ok(link, center, k, t)
    if not c or c.boxes == 0 then return end
    local rn = w.ItemInput.Element.RowName
    local key = rn:ToString()
    if key == "None" then return end
    local rows = ROWS[k] or {}
    ROWS[k] = rows
    local g, r = GEN[k] or 0, rows[key]
    if not r or r.gen ~= g or t - r.t >= ROW_TTL then
        r = { v = link:LS_CountInStorage(center, rn), gen = g, t = t }
        rows[key] = r
    end
    spike("H2", function() return key .. " Count=" .. w.ItemInput.Count .. " Multiplier=" .. w.Multiplier ..
        " CurrentAmount=" .. w.CurrentAmount .. " boxes=" .. r.v end)
    if r.v <= 0 then return end
    local total = w.CurrentAmount + r.v                              -- vanilla's fresh total, set at [220] in this call
    w:SetCurrentAmount(total)
    if not bCanSatisfy:get() and total >= w.ItemInput.Count * w.Multiplier then bCanSatisfy:set(true) end
end
HOOK_FN.H2, HOOK_FN.H3 = check_element, check_element

local function window_center(kind, w)                                -- bench: the bench actor; Tab: your pawn
    if kind == "bench" then
        local c = w.LinkedActor
        if c:IsValid() then return c end
        return nil
    end
    return owner_of(w.ProcessingComponent)
end
local function selected(kind, w)                                     -- the window's recipe row (FName) and its text
    local rn = (kind == "bench") and w.LastSelected.RowName or w.Recipe.RowName
    return rn, rn:ToString()
end

local function can_queue(kind)                                       -- H4 (bench) and H7 (Tab): CanQueueItem
    return function(self, Recipe, Craftable)
        local w = self:get()
        if not w:IsValid() then return end
        local center = window_center(kind, w)
        if not center then return end
        local link = fresh_link(w)                                   -- first: a reset clears WIN
        local t, wa, k = now(), w:GetAddress(), ckey(center)
        KIND[k] = kind
        close_pass()                                                 -- this refresh's tiles ran before this call
        local r = WIN[wa]
        if not r or r.kind ~= kind or r.center ~= k then r = { kind = kind, center = k, poll = t }; WIN[wa] = r end
        r.seen, r.nolink, r.forced_now = t, (link == nil) or nil, nil   -- forced_now: this refresh enabled Craft by the boxes
        session(link and "LINKED" or "NO_LINK")
        sweep_windows(t)
        if not link or Craftable:get() then return end
        if kind == "bench" and w.AutoSelect then return end
        local rn, name = selected(kind, w)
        if name == "None" then return end                            -- never force with no recipe (M2 RESULTS L56)
        local c = center_ok(link, center, k, t)
        if not c or c.boxes == 0 then return end
        local n = w.Multiplier
        spike(kind == "bench" and "H4" or "H7", function() return name .. " x" .. n end)
        if link:LS_CanQueueFromStorage(center, rn, n) == 1 then Craftable:set(true); r.forced, r.forced_now = t, t end
    end
end
HOOK_FN.H4, HOOK_FN.H7 = can_queue("bench"), can_queue("crafting menu")

HOOK_FN.HR = function(self)                                          -- the pull at release: UMG_ButtonBase_C:OnReleased
    local btn = self:get()
    if not btn:IsValid() then return end
    local bn = btn:GetFName():ToString()
    local bl = bn:lower()                                            -- FNames ignore case; ToString shows the game's first spelling
    if bl ~= "craftbutton2" and bl ~= "craftbutton" then return end  -- cheap exit for every other button in the game
    local tree = btn:GetOuter()                                      -- the window's WidgetTree
    if not tree:IsValid() then return end
    local w = tree:GetOuter()                                        -- the window that owns the button
    if not w:IsValid() then return end
    local kind
    if bl == "craftbutton2" and CLASS_PROCESSOR and w:IsA(CLASS_PROCESSOR) then kind = "bench"
    elseif bl == "craftbutton" and CLASS_CRAFTING and w:IsA(CLASS_CRAFTING) then kind = "crafting menu"
    else return end
    local cb = (kind == "bench") and w.CraftButton2 or w.CraftButton
    if not cb:IsValid() or cb:GetAddress() ~= btn:GetAddress() then return end   -- that member really is this button
    spike("HR " .. kind, function() return bn .. " in " .. tree:GetFName():ToString() .. " of " .. w:GetFullName() end)
    local link = fresh_link(w)                                       -- first: a reset clears every table
    local wa, t = w:GetAddress(), now()
    RELEASED[wa] = t                                                 -- H5/H8: the pre-click point was reached
    if not link then return end                                      -- NO_LINK: vanilla
    local inner = btn.ImageButtonRef
    if not inner:IsValid() or not inner:GetIsEnabled() then return end   -- no click follows a disabled button
    if kind == "bench" and w.AutoSelect then return end
    local rn, name = selected(kind, w)
    if name == "None" then return end
    local center = window_center(kind, w)
    if not center then return end
    local k = ckey(center)
    local c = center_ok(link, center, k, t)
    local n = w.Multiplier                                           -- intact: the click body has not run yet (D5)
    local r = WIN[wa]
    if not (r and r.kind == kind and r.center == k and r.forced_now) then   -- vanilla enabled Craft: pull only if boxes help
        if not c or c.boxes == 0 then return end
        if link:LS_CanQueueFromStorage(center, rn, n) ~= 1 then return end   -- the game's gate says no even with the boxes
    end                                -- forced by the boxes: the click follows, so pull even if this PC's view changed since
    if IS_SERVER and POCKETS_FIRST and c and link:LS_CanQueueWithoutStorage(center, rn, n) == 1 then return end
                                                                     -- single player / listen host: the pockets are enough
    local id = link:LS_RequestPull(center, rn, n)                    -- the RPC is that function's last node (6.2)
    if id < 1 then log("craft: " .. name .. " x" .. n .. " pull not sent (code " .. id .. ")"); return end
    GEN[k] = (GEN[k] or 0) + 1                                       -- every value for this center is stale now
    log("craft: " .. name .. " x" .. n .. " pull requested (" .. kind .. "), request " .. id)
    local o = link:LS_GetRequestResult(id)                           -- single player and listen host: answered already
    if o >= 0 then log("craft: request " .. id .. " outcome " .. o) else PULLS[id], N_PULLS = t, N_PULLS + 1 end   -- HT polls
end

local function craft_click(kind)                                     -- H5 (bench), H8 (Tab): diagnostics only
    return function(self, Button)
        local w = self:get()
        if not w:IsValid() then return end
        fresh_link(w)
        local wa, t = w:GetAddress(), now()
        local r, rel = WIN[wa], RELEASED[wa]
        if not r or r.kind ~= kind or not r.forced or t - r.forced > FORCED_WINDOW then return end
        if rel and t - rel <= RELEASE_WINDOW then return end         -- HR saw the release (pulled or chose not to)
        if WARNS < 3 then WARNS = WARNS + 1; log("WARN pre-click point missed (" .. kind .. ")") end
    end
end
HOOK_FN.H5, HOOK_FN.H8 = craft_click("bench"), craft_click("crafting menu")

local function max_click(kind)                                       -- H6 (bench), H9 (Tab): Max counts storage (Q4)
    return function(self, Button)
        local w = self:get()
        if not w:IsValid() then return end
        local center = window_center(kind, w)
        if not center then return end
        local link = fresh_link(w)
        if not link then return end
        if kind == "bench" and w.AutoSelect then return end
        local rn, name = selected(kind, w)
        if name == "None" then return end
        local t, k = now(), ckey(center)
        local c = center_ok(link, center, k, t)
        if not c or c.boxes == 0 then return end
        local m = link:LS_MaxFromStorage(center, rn)
        if m > 100 then m = 100 end
        if m > w.Multiplier then w:UpdateCount(m) end                -- nested Blueprint call (spike S7)
    end
end
HOOK_FN.H6, HOOK_FN.H9 = max_click("bench"), max_click("crafting menu")

-- 10. Refresh loop: HT, the post-hooks on both windows' Tick (3.5) ----------------------------------------------------
local function poll_results(link, t)                                 -- PULLS: one outcome line per request
    for id, sent in pairs(PULLS) do
        local o = link:LS_GetRequestResult(id)
        if o >= 0 then log("craft: request " .. id .. " outcome " .. o); PULLS[id], N_PULLS = nil, N_PULLS - 1
        elseif t - sent >= RESULT_TIMEOUT then
            log("craft: request " .. id .. " no result after " .. string.format("%g", RESULT_TIMEOUT) .. " s")
            PULLS[id], N_PULLS = nil, N_PULLS - 1
        end
    end
end
local function perf_line(t)                                          -- at most once per 10 s while a window is open
    if not PERF or t - LAST_PERF < PERF_EVERY then return end
    LAST_PERF = t
    log(string.format("perf: %s tiles %d pak calls %d extra %d %.1f ms", PERF.kind, PERF.tiles, PERF.calls, EXTRA, PERF.ms))
    EXTRA = 0
end
local function refresh(kind, w)                                      -- R1 / R2: vanilla repaints on the next frame
    if kind == "bench" then w:InputInventoryUpdated() else w:UpdateRecipes() end
end
local function tick(self, MyGeometry, InDeltaTime)
    close_pass()                                                     -- this frame's refresh, if any, is over
    local w = self:get()
    if not w:IsValid() then return end
    local wa = w:GetAddress()
    local r = WIN[wa]
    if not r then return end                                         -- never recorded by H4/H7: cheap exit
    local t, p, last = now(), PEND[r.center], SEEN[r.center]
    SEEN[r.center] = t                                               -- the last frame a window of this center was painted
    local back = last ~= nil and t - last >= REOPEN_STALE and VALS[r.center] ~= nil   -- shown again after 10 s or more
    local due = p ~= nil and ((p.new > 0 and t - p.t >= PENDING_POLL) or (p.stale > 0 and t - p.t >= STALE_POLL))
    if t < r.poll and not due and not back and N_PULLS == 0 then return end   -- pulls pending: poll every frame (ring of 8)
    local center = window_center(r.kind, w)
    if not center or ckey(center) ~= r.center then WIN[wa] = nil; return end
    local link, reset = fresh_link(w)
    if reset then refresh(r.kind, w); return end                     -- a new world: one refresh, so H4/H7 record it again
    if not link then session("NO_LINK"); r.nolink = true; r.poll = t + NOLINK_RECHECK; return end
    session("LINKED")
    local poke = r.nolink == true                                    -- the link arrived while the window was open
    r.nolink = nil
    local c = center_ok(link, center, r.center, t)
    if not c then r.poll = t + NOLINK_RECHECK; return end            -- unsupported: vanilla
    if c.boxes == 0 then PEND[r.center] = nil                        -- no box in range: nothing pending, nothing to ask again
    else
        poke = poke or due
        if back then GEN[r.center] = (GEN[r.center] or 0) + 1; poke = true end   -- water, power, containers: unseen by counts
    end
    if t >= r.poll then
        r.poll = t + POLL
        local v = link:LS_StorageVersion(center)                     -- boxes, pockets and the target's own inventory
        local base = VER[r.center]                                   -- the center's last version, kept across its windows
        if base ~= nil and v ~= base then GEN[r.center] = (GEN[r.center] or 0) + 1; poke = true end
        VER[r.center] = v
        poll_results(link, t)
        perf_line(t)
    elseif N_PULLS > 0 then
        poll_results(link, t)
    end
    if poke then
        if p then p.t = t end                                        -- at most one poke per interval
        EXTRA = EXTRA + 1
        refresh(r.kind, w)
    end
end
HOOK_FN.HT1, HOOK_FN.HT2 = tick, tick

-- Start (7.5): started line, guards, conflict check, then the game-thread polls ---------------------------------------
local STAGE, HS_TRIES, PAK = "classes", 0, nil
local schedule
local function again()                                               -- M2 pattern: 1 s x 120, then 5 s, up to 2400 polls
    if polls >= MAX_POLLS then log("gave up waiting after " .. polls .. " polls"); STAGE = "idle"; return end
    ExecuteWithDelay(polls < FAST_POLLS and FAST_MS or SLOW_MS, schedule)
end
local function classes_ready()                                       -- stop at the first missing class: one miss per poll
    for i, path in ipairs(WAIT_LIST) do
        local o = StaticFindObject(path)
        if not o:IsValid() or o:HasAnyFlags(LOADING) then
            if not ONCE["wait" .. i] then ONCE["wait" .. i] = true; log("waiting for " .. (path:match("%.([^%.]+)$") or path)) end
            return false
        end
    end
    return true
end
local poll = guard("poll", function()                                -- the game thread (an ExecuteInGameThread action)
    polls = polls + 1
    if STAGE == "classes" then
        if not classes_ready() then return again() end
        STAGE = "pak"
    end
    if STAGE == "pak" then
        HS_TRIES = HS_TRIES + 1
        local state, line, retry = handshake(HS_TRIES == 1)
        if state and state ~= PAK then PAK = state; log(line) end
        if state ~= "PAK_OK" then
            if retry and HS_TRIES <= HS_RETRIES then ExecuteWithDelay(HS_RETRY_MS, schedule) else STAGE = "idle" end
            if retry and STAGE == "idle" then                        -- release rule 3: the last try would still look again
                log("pak: gave up looking after " .. HS_TRIES .. " tries (" .. string.format("%g", HS_RETRIES * HS_RETRY_MS / 60000) ..
                    " min). Idle.")
            end
            return
        end
        STAGE = "hooks"
    end
    if STAGE == "hooks" then
        if register() then STAGE = "done" else again() end
    end
end)
schedule = guard("schedule", function()                              -- the UE4SS async thread (ExecuteWithDelay)
    if not to_game_thread(poll) then err("schedule", "no game-thread method available, idle") end
end)
guard("start", function()
    log("companion " .. COMPANION_VERSION .. " started (UE4SS " .. tostring(V_MAJ) .. "." .. tostring(V_MIN) .. "." ..
        tostring(V_HOT) .. ", " .. (MY_FOLDER or "unknown folder") .. ")")
    local unsupported = version_line()
    if unsupported then log(unsupported); return end                 -- release rule 1: one line, then idle
    if IS_V4 then log("game thread: EngineTick=" .. tostring(EngineTickAvailable) .. " ProcessEvent=" .. tostring(ProcessEventAvailable)) end
    if server_install() then log("dedicated server install: the companion is client-only. Idle."); return end
    if not single_copy() then return end
    if conflict_check() then return end                              -- hooks never registered; the pak's X wheel still works
    local hooks_off = hook_settings_line()
    if hooks_off then log(hooks_off) end                             -- release rule 2: the hooks still register (harmless)
    ExecuteWithDelay(FAST_MS, schedule)
end)()
