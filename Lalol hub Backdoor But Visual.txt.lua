local G2L = {};

G2L["1"] = Instance.new("ScreenGui");
G2L["1"].Name = "LALOL Hub Backdoor";
G2L["1"].ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
G2L["1"].ResetOnSpawn = false;
G2L["1"].Parent = game:GetService("CoreGui"):WaitForChild("RobloxGui");

G2L["2"] = Instance.new("Frame", G2L["1"]);
G2L["2"].Name = "Frame";
G2L["2"].BackgroundColor3 = Color3.fromRGB(0,0,0);
G2L["2"].Size = UDim2.new(0,482,0,276);
G2L["2"].Position = UDim2.new(0.27320125699043274,0,0.3018597960472107,0);
G2L["2"].Active = true;

G2L["3"] = Instance.new("UIStroke", G2L["2"]);
G2L["3"].Color = Color3.fromRGB(255,255,255);

G2L["4"] = Instance.new("UIGradient", G2L["3"]);
G2L["4"].Rotation = 50;
G2L["4"].Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255,0,0)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255,0,255))
};

G2L["5"] = Instance.new("UICorner", G2L["2"]);

G2L["6"] = Instance.new("Folder", G2L["2"]);
G2L["6"].Name = "Executor";

G2L["7"] = Instance.new("Frame", G2L["6"]);
G2L["7"].BackgroundColor3 = Color3.fromRGB(0,0,0);
G2L["7"].BackgroundTransparency = 1;
G2L["7"].Size = UDim2.new(0,290,0,28);
G2L["7"].Position = UDim2.new(0.02169983461499214,0,0.8708109259605408,0);
G2L["7"].Name = "Execute";

G2L["8"] = Instance.new("TextButton", G2L["7"]);
G2L["8"].BackgroundTransparency = 1;
G2L["8"].TextSize = 22;
G2L["8"].FontFace = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["8"].TextColor3 = Color3.fromRGB(51,215,0);
G2L["8"].Size = UDim2.new(1,0,1,0);
G2L["8"].Name = "Button";
G2L["8"].Text = "Execute";

Instance.new("UICorner", G2L["7"]);
local strokeExec = Instance.new("UIStroke", G2L["7"]);
strokeExec.Color = Color3.fromRGB(51,215,0);

G2L["b"] = Instance.new("Frame", G2L["6"]);
G2L["b"].BackgroundColor3 = Color3.fromRGB(0,0,0);
G2L["b"].BackgroundTransparency = 1;
G2L["b"].Size = UDim2.new(0,162,0,28);
G2L["b"].Position = UDim2.new(0.6400582790374756,0,0.8708109855651855,0);
G2L["b"].Name = "Clear";

G2L["c"] = Instance.new("TextButton", G2L["b"]);
G2L["c"].BackgroundTransparency = 1;
G2L["c"].TextSize = 22;
G2L["c"].FontFace = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["c"].TextColor3 = Color3.fromRGB(36,236,203);
G2L["c"].Size = UDim2.new(1,0,1,0);
G2L["c"].Name = "Button";
G2L["c"].Text = "Clear";

Instance.new("UICorner", G2L["b"]);
local strokeClear = Instance.new("UIStroke", G2L["b"]);
strokeClear.Color = Color3.fromRGB(36,236,203);

G2L["f"] = Instance.new("Frame", G2L["6"]);
G2L["f"].BackgroundColor3 = Color3.fromRGB(22,22,22);
G2L["f"].Size = UDim2.new(0,462,0,163);
G2L["f"].Position = UDim2.new(0.01962907239794731,0,0.24310137331485748,0);
G2L["f"].Name = "ExecutorBox";
Instance.new("UICorner", G2L["f"]);

