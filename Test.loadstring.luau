local Sincerity = assert(loadstring([==[
-- Sincerity Hub | made by rayware
-- 32px alpha masks from svg/ for optional EditableImage rendering.
local masks = {
    home = "0000000000000000000000000000000000000000000000000000000000000000000000000000017997100000000000000000000000007effffe700000000000000000000001bfffeefffb100000000000000000003dffd4004dffd3000000000000000006effa100001afff70000000000000009fff7000000006fffa1000000000002cffe400000000004effc20000000003effc20000000000002cffe300000001eff900000000000000009ffe10000009ff70000000000000000007ff9000000efb00000000000000000000bfe000003ff6000000000000000000006ff300004ff4000000000000000000004ff400004ff4000000000000000000004ff400004ff4000000000320000000004ff400004ff400000006effe600000004ff400004ff40000008ffffff80000004ff400004ff4000003ffd66dff3000004ff400004ff4000006ff2003ff6000004ff400004ff4000009fe0000ef9000004ff400004ff4000009fe0000ef9000004ff400003ff5000009fe0000ef9000005ff300001ff8000009fe0000ef9000008ff100000cfe200009fe0000ef900002efc0000005ffe8544bfe0000efb4458eff500000008ffffffffb0000bffffffff80000000005cfffffd200002dfffffc500000000000013443000000003443100000000000000000000000000000000000000000000000000000000000000000000000",
    star = "0000000000000000000000000000000000000000000000011000000000000000000000000000009ff90000000000000000000000000007ffff700000000000000000000000002ffddff20000000000000000000000009ff44ff9000000000000000000000002ffb00bff200000000000000000000009ff3003ff90000000000000000000002ffb0000bff20000000000000002579ceff300003ffec9752000000019dfffffff70000007fffffffd910000bfffffec940000000049cefffffb0001ffc7410000000000000000147cff1000efd1000000000000000000001dfe00006ffc10000000000000000001cff600000affc100000000000000001cffa0000000affd2000000000000001cffa000000000affc00000000000000cffa00000000000aff70000000000007ffa0000000000000df90000000000009fd00000000000000ef90000000000009fe00000000000002ff70000000000007ff20000000000004ff40000000000004ff40000000000007ff20000377300002ff70000000000009fe0003bffffb3000ef9000000000000afd02affffffffa20dfa000000000000afebffff9229ffffbefa0000000000007fffffa200002afffff600000000000009fe930000000039ef90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
    more = "00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006840000002882000000586000000000afff700002effe200007fffa00000002ffffe00008ffff80000effff10000001ffffd00008ffff70000effff10000000afff700002effe200007fffa00000000068400000027720000004860000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
    settings = "000000000000000000000000000000000000000000000001100000000000000000000000000006dffd700000000000000000000000003ffffff50000000000000000000153009ff77efb0014100000000000006effc8efb009ff8affe6000000000006ffffffff4002efffffff60000000001efe58dfd500004dffa6efe1000000004ff600000000000021005ff4000000001ffa00000000000000008ff3000000000aff1000003663000000efc00000000008ff20003cffffc30000ff8000000005bffd0003effffffe3000dfe93000007fffe4000cff8228ffc0005ffff60000dfe920004ff800008ff30004bffd0001ff7000006ff200002ff6000007ff1001ff7000006ff200002ff6000007ff1000dffb40003ff800008ff300029efd00006ffff5000cff8228ffc0004efff70000039efd0003effffffe3000dffb5000000008ff00003cffffc30002ff70000000000cfd0000003663000001ffa0000000003ff80000000000000000aff1000000005ff500120000000000006ff4000000001efe6affd400005dfe85efe10000000006fffffffe2004ffffffff6000000000006eff98ff900bfe8cffe6000000000000014100bfe77ff90034100000000000000000005ffffff300000000000000000000000007dffd600000000000000000000000000001100000000000000000000000000000000000000000000000",
    eye = "00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000356653000000000000000000000016bfffffffeb61000000000000000007effffffffffffe7000000000000003cfffe96322369efffc3000000000005effd600000000006dffe50000000005fff8000003663000008fff500000004ffe500003cffffc300005fff3000001dff500003effffffe300004ffd100009ff700000cff8228ffc000007ff90002ffb000004ff800008ff300000bff2005ff3000006ff200002ff6000003ff5005ff3000006ff200002ff6000003ff5002ffb000003ff800008ff300000bff20009ff700000cff8228ffc000007ff900001dff400003effffffe300005ffd1000003fff500003cffffc300005ffe300000005fff8000003663000018fff50000000004effd600000000006dffe4000000000003cfffe9643346aefffc3000000000000007effffffffffffe70000000000000000016beffffffeb50000000000000000000000034554200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
    sword = "000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000037adffa000000000000000000000001bfffffff20000000000000000000002dfffdacff1000000000000000000002dffa200afd000000000000000000001dff90000dfa00000000000000000002dff900002ff70000000000000000002dff900000aff3000000000000000002dff9000009ffb000000000000000002dff9000009ffd100000000000000001dff9000009ffd2000000000004c8102dff9000009ffd20000000000009ffd5dff9000009ffd200000000000002cfffff9000009ffd200000000000000007effd000009ffd20000000000000000003eff90009ffd2000000000000000000002dff709ffd200000000000000000000024dffcffd20000000000000000000005ff5efffd20000000000000000000005fff24fff30000000000000000000005fff5007ffb000000000000000000005fff50000aff70000000000000001dd6fff5000001dfc0000000000000003fffff5000000029400000000000000008fff600000000000000000000000000008ffd000000000000000000000000000008fd000000000000000000000000000000310000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
    profile = "0000000000000000000000000000000000000000000000000000000000000000000000000000014664100000000000000000000000008effffe800000000000000000000001cffffffffc100000000000000000000bffc5225cffb00000000000000000005ffa000000bff5000000000000000000bfe10000001efb000000000000000000ef9000000009fe000000000000000001ff7000000007ff100000000000000000ff9000000009ff000000000000000000cfd00000000dfc0000000000000000006ff80000008ff60000000000000000000dffa2002affc000000000000000000002efffeefffd20000000000000000000002bffffffa200000000000000000000000037997300000000000000000000000047abccba7400000000000000000003aeffffffffffea30000000000000019fffffecbbcefffff91000000000001cfffa5100000015afffc10000000000bffc20000000000002cffb0000000004ffb0000000000000000bff400000000afe100000000000000001efa00000000cfb000000000000000000bfc00000000dfd500000000000000005dfd000000007fffeb975433334579befff70000000007effffffffffffffffffe70000000000016aceffffffffffeca61000000000000000002345555432000000000000000000000000000000000000000000000000000000000000000000000000000",
    target = "0000000000000000000000000000000000000000000000077000000000000000000000000000003ff300000000000000000000000000004ff40000000000000000000000000038bffb8300000000000000000000006dffffffffd60000000000000000002cffffeffeffffc20000000000000003effd724ff427effe300000000000002eff910009900019ffe2000000000000cff70000000000007ffc000000000006ff9000000000000009ff60000000000dfd1000003663000001efd0000000003ff700001affffa100007ff3000000008ff20000affffffa00002ff800000034bfe40003ffb22bff30004efb430006ffffff8006ff2002ff6008ffffff6006ffffff8006ff2002ff6008ffffff600034bfe40003ffb22bff30004efb430000008ff20000affffffa00002ff8000000003ff700001affffa100007ff3000000000dfe1000003663000001efd00000000006ff9000000000000009ff600000000000cff70000000000007ffc0000000000002eff910009900019ffe200000000000003effe724ff427effe30000000000000002cffffeffeffffc20000000000000000006dffffffffd6000000000000000000000038bffb83000000000000000000000000004ff400000000000000000000000000003ff3000000000000000000000000000007700000000000000000000000000000000000000000000000",
    moon = "00000000000000000000000000000000000000000000000000000000000000000000000000002300000000010000000000000000006bffc00000004fb0000000000000004dfffff40000009ff100000000000007fffecff2000000dff50000000000009ffe70afe000003afffe510000000007ffd300bfc0005ffffeffffb00000003ffd2000cfb0009ffff8effff1000000cff30000bfc00018bfffffd950000004ff8000009ff1000004fffa000000000afe1000005ff5000000bff3000000000ffa0000001efc0000008fe0000000003ff600000008ff6000001950000000005ff300000001eff400000000000000006ff2000000004fff60000000000000006ff20000000006fffc510000240000005ff300000000004effffcbceffc000002ff60000000000018efffffffff300000efb0000000000000159bcb9cff2000009ff20000000000000000001efb0000003ffa0000000000000000007ff60000000aff400000000000000003efc000000002efe3000000000000002dff40000000005ffe40000000000003dff7000000000007fffa20000000018fff900000000000005efffb632236affff70000000000000002affffffffffffc300000000000000000039efffffffa40000000000000000000000025665300000000000000000000000000000000000000000000000000000000000000000000000000000",
}
local Players = game:GetService("Players")
local RS = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local Http = game:GetService("HttpService")
local Text = game:GetService("TextService")
local Shared = game:GetService("ReplicatedStorage")
local offset, dim = UDim2.fromOffset, UDim2.new
local rgb = Color3.fromHex
local white, ink, gold = rgb("FFFFFF"), rgb("20190D"), rgb("FFCE60")
local logo = "rbxassetid://137317238580464"
local themes = {
    Halo = {bg="FFF7DF", rail="FFF0C3", card="FFFCF2", line="E7D7AB", text="2E2412", sub="75633D", accent="93600A", field="F7EAC8", wash="FFE29D"},
    Noir = {bg="151514", rail="10100F", card="201F1C", line="38352C", text="FFF7E6", sub="C3BAA5", accent="FFDC8A", field="302D25", wash="46351A"},
}
local function make(kind,parent,props)
    local obj=Instance.new(kind)
    for k,v in pairs(props or {}) do obj[k]=v end
    obj.Parent=parent
    return obj
end
local function round(obj,r)
    make("UICorner",obj,{CornerRadius=UDim.new(0,r)})
    return obj
end
local function tween(obj,props,t,style)
    local anim=TS:Create(obj,TweenInfo.new(t or .24,style or Enum.EasingStyle.Quint,Enum.EasingDirection.Out),props)
    anim:Play()
    return anim
end
local function list(obj,gap,horizontal)
    return make("UIListLayout",obj,{Padding=UDim.new(0,gap),SortOrder=Enum.SortOrder.LayoutOrder,
        FillDirection=horizontal and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical})
end
local function pad(obj,n)
    local u=UDim.new(0,n)
    make("UIPadding",obj,{PaddingLeft=u,PaddingRight=u,PaddingTop=u,PaddingBottom=u})
end
local function gradient(obj,a,b,angle)
    return make("UIGradient",obj,{Color=ColorSequence.new(a,b),Rotation=angle or 0})
end
local function layer(parent,pos,size)
    return make("Frame",parent,{Position=pos,Size=size,BackgroundTransparency=1,BorderSizePixel=0})
end
local full=dim(1,0,1,0)
local center=Vector2.new(.5,.5)
local regular,bold=Enum.Font.Gotham,Enum.Font.GothamBold
local Hub={}
function Hub.new(options)
    options=options or {}
    assert(RS:IsClient(),"Sincerity requires a client")
    local player=Players.LocalPlayer
    local gui=player:WaitForChild("PlayerGui")
    local old=gui:FindFirstChild("RaywareSincerity")
    if old then old:Destroy() end
    local root=make("ScreenGui",gui,{Name="RaywareSincerity",ResetOnSpawn=false,DisplayOrder=75,
        ScreenInsets=Enum.ScreenInsets.DeviceSafeInsets,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
    local screen=layer(root,offset(0,0),full)
    local hub,links,colors,images,tabs,controls,slots={},{},{},{},{},{},{}
    local theme=themes[options.Theme] and options.Theme or "Halo"
    local key=Enum.KeyCode.RightShift
    local alive,shown,starting,binding=true,false,true,false
    local active,drag,serial=nil,nil,0
    local function on(signal,fn)
        local c=signal:Connect(fn)
        table.insert(links,c)
        return c
    end
    local function cleanup()
        if not alive then return end
        alive=false
        for _,c in ipairs(links) do c:Disconnect() end
        for _,img in pairs(images) do if img then img:Destroy() end end
        if options.OnClose then task.spawn(options.OnClose) end
    end
    on(root.Destroying,cleanup)
    on(gui.ChildRemoved,function(child) if child==root then cleanup() end end)
    function hub:Destroy()
        cleanup()
        root:Destroy()
    end
    local function paint(obj,field,token)
        if type(token)=="string" then
            table.insert(colors,{obj,field,token})
            obj[field]=rgb(themes[theme][token])
        else obj[field]=token end
        return obj
    end
    local function block(parent,pos,size,color,r,outline)
        local obj=layer(parent,pos,size)
        obj.BackgroundTransparency=0
        paint(obj,"BackgroundColor3",color)
        if r then round(obj,r) end
        if outline then paint(make("UIStroke",obj,{Thickness=1}),"Color","line") end
        return obj
    end
    local function label(parent,title,pos,size,fontSize,color,heavy,align)
        local obj=make("TextLabel",parent,{BackgroundTransparency=1,Position=pos,Size=size,Text=title,
            Font=heavy and bold or regular,TextSize=fontSize,TextXAlignment=align or Enum.TextXAlignment.Left,
            TextTruncate=Enum.TextTruncate.AtEnd})
        return paint(obj,"TextColor3",color)
    end
    local mid=Enum.TextXAlignment.Center
    local function button(parent,title,pos,size,bg,fg,fn)
        local b=round(make("TextButton",parent,{Text=title,TextSize=13,Font=bold,Position=pos,Size=size,
            BorderSizePixel=0,AutoButtonColor=false,TextTruncate=Enum.TextTruncate.AtEnd}),11)
        paint(b,"BackgroundColor3",bg)
        paint(b,"TextColor3",fg)
        local sc=make("UIScale",b)
        b.MouseEnter:Connect(function() tween(sc,{Scale=.98},.17) end)
        b.MouseLeave:Connect(function() tween(sc,{Scale=1},.22) end)
        b.InputBegan:Connect(function(i)
            if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then tween(sc,{Scale=.95},.1) end
        end)
        b.InputEnded:Connect(function() tween(sc,{Scale=1},.2) end)
        b.Activated:Connect(fn)
        return b
    end
    local function mark(parent,pos,n)
        return make("ImageLabel",parent,{BackgroundTransparency=1,Position=pos,Size=offset(n,n),Image=logo,ScaleType=Enum.ScaleType.Fit})
    end
    local function icon(parent,name,pos,color)
        if masks[name] and images[name]==nil then
            local ok,img=pcall(function()
                local bytes=buffer.create(4096)
                for i=0,1023 do
                    local alpha=tonumber(masks[name]:sub(i+1,i+1),16)*17
                    buffer.writeu32(bytes,i*4,16777215+alpha*16777216)
                end
                local image=game:GetService("AssetService"):CreateEditableImage({Size=Vector2.new(32,32)})
                image:WritePixelsBuffer(Vector2.zero,Vector2.new(32,32),bytes)
                return image
            end)
            images[name]=ok and img or false
        end
        if images[name] then
            local obj=make("ImageLabel",parent,{BackgroundTransparency=1,Position=pos,Size=offset(19,19),ImageContent=Content.fromObject(images[name])})
            return paint(obj,"ImageColor3",color)
        end
        local fallback={settings="⚙",star="☆",home="⌂",moon="☾",more="•••",profile="◎",target="⊙",eye="◉",sword="⚔"}
        return label(parent,fallback[name] or "•",pos,offset(20,20),17,color,true,mid)
    end
    local pill=button(screen,"",dim(.5,0,0,6),offset(191,33),ink,white,function() hub:Toggle() end)
    pill.AnchorPoint=Vector2.new(.5,0)
    pill.Visible=false
    pill.BackgroundTransparency=.06
    make("UIStroke",pill,{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=gold,Transparency=.62})
    mark(pill,offset(11,5),23)
    local fps=label(pill,"— FPS",offset(38,0),offset(68,33),12,gold,true,mid)
    local divider=block(pill,offset(110,9),offset(1,15),rgb("65553D"))
    local ping=label(pill,"— ms",offset(114,0),offset(68,33),12,white,true,mid)
    local shell=layer(screen,dim(.5,0,.5,19),offset(800,490))
    shell.AnchorPoint=center
    shell.Visible=false
    local scale=make("UIScale",shell)
    local panel=round(make("CanvasGroup",shell,{Size=full,BorderSizePixel=0,GroupTransparency=1}),21)
    paint(panel,"BackgroundColor3","bg")
    paint(make("UIStroke",panel,{Thickness=1.3}),"Color","line")
    local header=layer(panel,offset(0,0),dim(1,0,0,62))
    local badge=block(header,offset(16,12),offset(38,38),ink,12)
    mark(badge,offset(5,4),28)
    label(header,"Sincerity Hub",offset(64,12),offset(159,22),18,"text",true)
    label(header,"made by rayware",offset(65,34),offset(155,16),11,"sub")
    button(header,"−",dim(1,-91,0,14),offset(34,34),"field","text",function() hub:Minimize() end).TextSize=21
    button(header,"×",dim(1,-50,0,14),offset(34,34),"field","text",function() hub:Close() end).TextSize=21
    local rail=block(panel,offset(12,63),offset(178,400),"rail",15,true)
    local function scroll(parent)
        return make("ScrollingFrame",parent,{CanvasSize=offset(0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,
            BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=gold,
            ScrollingDirection=Enum.ScrollingDirection.Y,Size=full})
    end
    local nav=scroll(rail)
    local navList=list(nav,7)
    pad(nav,8)
    local body=layer(panel,offset(204,63),dim(1,-214,1,-75))
    body.ClipsDescendants=true
    local shortcut=label(rail,"RightShift",dim(0,0,1,-42),dim(1,0,0,40),12,"sub",true,mid)
    local compact=false
    local function resize()
        local size=screen.AbsoluteSize
        if size.X<1 or size.Y<1 then return end
        local width,height=math.max(280,math.min(848,size.X-20)), math.max(205,math.min(530,size.Y-62))
        local top=size.X<680 and 46 or 6
        if top>6 then height=math.max(205,height-60) end
        pill.Position=dim(.5,0,0,top)
        shell.Position=dim(.5,0,.5,top+13)
        compact=width<620 or height<365
        shell.Size=offset(width,height)
        local bar=compact and 52 or height-76
        rail.Size=offset(compact and width-24 or 178,bar)
        nav.Size=dim(1,0,1,compact and 0 or -44)
        navList.FillDirection=compact and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical
        nav.AutomaticCanvasSize=compact and Enum.AutomaticSize.X or Enum.AutomaticSize.Y
        nav.ScrollingDirection=compact and Enum.ScrollingDirection.X or Enum.ScrollingDirection.Y
        nav.ScrollBarThickness=compact and 0 or 2
        shortcut.Visible=not compact
        local x,y=compact and 10 or 202,compact and 121 or 62
        body.Position=offset(x,y)
        body.Size=offset(width-x-10,height-y-10)
        for _,t in ipairs(tabs) do
            t.NavButton.Size=compact and offset(t.Width,36) or dim(1,0,0,43)
            for _,fn in ipairs(t.Resizers) do fn(width-x-20) end
        end
    end
    on(screen:GetPropertyChangedSignal("AbsoluteSize"),resize)
    resize()
    local keyButton
    local function motion(open)
        if not alive or starting then return end
        serial=serial+1
        local id=serial
        shown=open
        binding=false
        drag=nil
        shortcut.Text=key.Name
        keyButton.Text=key.Name
        if not shell.Visible then
            scale.Scale=.94
            shell.Position=dim(.5,0,.5,40)
        end
        shell.Visible=true
        local t=open and .43 or .24
        tween(scale,{Scale=open and 1 or .955},t)
        tween(panel,{GroupTransparency=open and 0 or 1},t,Enum.EasingStyle.Sine)
        tween(shell,{Position=dim(.5,0,.5,(screen.AbsoluteSize.X<680 and 59 or 19)+(open and 0 or 17))},t)
        if not open then
            task.delay(t,function() if alive and serial==id then shell.Visible=false end end)
        end
    end
    function hub:Open() motion(true) end
    function hub:Minimize() motion(false) end
    function hub:Toggle() motion(not shown) end
    function hub:Close()
        if not alive then return end
        motion(false)
        starting=true
        pill.Visible=false
        task.delay(.25,function() if alive then hub:Destroy() end end)
    end
    local function selectTab(t)
        if active==t then return end
        if active then active.Page.Visible=false end
        if binding then binding=false keyButton.Text=key.Name end
        active=t
        drag=nil
        for _,item in ipairs(tabs) do
            tween(item.NavButton,{BackgroundTransparency=item==t and 0 or (item==tabs[1] and .38 or 1)},.23)
            tween(item.Dot,{BackgroundTransparency=item==t and 0 or 1},.18)
        end
        t.Page.Position=offset(0,12)
        t.Page.Visible=true
        tween(t.Page,{Position=offset(0,0)},.36)
    end
    local function row(t,h)
        local box=block(t.Page,offset(0,0),dim(1,-4,0,h),"card",13,true)
        return box
    end
    local function title(box,name,right)
        return label(box,name,offset(15,0),dim(1,-right,1,0),14,"text",true)
    end
    local function register(id,initial,validate,draw,callback)
        assert(type(id)=="string" and #id>0 and not controls[id],"Unique control id required")
        assert(validate(initial),"Invalid initial value")
        local c={value=initial,validate=validate,draw=draw}
        function c:Set(value,silent)
            assert(validate(value),"Invalid value for "..id)
            local changed=self.value~=value
            self.value=value
            draw(value)
            if changed and callback and not silent then task.spawn(callback,value) end
        end
        function c:Get() return self.value end
        controls[id]=c
        draw(initial)
        return c
    end
    function hub:Tab(name,symbol,order)
        local t={Resizers={},Width=math.max(112,Text:GetTextSize(name,13,bold,Vector2.new(1000,40)).X+61)}
        local first=#tabs==0
        local b=button(nav,"",offset(0,0),offset(145,43),first and gold or "field",ink,function() selectTab(t) end)
        b.LayoutOrder=order or #tabs
        t.NavButton=b
        icon(b,symbol or "star",dim(0,11,.5,-10),first and ink or "text")
        label(b,name,offset(39,0),dim(1,-52,1,0),13,first and ink or "text",true)
        t.Dot=block(b,dim(1,-12,.5,-3),offset(6,6),first and ink or "accent",4)
        t.Page=scroll(body)
        t.Page.Name=name
        t.Page.Visible=false
        pad(t.Page,4)
        list(t.Page,10)
        table.insert(tabs,t)
        function t:Select() selectTab(t) end
        function t:Section(text)
            return label(t.Page,text,offset(0,0),dim(1,-5,0,26),15,"accent",true)
        end
        function t:Text(name,detail)
            local box=row(t,68)
            label(box,name,offset(15,9),dim(1,-30,0,22),14,"text",true)
            local copy=label(box,detail,offset(15,33),dim(1,-30,0,24),13,"sub")
            copy.TextWrapped=true
            copy.TextTruncate=Enum.TextTruncate.None
            local function fit(w)
                local h=Text:GetTextSize(copy.Text,copy.TextSize,regular,Vector2.new(math.max(110,w-50),10000)).Y+6
                copy.Size=dim(1,-30,0,h)
                box.Size=dim(1,-4,0,46+h)
            end
            table.insert(t.Resizers,fit)
            resize()
            return {
                Set=function(_,v) copy.Text=v resize() end,
                Visible=function(_,v) box.Visible=v end,
                Size=function(_,n) copy.TextSize=n resize() end,
            }
        end
        function t:Button(name,callback)
            return button(t.Page,name,offset(0,0),dim(1,-4,0,44),"field","text",callback)
        end
        function t:Toggle(id,name,default,callback)
            local box=row(t,54)
            title(box,name,84)
            local c
            local track=button(box,"",dim(1,-62,.5,-13),offset(46,26),gold,ink,function() c:Set(not c.value) end)
            round(track,14)
            local knob=block(track,offset(4,4),offset(18,18),ink,10)
            c=register(id,default,function(v) return type(v)=="boolean" end,function(v)
                tween(track,{BackgroundColor3=v and gold or rgb(themes[theme].line)},.2)
                tween(knob,{Position=offset(v and 24 or 4,4),BackgroundColor3=v and ink or white},.26)
            end,callback)
            return c
        end
        function t:Slider(id,name,lo,hi,default,callback)
            assert(hi>lo and lo%1==0 and hi%1==0)
            local box=row(t,76)
            label(box,name,offset(16,7),dim(1,-100,0,27),14,"text",true)
            local number=label(box,"",dim(1,-86,0,7),offset(70,27),14,"accent",true,Enum.TextXAlignment.Right)
            local line=block(box,offset(20,50),dim(1,-40,0,6),"field",4)
            local fill=block(line,offset(0,0),full,gold,4)
            block(fill,dim(1,-8,.5,-8),offset(16,16),gold,9,true)
            local hit=make("TextButton",box,{BackgroundTransparency=1,Text="",Position=offset(4,32),Size=dim(1,-8,0,42)})
            local c=register(id,default,function(v) return type(v)=="number" and v>=lo and v<=hi and v%1==0 end,function(v)
                number.Text=tostring(v)
                fill.Size=dim((v-lo)/(hi-lo),0,1,0)
            end,callback)
            hit.InputBegan:Connect(function(i)
                if i.UserInputType~=Enum.UserInputType.Touch and i.UserInputType~=Enum.UserInputType.MouseButton1 then return end
                local function update(x)
                    local a=math.clamp((x-line.AbsolutePosition.X)/math.max(1,line.AbsoluteSize.X),0,1)
                    local n=math.round(lo+a*(hi-lo))
                    if n~=c.value then c:Set(n) end
                end
                drag={input=i,update=update}
                update(i.Position.X)
            end)
            return c
        end
        function t:Choice(id,name,choices,default,callback)
            local box=row(t,58)
            title(box,name,157)
            local c
            local b=button(box,"",dim(1,-145,0,10),offset(132,38),"field","text",function()
                c:Set(choices[table.find(choices,c.value)%#choices+1])
            end)
            c=register(id,default,function(v) return table.find(choices,v)~=nil end,function(v) b.Text=v.."   ›" end,callback)
            return c
        end
        if first then selectTab(t) else b.BackgroundTransparency=1 t.Dot.BackgroundTransparency=1 end
        resize()
        return t
    end
    on(UIS.InputChanged,function(i)
        if drag and (i==drag.input or (i.UserInputType==Enum.UserInputType.MouseMovement and drag.input.UserInputType==Enum.UserInputType.MouseButton1)) then
            drag.update(i.Position.X)
        end
    end)
    on(UIS.InputEnded,function(i) if drag and drag.input==i then drag=nil end end)
    local home=hub:Tab("Sincerity","home",0)
    function hub:Home() home:Select() nav.CanvasPosition=Vector2.zero end
    local hero=row(home,144)
    hero.ClipsDescendants=true
    local wash=block(hero,offset(0,0),full,"wash",13)
    local fade=gradient(wash,white,white,14)
    fade.Transparency=NumberSequence.new(.05,.85)
    local watermark=mark(hero,dim(1,-159,.5,-104),211)
    watermark.ImageTransparency=.71
    watermark.Rotation=13
    local avatarFrame=block(hero,offset(18,34),offset(74,74),gold,38)
    local avatar=round(make("ImageLabel",avatarFrame,{Size=offset(68,68),Position=offset(3,3),Image="rbxthumb://type=AvatarHeadShot&id="..player.UserId.."&w=150&h=150",BackgroundColor3=ink}),35)
    block(avatarFrame,offset(57,57),offset(14,14),rgb("54BE85"),8,true)
    label(hero,"WELCOME BACK",offset(108,30),dim(1,-119,0,18),11,"accent",true)
    label(hero,player.DisplayName,offset(107,51),dim(1,-118,0,32),22,"text",true)
    label(hero,"@"..player.Name,offset(108,86),dim(1,-119,0,21),14,"sub")
    home:Section("Your account")
    local stats=layer(home.Page,offset(0,0),dim(1,-4,0,77))
    for i,data in ipairs({{"Account age",player.AccountAge.." days"},{"User ID",tostring(player.UserId)}}) do
        local card=block(stats,dim((i-1)*.5,(i-1)*5,0,0),dim(.5,-5,1,0),"card",13,true)
        label(card,data[1],offset(13,12),dim(1,-22,0,18),12,"sub")
        label(card,data[2],offset(13,34),dim(1,-22,0,26),15,"text",true)
    end
    home:Section("Community")
    local community=row(home,59)
    icon(community,"more",offset(15,20),"accent")
    label(community,"Socials",offset(46,0),dim(1,-160,1,0),14,"text",true)
    label(community,"Coming soon",dim(1,-119,0,0),offset(104,59),12,"sub",false,Enum.TextXAlignment.Right)
    local settings=hub:Tab("Settings","settings",10001)
    settings:Section("Appearance")
    local swatches=layer(settings.Page,offset(0,0),dim(1,-4,0,91))
    local edges={}
    function hub:SetTheme(name)
        assert(themes[name],"Unknown theme")
        theme=name
        for _,r in ipairs(colors) do tween(r[1],{[r[2]]=rgb(themes[name][r[3]])},.32,Enum.EasingStyle.Sine) end
        for k,stroke in pairs(edges) do tween(stroke,{Transparency=k==name and 0 or 1}) end
        for _,c in pairs(controls) do c.draw(c.value) end
    end
    for i,name in ipairs({"Halo","Noir"}) do
        local palette=themes[name]
        local b=button(swatches,"",dim((i-1)*.5,(i-1)*5,0,1),dim(.5,-5,1,-3),rgb(palette.card),ink,function() hub:SetTheme(name) end)
        edges[name]=make("UIStroke",b,{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=gold,Thickness=2,Transparency=name==theme and 0 or 1})
        label(b,name,offset(14,8),dim(1,-26,0,30),15,rgb(palette.text),true)
        for j,col in ipairs({gold,rgb(palette.wash),rgb(palette.text)}) do
            block(b,offset(14+(j-1)*27,48),offset(21,21),col,11)
        end
    end
    settings:Section("Controls")
    local keyRow=row(settings,60)
    title(keyRow,"Menu key",150)
    keyButton=button(keyRow,key.Name,dim(1,-133,0,10),offset(120,40),"field","text",function()
        binding=true
        keyButton.Text="Press a key"
    end)
    local function setKey(k)
        binding=false
        key=k
        keyButton.Text=k.Name
        shortcut.Text=k.Name
    end
    on(UIS.InputBegan,function(i,processed)
        if starting or UIS:GetFocusedTextBox() or i.UserInputType~=Enum.UserInputType.Keyboard then return end
        if binding then
            if i.KeyCode==Enum.KeyCode.Escape then setKey(key)
            elseif not processed and i.KeyCode~=Enum.KeyCode.Unknown then setKey(i.KeyCode) end
        elseif not processed and i.KeyCode==key then hub:Toggle() end
    end)
    settings:Toggle("hub.metrics","Show FPS and ping",true,function(v)
        if not alive then return end
        fps.Visible=v
        ping.Visible=v
        divider.Visible=v
        tween(pill,{Size=offset(v and 191 or 45,33)})
    end)
    settings:Text("Minimize or close","Tap the top badge to reopen the menu. Close (×) ends this session.")
    local function snapshot()
        local values={}
        for id,c in pairs(controls) do values[id]=c.value end
        return {version=1,theme=theme,key=key.Name,values=values}
    end
    function hub:Export() return Http:JSONEncode(snapshot()) end
    function hub:Import(str)
        if type(str)~="string" or #str>16000 then return false end
        local ok,data,k=pcall(function()
            local d=Http:JSONDecode(str)
            assert(type(d)=="table" and d.version==1 and themes[d.theme] and type(d.values)=="table")
            local code=Enum.KeyCode[d.key]
            assert(typeof(code)=="EnumItem" and code~=Enum.KeyCode.Unknown and code~=Enum.KeyCode.Escape and code.Value>0 and code.Value<1000)
            for id,value in pairs(d.values) do
                if controls[id] then assert(controls[id].validate(value)) end
            end
            return d,code
        end)
        if not ok then return false end
        setKey(k)
        hub:SetTheme(data.theme)
        for id,value in pairs(data.values) do
            if controls[id] then controls[id]:Set(value) end
        end
        return true
    end
    local config=hub:Tab("Configs","star",10000)
    local bridge=Shared:FindFirstChild("SincerityProfiles")
    local namespace=options.Id or "Default"
    assert(namespace:match("^[%w_%-]+$") and #namespace<=24,"Invalid Id")
    local busy=false
    config:Section("Profiles")
    local function operate(i,save,status)
        if busy then return end
        busy=true
        local value=save and hub:Export() or slots[i]
        if bridge then
            status.Text=save and "Saving…" or "Loading…"
            local ok,result=pcall(function() return bridge:InvokeServer(namespace,i,save and value or nil) end)
            if not alive then return end
            busy=false
            if not ok or result==false then status.Text="Try again" return end
            if not save then value=result end
        end
        busy=false
        if save then slots[i]=value status.Text=bridge and "Saved" or "In memory"
        elseif not value then status.Text="Empty"
        else status.Text=hub:Import(value) and "Loaded" or "Invalid" end
    end
    for i=1,3 do
        local box=row(config,63)
        label(box,"Slot 0"..i,offset(13,9),dim(1,-167,0,22),14,"text",true)
        local status=label(box,bridge and "Cloud" or "Session",offset(13,32),dim(1,-161,0,18),11,"sub")
        button(box,"Save",dim(1,-147,0,13),offset(64,37),gold,ink,function() operate(i,true,status) end)
        button(box,"Load",dim(1,-76,0,13),offset(64,37),"field","text",function() operate(i,false,status) end)
    end
    local feedback=config:Section("Transfer")
    local field=round(make("TextBox",config.Page,{Text="",PlaceholderText="Paste a profile here",ClearTextOnFocus=false,
        Size=dim(1,-4,0,44),Font=regular,TextSize=13,ClipsDescendants=true,BorderSizePixel=0}),10)
    paint(field,"BackgroundColor3","field")
    paint(field,"TextColor3","text")
    paint(field,"PlaceholderColor3","sub")
    local actions=layer(config.Page,offset(0,0),dim(1,-4,0,42))
    button(actions,"Export",offset(0,0),dim(.5,-4,1,0),"field","text",function()
        field.Text=hub:Export()
        field:CaptureFocus()
        field.CursorPosition=#field.Text+1
        field.SelectionStart=1
        feedback.Text="Copy selected text"
    end)
    button(actions,"Import",dim(.5,4,0,0),dim(.5,-4,1,0),gold,ink,function()
        feedback.Text=hub:Import(field.Text) and "Profile applied" or "Invalid profile"
    end)
    local frames,elapsed=0,0
    on(RS.RenderStepped,function(dt)
        if not fps.Visible then return end
        frames=frames+1
        elapsed=elapsed+dt
        if elapsed>=1 then
            fps.Text=math.round(frames/elapsed).." FPS"
            local ok,n=pcall(player.GetNetworkPing,player)
            ping.Text=ok and (math.round(n*1000).." ms") or "— ms"
            frames,elapsed=0,0
        end
    end)
    local splash=make("ScreenGui",gui,{Name="SincerityIntro",ResetOnSpawn=false,DisplayOrder=76,IgnoreGuiInset=true,
        ScreenInsets=Enum.ScreenInsets.None,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
    table.insert(links,{Disconnect=function() splash:Destroy() end})
    local curtain=block(splash,offset(0,0),full,rgb("110F0C"))
    gradient(curtain,white,rgb("AA9881"),65)
    local stage=layer(curtain,dim(.5,0,.5,0),offset(460,184))
    stage.AnchorPoint=center
    local introScale=make("UIScale",stage)
    local function fitIntro() introScale.Scale=math.clamp(curtain.AbsoluteSize.X/475,.5,1.18) end
    curtain:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitIntro)
    fitIntro()
    local wing=mark(stage,offset(230,66),88)
    wing.AnchorPoint=center
    wing.ImageTransparency=1
    wing.Rotation=-13
    local wingScale=make("UIScale",wing,{Scale=.64})
    local word="Sincerity Hub"
    local width=Text:GetTextSize(word,44,bold,Vector2.new(900,100)).X
    local letters={}
    for i=1,#word do
        local ch=word:sub(i,i)
        if ch~=" " then
            local edge=Text:GetTextSize(word:sub(1,i),44,bold,Vector2.new(900,100)).X
            local cw=Text:GetTextSize(ch,44,bold,Vector2.new(100,100)).X
            local x=math.round((460-width)/2+edge-cw/2)
            local glyph=label(stage,ch,offset(x,158),offset(cw+14,64),44,i<10 and rgb("FFF5DB") or rgb("FFD789"),true,mid)
            glyph.AnchorPoint=center
            glyph.TextTransparency=1
            glyph.Rotation=5
            table.insert(letters,{glyph,x})
        end
    end
    task.defer(function()
        if not alive then return end
        tween(wingScale,{Scale=1},.88)
        tween(wing,{Rotation=0,Position=offset(230,53),ImageTransparency=0},.82)
        task.wait(.18)
        for _,pair in ipairs(letters) do
            if not alive then return end
            tween(pair[1],{TextTransparency=0,Position=offset(pair[2],134),Rotation=0},.58)
            task.wait(.049)
        end
        task.wait(.78)
        if not alive then return end
        tween(wing,{ImageTransparency=1,Position=offset(230,36)},.42,Enum.EasingStyle.Sine)
        for _,pair in ipairs(letters) do tween(pair[1],{TextTransparency=1,Position=offset(pair[2],121)},.38,Enum.EasingStyle.Sine) end
        task.wait(.23)
        if not alive then return end
        tween(curtain,{BackgroundTransparency=1},.44,Enum.EasingStyle.Sine)
        starting=false
        pill.Visible=true
        resize()
        pill.Position=dim(.5,0,0,-36)
        tween(pill,{Position=dim(.5,0,0,screen.AbsoluteSize.X<680 and 46 or 6)},.54)
        hub:Open()
        task.wait(.48)
        splash:Destroy()
    end)
    return hub
end
return Hub

]==], "Sincerity"))()
local hub = Sincerity.new({Id="Playground", Theme="Halo"})
local demo = hub:Tab("Playground","star")
demo:Section("Preview")
local status = demo:Text("Your signature","Golden hour")
local function update(value)
    status:Set("Signature · " .. tostring(value))
end
demo:Choice("signature","Signature",{"Golden hour","Honey","Vanilla"},"Golden hour",update)
demo:Toggle("show","Show preview",true,function(enabled)
    status:Visible(enabled)
end)
demo:Slider("size","Text size",12,22,14,function(size)
    status:Size(size)
end)
demo:Button("Back to Sincerity",function() hub:Home() end)