G2L["11"] = Instance.new("TextBox", G2L["f"]);
G2L["11"].TextSize = 14;
G2L["11"].TextXAlignment = Enum.TextXAlignment.Left;
G2L["11"].TextWrapped = true;
G2L["11"].TextYAlignment = Enum.TextYAlignment.Top;
G2L["11"].BackgroundTransparency = 1;
G2L["11"].TextColor3 = Color3.fromRGB(198,119,88);
G2L["11"].FontFace = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["11"].MultiLine = true;
G2L["11"].PlaceholderText = "require(6666666).load(\"c00lkidd\")";
G2L["11"].Size = UDim2.new(0,448,0,150);
G2L["11"].Text = "";
G2L["11"].Position = UDim2.new(0.015692640095949173,0,0.042270027101039886,0);
G2L["11"].ClearTextOnFocus = false;

local TokenColors = {
    background = Color3.fromRGB(47,47,47),
    iden = Color3.fromRGB(234,234,234),
    keyword = Color3.fromRGB(215,174,255),
    builtin = Color3.fromRGB(131,206,255),
    string = Color3.fromRGB(196,255,193),
    number = Color3.fromRGB(255,125,125),
    comment = Color3.fromRGB(140,140,155),
    operator = Color3.fromRGB(255,239,148),
    custom = Color3.fromRGB(119,122,255),
}

local language = {
    keyword = {["and"]=true,["break"]=true,["do"]=true,["else"]=true,["elseif"]=true,["end"]=true,["false"]=true,["for"]=true,["function"]=true,["if"]=true,["in"]=true,["local"]=true,["nil"]=true,["not"]=true,["or"]=true,["repeat"]=true,["return"]=true,["then"]=true,["true"]=true,["until"]=true,["while"]=true}
}

---------------------------------------------
-- SYNTAX HIGHLIGHT (GIỮ NGUYÊN 100%)
---------------------------------------------
do
    local lastLabels = {}
    local function sanitize(s)
        s = s:gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;"):gsub('"',"&quot;"):gsub("'", "&apos;")
        return s
    end

    local function refreshHighlight(textBox)
        local text = textBox.Text or ""
        for _,lbl in ipairs(lastLabels) do
            if lbl and lbl.Parent then lbl:Destroy() end
        end
        lastLabels = {}

        local folder = textBox:FindFirstChild("SyntaxHighlights")
        if not folder then
            folder = Instance.new("Folder", textBox)
            folder.Name = "SyntaxHighlights"
        end

        local lines = {}
        for line in string.gmatch(text.."\n","(.-)\n") do
            table.insert(lines, line)
        end
        if #lines == 0 then lines = {""} end

        local textBounds = textBox.TextBounds
        local totalY = textBounds.Y
        if totalY == 0 then totalY = 18 * #lines end
        local textHeight = math.max(16, math.floor(totalY / #lines))

        for i,line in ipairs(lines) do
            local lbl = Instance.new("TextLabel", folder)
            lbl.Name = "Line_"..i
            lbl.RichText = true
            lbl.BackgroundTransparency = 1
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.TextYAlignment = Enum.TextYAlignment.Top
            lbl.Font = textBox.Font
            lbl.TextSize = textBox.TextSize
            lbl.TextWrapped = true
            lbl.Size = UDim2.new(1,0,0, textHeight)
            lbl.Position = UDim2.fromScale(0, (i-1) * textHeight / textBox.AbsoluteSize.Y )

            local colored = sanitize(line)
            colored = colored:gsub('(".-")', '<font color="#c4ffc1">%1</font>')
            colored = colored:gsub("(%d+)", '<font color="#ff7d7d">%1</font>')
            colored = colored:gsub("(%f[%a_][%a_]+%f[%A])", function(w)
                if language.keyword[w] then
                    return '<font color="#d7aeff">'..w..'</font>'
                else
                    return w
                end
            end)

            lbl.Text = colored
            lbl.TextColor3 = TokenColors.iden
            table.insert(lastLabels, lbl)
        end
    end

    G2L["11"]:GetPropertyChangedSignal("Text"):Connect(function()
        if G2L["11"].Text ~= "" then
            G2L["11"].TextTransparency = 1
        else
            G2L["11"].TextTransparency = 0
        end
        task.defer(function()
            pcall(function() refreshHighlight(G2L["11"]) end)
        end)
    end)

    G2L["11"]:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        task.defer(function() pcall(function() refreshHighlight(G2L["11"]) end) end)
    end)

    task.defer(function() pcall(function() refreshHighlight(G2L["11"]) end) end)
end

------------------------------------------------------
-- SCANNER + UI TITLE (GIỮ NGUYÊN)
------------------------------------------------------
G2L["16"] = Instance.new("Frame", G2L["2"]);
G2L["16"].BackgroundTransparency = 1;
G2L["16"].Size = UDim2.new(0,370,0,107);
G2L["16"].Position = UDim2.new(0.1166670024394989,0,0.30478382110595703,0);
G2L["16"].Visible = false;
G2L["16"].Name = "Scanner";

local sStroke = Instance.new("UIStroke", G2L["16"]);
sStroke.Color = Color3.fromRGB(255,255,255);

local sGrad = Instance.new("UIGradient", sStroke);
sGrad.Rotation = 50;
sGrad.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255,255,108)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255,231,171))
};

Instance.new("UICorner", G2L["16"]);

G2L["1a"] = Instance.new("TextButton", G2L["16"]);
G2L["1a"].BackgroundTransparency = 1;
G2L["1a"].Size = UDim2.new(1,0,1,0);
G2L["1a"].FontFace = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["1a"].TextSize = 43;
G2L["1a"].TextColor3 = Color3.fromRGB(0,0,0);
G2L["1a"].Text = "Start Scanning";
G2L["1a"].Name = "Button";

local bGrad = Instance.new("UIGradient", G2L["1a"]);
bGrad.Rotation = 50;
bGrad.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255,255,108)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255,231,171))
};

local bStroke = Instance.new("UIStroke", G2L["1a"]);
bStroke.Color = Color3.fromRGB(255,255,255);

G2L["1d"] = Instance.new("TextLabel", G2L["2"]);
G2L["1d"].BackgroundTransparency = 1;
G2L["1d"].FontFace = Font.new([[rbxassetid://12187365977]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["1d"].TextSize = 49;
G2L["1d"].TextColor3 = Color3.fromRGB(0,0,0);
G2L["1d"].Size = UDim2.new(0,460,0,50);
G2L["1d"].Text = "LALOL Hub Backdoor";
G2L["1d"].Position = UDim2.new(0.02169983461499214,0,0.025362318381667137,0);

local titleStroke = Instance.new("UIStroke", G2L["1d"]);
titleStroke.Color = Color3.fromRGB(255,255,255);

local titleGrad = Instance.new("UIGradient", titleStroke);
titleGrad.Rotation = 50;
titleGrad.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255,0,0)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255,0,255))
};


do
    local UIS = game:GetService("UserInputService")
    local TweenService = game:GetService("TweenService")
    local Frame = G2L["2"]

    local dragging = false
    local dragStart = nil
    local startPos = nil
    local dragInput = nil

    local function update(input)
        local delta = input.Position - dragStart
        local pos = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
        TweenService:Create(Frame, TweenInfo.new(0.15, Enum.EasingStyle.Quad), {Position = pos}):Play()
    end

    Frame.InputBegan:Connect(function(input)
        if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) and UIS:GetFocusedTextBox() == nil then
            dragging = true
            dragStart = input.Position
            startPos = Frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    Frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            update(input)
        end
    end)
end

------------------------------------------------------
-- EXECUTE + CLEAR + SCANNER (THÊM LOADSTRING)
------------------------------------------------------
do
    local executeButton = G2L["8"]
    local clearButton = G2L["c"]
    local textbox = G2L["11"]
    local scannerBtn = G2L["1a"]
    local scannerFrame = G2L["16"]

    local function simulateInjectionSequence(callback)
        executeButton.Text = "Injecting..."
        scannerFrame.Visible = true
        local overlay = Instance.new("Frame", scannerFrame)
        overlay.BackgroundTransparency = 0.6
        overlay.BackgroundColor3 = Color3.fromRGB(0,0,0)
        overlay.Size = UDim2.new(1,0,1,0)
        local bar = Instance.new("Frame", overlay)
        bar.Size = UDim2.new(0,0,0,8)
        bar.Position = UDim2.new(0.05,0,0.7,0)
        bar.BackgroundColor3 = Color3.fromRGB(50,200,100)
        local txt = Instance.new("TextLabel", overlay)
        txt.Size = UDim2.new(1,0,0,24)
        txt.Position = UDim2.new(0,0,0,8)
        txt.BackgroundTransparency = 1
        txt.Font = Enum.Font.SourceSansBold
        txt.TextSize = 20
        txt.TextColor3 = Color3.fromRGB(255,255,255)
        txt.Text = "Connecting to FE service..."
        for i=1,20 do
            bar.Size = UDim2.new(i/20 * 0.9,0,0,8)
            txt.Text = ("Downloading payload... %d%%"):format(math.floor(i/20*100))
            task.wait(0.06 + (math.random()/200))
        end
        txt.Text = "Injecting..."
        task.wait(0.4)
        for i=1,10 do
            bar.Size = UDim2.new(0.9 + i/100,0,0,8)
            task.wait(0.03)
        end
        txt.Text = "Done (simulated)"
        task.wait(0.6)
        overlay:Destroy()
        scannerFrame.Visible = false
        executeButton.Text = "Executed!"
        task.wait(0.6)
        executeButton.Text = "Execute"
        if callback then
            pcall(callback)
        end
    end

    executeButton.MouseButton1Click:Connect(function()
        local code = textbox.Text or ""


        local patternA = 'require%(%s*8973689388%s*%)%.load%(%s*["\'](.-)["\']%s*%)'
        local matchedUser = code:match(patternA)
        if matchedUser then
            simulateInjectionSequence(function()
                print("[LALOL UI] Simulated FE injection for user:", matchedUser)
            end)
            return
        end

        local patternB = 'require%(%s*(%d+)%s*%)%.load%(%s*["\'](.-)["\']%s*%)'
        local id, arg = code:match(patternB)
        if id and arg then
            simulateInjectionSequence(function()
                print("[LALOL UI] Simulated require("..id..").load('"..arg.."')")
            end)
            return
        end

        local function safeExecute(src)
            local fn, err = loadstring(src)
            if not fn then
                warn("[LALOL EXEC ERROR]: "..tostring(err))
                return
            end
            setfenv(fn, getfenv())
            task.spawn(function()
                pcall(fn)
            end)
        end

        safeExecute(code)

        executeButton.Text = "Executed!"
        task.wait(0.5)
        executeButton.Text = "Execute"
    end)

    clearButton.MouseButton1Click:Connect(function()
        textbox.Text = ""
        clearButton.Text = "Cleared!"
        task.wait(0.5)
        clearButton.Text = "Clear"
        textbox.TextTransparency = 0
        textbox:GetPropertyChangedSignal("Text"):Fire()
    end)

    scannerBtn.MouseButton1Click:Connect(function()
        if G2L["16"].Visible then
            G2L["16"].Visible = false
            scannerBtn.Text = "Start Scanning"
        else
            G2L["16"].Visible = true
            scannerBtn.Text = "Scanning..."
            task.spawn(function()
                task.wait(1.2)
                scannerBtn.Text = "No backdoor :("
                task.wait(1.0)
                scannerBtn.Text = "Start Scanning"
                G2L["16"].Visible = false
            end)
        end
    end)
end

return G2L["1"]