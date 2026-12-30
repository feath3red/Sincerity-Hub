-- Sincerity Hub | made by rayware
local masks = {}
local aliases = {settings="gear", profile="user", target="aim", sword="swd"}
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
    Halo = {flurry="E6AD4A",ember="F0AD78",orbit="B67020",winterGlow="FFCC60",distant="EAC885",snowbank="FFFFFF",flake="FFFFFF", bg="FFF7DF", rail="FFF0C3", card="FFFCF2", line="E7D7AB", text="2E2412", sub="75633D", accent="93600A", field="F7EAC8", wash="FFE29D"},
    Noir = {flurry="FFD274",ember="80353D",orbit="FFD591",winterGlow="995721",distant="584050",snowbank="87645C",flake="FFF3D9", bg="110F20", rail="100E19", card="29202C", line="675053", text="FFF7E6", sub="E1CFC8", accent="FFDC8A", field="43313A", wash="764321"},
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
local function tween(obj,props,t,style,direction)
    local anim=TS:Create(obj,TweenInfo.new(t or .24,style or Enum.EasingStyle.Quint,direction or Enum.EasingDirection.Out),props)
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
    local function gild(obj,angle)
        local k=ColorSequenceKeypoint.new
        return make("UIGradient",obj,{Rotation=angle or 12,Color=ColorSequence.new({
            k(0,rgb("FFF0AC")),k(.32,rgb("FFCB51")),k(.74,rgb("F1A625")),k(1,rgb("FFD974"))
        })})
    end
    local function block(parent,pos,size,color,r,outline)
        local obj=layer(parent,pos,size)
        obj.BackgroundTransparency=0
        paint(obj,"BackgroundColor3",color)
        if r then round(obj,r) end
        if outline then
            local edge=paint(make("UIStroke",obj,{Thickness=1}),"Color","line")
            if color=="card" or color=="rail" then
                gradient(obj,white,rgb("E2D6ED"),32).Transparency=NumberSequence.new(.01,.17)
                gradient(edge,white,rgb("EFBB83"),35).Transparency=NumberSequence.new(0,.52)
            end
        end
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
        local hover,pressed=false,nil
        local function settle()
            tween(sc,{Scale=hover and .988 or 1},.2,Enum.EasingStyle.Cubic)
        end
        b.MouseEnter:Connect(function()
            hover=true
            if not pressed then settle() end
        end)
        b.MouseLeave:Connect(function()
            hover=false
            pressed=nil
            settle()
        end)
        b.InputBegan:Connect(function(i)
            if pressed then return end
            if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
                pressed=i
                tween(sc,{Scale=.966},.105,Enum.EasingStyle.Quad)
            end
        end)
        b.InputEnded:Connect(function(i)
            if i~=pressed then return end
            pressed=nil
            if i.UserInputType==Enum.UserInputType.Touch then hover=false end
            settle()
        end)
        b.Activated:Connect(fn)
        return b
    end
    local function mark(parent,pos,n)
        return make("ImageLabel",parent,{BackgroundTransparency=1,Position=pos,Size=offset(n,n),Image=logo,ScaleType=Enum.ScaleType.Fit})
    end
    local function icon(parent,name,pos,color)
        name=aliases[name] or name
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
        local fallback={discord="D",telegram="T",youtube="▶",gear="⚙",star="☆",home="⌂",moon="☾",more="•••",user="◎",aim="⊙",eye="◉",swd="⚔"}
        return label(parent,fallback[name] or "•",pos,offset(20,20),17,color,true,mid)
    end
    local pill=button(screen,"",dim(.5,0,0,6),offset(191,33),ink,white,function() hub:Toggle() end)
    pill.AnchorPoint=Vector2.new(.5,0)
    pill.Visible=false
    pill.BackgroundTransparency=.06
    make("UIStroke",pill,{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=gold,Transparency=.62})
    local pillMark=mark(pill,offset(11,5),23)
    local fps=label(pill,"— FPS",offset(38,0),offset(68,33),12,gold,true,mid)
    local divider=block(pill,offset(110,9),offset(1,15),rgb("65553D"))
    local ping=label(pill,"— ms",offset(114,0),offset(68,33),12,white,true,mid)
    local shell=layer(screen,dim(.5,0,.5,19),offset(800,490))
    shell.AnchorPoint=center
    shell.Visible=false
    local scale=make("UIScale",shell)
    local panel=round(make("CanvasGroup",shell,{Size=full,BorderSizePixel=0,GroupTransparency=1}),21)
    paint(panel,"BackgroundColor3","bg")
    local rim=make("UIStroke",panel,{Thickness=1.4,Transparency=.28})
    gild(rim,24)
    -- The cap lives outside the panel's clipping rectangle.
    local hat=make("CanvasGroup",shell,{Name="WinterCap",Size=offset(140,106),
        BackgroundTransparency=1,GroupTransparency=1,BorderSizePixel=0,ZIndex=4})
    local hatScale=make("UIScale",hat)
    local function wool(x,y,w,h,r,angle,col,alpha)
        local p=block(hat,offset(x,y),offset(w,h),rgb(col),r)
        p.AnchorPoint=center
        p.Rotation=angle
        p.BackgroundTransparency=alpha or 0
        return p
    end
    -- Folded red crown, satin highlights and a shaded underside.
    wool(40,42,27,64,14,39,"941633")
    wool(44,34,32,55,16,50,"CE1E3D")
    wool(69,39,66,52,25,18,"BE1A35")
    wool(80,48,67,48,18,23,"BE1A35")
    wool(76,46,57,58,18,-16,"E52C40")
    wool(67,36,55,44,21,19,"E52C40")
    wool(51,25,29,8,4,-28,"FF7464",.45)
    wool(54,48,8,31,4,-5,"AB1832",.45)
    wool(94,35,7,30,4,-36,"FF786A",.5)
    wool(82,60,78,13,6,-17,"951633",.5)
    -- Rounded shearling cuff and pom-pom.
    wool(84,74,96,23,12,-16,"421A10",.76)
    wool(83,70,97,24,12,-16,"D9BCA0")
    wool(82,67,97,23,12,-16,"FFF0D7")
    for j=0,7 do
        wool(44+10.7*j,74-3.06*j,19,17+(j%3),10,-16,"FFFAEE")
    end
    wool(19,66,32,32,16,0,"DFBFA6")
    wool(18,63,32,31,16,0,"FFF1DA")
    for j=0,6 do
        local a=j*math.pi*2/7
        wool(18+math.cos(a)*10,61+math.sin(a)*10,13,13,7,0,"FFFAEE")
    end
    wool(18,61,23,23,12,0,"FFFAEE")
    local winter=layer(panel,offset(0,0),full)
    winter.Name="Snowfall"
    winter.ZIndex=0
    -- Two washes share the existing snowfall animation clock.
    local dusk=block(winter,offset(0,0),full,"ember")
    gradient(dusk,white,white,52).Transparency=NumberSequence.new(1,.17)
    local glow=block(winter,dim(-.36,0,0,0),dim(1.7,0,1,0),"winterGlow")
    local gleam=gradient(glow,white,white,-32)
    gleam.Transparency=NumberSequence.new(1,.19)
    local sky=layer(winter,dim(.91,0,.91,0),offset(1,1))
    sky.Name="Solstice"
    local rings={}
    for i=1,3 do
        local ring=round(layer(sky,offset(0,0),offset(1,1)),999)
        ring.AnchorPoint=center
        local arc=paint(make("UIStroke",ring,{Thickness=1.2,Transparency=.36+i*.1}),"Color","orbit")
        gradient(arc,white,white,-24).Transparency=NumberSequence.new(.78,0)
        rings[i]=ring
    end
    local banks={}
    local function bank(color,peaks)
        local group=layer(winter,offset(0,0),full)
        local shapes={}
        for i,p in ipairs(peaks) do
            local shape=block(group,dim(p[1],0,1,0),offset(1,1),color,999)
            shape.AnchorPoint=Vector2.new(.5,0)
            shapes[i]=shape
        end
        table.insert(banks,{layer=group,peaks=peaks,shapes=shapes})
    end
    bank("distant",{{.02,68},{.34,42},{.68,71},{1.03,50}})
    bank("snowbank",{{-.05,43},{.25,56},{.59,32},{.91,59}})
    local flakes={}
    local seed=317
    local function random()
        seed=(seed*16807)%2147483647
        return seed/2147483647
    end
    -- Paired tiles move as one, wrapping without respawning any dots.
    for i=1,6 do
        local group=layer(winter,offset(0,0),full)
        local count=18
        for j=1,count do
            local x=(j-1+random())/count
            local y=random()
            local d=math.floor(2.6+i*.43+random()*1.7)
            local alpha=.45-.061*i+random()*.15
            for k=0,1 do
                local dot=block(group,dim(x,0,y-k,0),offset(d,d),j%4==0 and "flurry" or "flake",5)
                dot.BackgroundTransparency=alpha
            end
        end
        flakes[i]={layer=group,phase=random(),speed=22+6*i}
    end
    local elapsedSnow,phase,snowHeight=0,0,530
    local function fitWinter(w,h)
        snowHeight=h
        for i,ring in ipairs(rings) do
            local d=math.round(math.min(h,w*.84)*(.37+i*.39))
            ring.Size=offset(d,d)
        end
        local ratio=math.clamp(math.min((screen.AbsoluteSize.X-w+36)/121,
            (screen.AbsoluteSize.Y-h+30)/138),.43,1)
        hatScale.Scale=ratio
        local margin=math.max(0,(screen.AbsoluteSize.X-w)*.5-2)
        hat.Position=offset(-math.min(49*ratio,margin),-69*ratio)
        for _,b in ipairs(banks) do
            for i,peak in ipairs(b.peaks) do
                local diameter=math.ceil(w*.52+92)
                local shape=b.shapes[i]
                shape.Size=offset(diameter,diameter)
                shape.Position=dim(peak[1],0,1,-math.round(peak[2]*math.min(1,h/480)))
            end
        end
        local layers=math.clamp(math.ceil(w*h/69000),3,6)
        for i,f in ipairs(flakes) do f.layer.Visible=i>6-layers end
    end
    local function animateSnow(dt)
        if not shell.Visible then return end
        elapsedSnow=elapsedSnow+dt
        if elapsedSnow<1/60-.001 then return end
        phase=phase+math.min(.1,elapsedSnow)
        elapsedSnow=0
        for i,f in ipairs(flakes) do
            if f.layer.Visible then
                local drift=math.sin(phase*.55+i*2.7)*11+math.sin(phase*.9+i)*4
                f.layer.Position=dim(0,drift,(f.phase+phase*f.speed/snowHeight)%1,0)
            end
        end
        glow.Position=dim(-.36+.23*math.sin(phase*.32),0,0,0)
        sky.Position=dim(.91,math.sin(phase*.24)*15,.91,math.cos(phase*.28)*10)
        for i,b in ipairs(banks) do
            b.layer.Position=offset(math.sin(phase*.26+i*3)*11,0)
        end
    end
    local header=layer(panel,offset(0,0),dim(1,0,0,62))
    local horizon=layer(header,dim(.5,0,1,-4),dim(.94,0,0,1))
    horizon.AnchorPoint=center
    horizon.BackgroundTransparency=.45
    horizon.BackgroundColor3=white
    local glint=gild(horizon,0)
    local nk=NumberSequenceKeypoint.new
    glint.Transparency=NumberSequence.new({nk(0,1),nk(.25,.15),nk(.75,.35),nk(1,1)})
    local badge=block(header,offset(16,12),offset(38,38),ink,12)
    mark(badge,offset(5,4),28)
    label(header,options.Title or "Sincerity Hub",offset(64,12),dim(1,-162,0,22),18,"text",true)
    label(header,"made by rayware",offset(65,34),offset(155,16),11,"sub")
    button(header,"−",dim(1,-91,0,14),offset(34,34),"field","text",function() hub:Minimize() end).TextSize=21
    button(header,"×",dim(1,-50,0,14),offset(34,34),"field","text",function()
        hub:Dialog({
            Title="Close Sincerity Hub?",
            Content="Are you sure you want to close the menu? You'll need to run the script again to reopen it.",
            ConfirmText="Close",
            Callback=function(confirmed)
                if confirmed and alive then hub:Close() end
            end,
        })
    end).TextSize=21
    local rail=block(panel,offset(12,63),offset(178,400),"rail",15,true)
    rail.BackgroundTransparency=.12
    local function scroll(parent)
        return make("ScrollingFrame",parent,{CanvasSize=offset(0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,
            BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=gold,
            ScrollingDirection=Enum.ScrollingDirection.Y,Size=full})
    end
    local nav=scroll(rail)
    local navList=list(nav,7)
    pad(nav,8)
    local body=make("CanvasGroup",panel,{BackgroundTransparency=1,BorderSizePixel=0,
        Position=offset(204,63),Size=dim(1,-214,1,-75)})
    body.ClipsDescendants=true
    local shortcut=label(rail,"RightShift",dim(0,0,1,-42),dim(1,0,0,40),12,"sub",true,mid)
    local compact=false
    local anchorX,anchorY=.5,.5
    local left,right,upper,lower=0,0,0,0
    local function position()
        local x=left+(right-left)*anchorX
        local y=upper+(lower-upper)*anchorY
        -- Offsets from the viewport centre survive window animation.
        shell.Position=dim(.5,math.round(x),.5,math.round(y))
    end
    local grip=layer(header,offset(0,0),dim(1,-100,1,0))
    grip.Name="DragHandle"
    grip.Active=true
    grip.ZIndex=4
    grip.InputBegan:Connect(function(input)
        if not shown or drag then return end
        if input.UserInputType~=Enum.UserInputType.Touch and input.UserInputType~=Enum.UserInputType.MouseButton1 then return end
        local x,y=input.Position.X,input.Position.Y
        local ax,ay=anchorX,anchorY
        drag={input=input,window=true,update=function(px,py)
            if right>left then anchorX=math.clamp(ax+(px-x)/(right-left),0,1) end
            if lower>upper then anchorY=math.clamp(ay+(py-y)/(lower-upper),0,1) end
            position()
        end}
    end)
    local previousSize
    local function resize()
        local size=screen.AbsoluteSize
        if size.X<1 or size.Y<1 then return end
        local width,height=math.max(280,math.min(768,(size.X-54)*.95)), math.max(205,math.min(480,(size.Y-62)*.95))
        local top=size.X<680 and 46 or 6
        if top>6 then height=math.max(205,height-60) end
        pill.Position=dim(.5,0,0,top)

        compact=width<620 or height<365
        shell.Size=offset(width,height)
        fitWinter(width,height)
        local dx,dy=(size.X-width)/2,(size.Y-height)/2
        left=-dx+math.max(4,-hat.Position.X.Offset+2)
        right=math.max(left,dx-4)
        upper=-dy+math.max(top+38,-hat.Position.Y.Offset+2)
        lower=math.max(upper,dy-5)
        if size~=previousSize then drag=nil previousSize=size end
        position()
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
    local function row(t,h)
        local box=block(t.Page,offset(0,0),dim(1,-4,0,h),"card",13,true)
        box.BackgroundTransparency=.19
        return box
    end
    local function title(box,name,right)
        return label(box,name,offset(15,0),dim(1,-right,1,0),14,"text",true)
    end
    local pending={}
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
        local saved=pending[id]
        pending[id]=nil
        if saved~=nil and validate(saved) then c:Set(saved) else draw(initial) end
        return c
    end
    local shortcuts={}
    local capture
    local function cancelCapture()
        if capture then capture.draw(capture:Get()) capture=nil end
    end
    local function validKey(v)
        if type(v)~="string" then return false end
        local ok,k=pcall(function() return Enum.KeyCode[v] end)
        return ok and k~=nil and k~=Enum.KeyCode.Unknown and k~=Enum.KeyCode.Escape and k.Value>0 and k.Value<1000
    end
    function hub:GetControl(id) return controls[id] end
    function hub:CreateTab(name,symbol)
        if type(name)=="table" then return self:Tab(name.Name,name.Icon,name.Order) end
        return self:Tab(name,symbol)
    end
    local function attach(t,path)
        local function id(o) return o.Id or (path.."/"..o.Name) end
        function t:CreateSection(name)
            if type(name)=="table" then name=name.Name end
            local group=layer(self.Page,offset(0,0),dim(1,0,0,0))
            group.AutomaticSize=Enum.AutomaticSize.Y
            list(group,9)
            local section=setmetatable({Page=group},{__index=self})
            section:Section(name)
            attach(section,path.."/"..name)
            return section
        end
        function t:CreateParagraph(o) return self:Text(o.Name or o.Title,o.Text or o.Content or "") end
        function t:CreateButton(o) return self:Button(o.Name,o.Callback) end
        function t:CreateToggle(o) return self:Toggle(id(o),o.Name,o.Default or false,o.Callback) end
        function t:CreateSlider(o)
            local lo,hi=o.Min or 0,o.Max or 100
            return self:Slider(id(o),o.Name,lo,hi,o.Default or lo,o.Callback)
        end
        function t:CreateDropdown(o)
            local values=o.Options
            assert(type(values)=="table" and #values>0,"Options required")
            local box=row(self,56)
            box.ClipsDescendants=true
            title(box,o.Name,157).Size=dim(1,-157,0,56)
            local open=false
            local choices=scroll(box)
            choices.Position=offset(8,56)
            choices.Size=dim(1,-16,0,math.min(4,#values)*41)
            list(choices,4)
            local function expand(v)
                open=v
                tween(box,{Size=dim(1,-4,0,v and 64+math.min(4,#values)*41 or 56)},.3,Enum.EasingStyle.Cubic)
            end
            local picker=button(box,"",dim(1,-144,0,9),offset(132,38),"field","text",function() expand(not open) end)
            local c=register(id(o),o.Default or values[1],function(v)
                return type(v)=="string" and table.find(values,v)~=nil
            end,function(v) picker.Text=v.."   ▾" end,o.Callback)
            for _,v in ipairs(values) do
                button(choices,v,offset(0,0),dim(1,-6,0,37),"field","text",function()
                    c:Set(v)
                    expand(false)
                end)
            end
            return c
        end
        function t:CreateInput(o)
            local box=row(self,86)
            title(box,o.Name,30).Size=dim(1,-30,0,36)
            local input=round(make("TextBox",box,{Size=dim(1,-24,0,38),Position=offset(12,36),Text="",
                PlaceholderText=o.Placeholder or "",Font=regular,TextSize=14,ClearTextOnFocus=false,BorderSizePixel=0}),9)
            paint(input,"BackgroundColor3","field")
            paint(input,"TextColor3","text")
            paint(input,"PlaceholderColor3","sub")
            local c=register(id(o),o.Default or "",function(v) return type(v)=="string" and #v<=math.min(256,o.MaxLength or 256) end,
                function(v) input.Text=v end,o.Callback)
            input.FocusLost:Connect(function()
                if c.validate(input.Text) then c:Set(input.Text) else input.Text=c:Get() end
            end)
            return c
        end
        function t:CreateKeybind(o)
            local box=row(self,56)
            title(box,o.Name,152)
            local c
            local pick=button(box,"",dim(1,-135,0,9),offset(122,38),"field","text",function()
                cancelCapture()
                capture=c
                c.prompt()
            end)
            c=register(id(o),o.Default or "F2",validKey,function(v) pick.Text=v end,o.OnChanged)
            c.prompt=function() pick.Text="Press a key" end
            table.insert(shortcuts,{control=c,action=o.Callback})
            return c
        end
        function t:CreateColorPicker(o)
            local box=row(self,56)
            box.ClipsDescendants=true
            title(box,o.Name,145).Size=dim(1,-145,0,56)
            local open=false
            local swatch=button(box,"",dim(1,-129,0,10),offset(116,36),gold,ink,function()
                open=not open
                tween(box,{Size=dim(1,-4,0,open and 193 or 56)},.31,Enum.EasingStyle.Cubic)
            end)
            local bars,bytes={},{}
            local c
            for i,ch in ipairs({"R","G","B"}) do
                local y=58+(i-1)*43
                label(box,ch,offset(16,y),offset(20,36),13,"sub",true)
                local track=block(box,offset(44,y+15),dim(1,-69,0,6),"field",3)
                local fill=block(track,offset(0,0),full,({rgb("F56A61"),rgb("51BF83"),rgb("659CFF")})[i],3)
                block(fill,dim(1,-8,.5,-8),offset(16,16),white,9,true)
                bars[i]=fill
                local hit=make("TextButton",box,{Text="",BackgroundTransparency=1,Position=offset(34,y),Size=dim(1,-46,0,36)})
                hit.InputBegan:Connect(function(input)
                    if input.UserInputType~=Enum.UserInputType.Touch and input.UserInputType~=Enum.UserInputType.MouseButton1 then return end
                    local function update(x)
                        local v=math.round(math.clamp((x-track.AbsolutePosition.X)/math.max(1,track.AbsoluteSize.X),0,1)*255)
                        if bytes[i]==v then return end
                        bytes[i]=v
                        c:Set(string.format("#%02X%02X%02X",bytes[1],bytes[2],bytes[3]))
                    end
                    drag={input=input,update=update}
                    update(input.Position.X)
                end)
            end
            c=register(id(o),o.Default or "#FFCE60",function(v)
                return type(v)=="string" and v:match("^#%x%x%x%x%x%x$")~=nil
            end,function(v)
                for i=1,3 do
                    bytes[i]=tonumber(v:sub(2*i,2*i+1),16)
                    bars[i].Size=dim(bytes[i]/255,0,1,0)
                end
                swatch.BackgroundColor3=rgb(v:sub(2))
                swatch.TextColor3=(bytes[1]*.299+bytes[2]*.587+bytes[3]*.114>145) and ink or white
                swatch.Text=v
            end,o.Callback)
            return c
        end
    end
    -- Floating restore button for touch devices. Position is relative to the safe area.
    local setPocket
    if UIS.TouchEnabled and not UIS.KeyboardEnabled then
        local pocket=round(make("TextButton",screen,{Name="MobileRestore",Text="",Visible=false,
            AutoButtonColor=false,Size=offset(56,56),BackgroundColor3=ink,BorderSizePixel=0,ZIndex=5}),16)
        local edge=make("UIStroke",pocket,{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=2})
        gild(edge,55)
        mark(pocket,offset(8,8),40)
        local scaleIn=make("UIScale",pocket)
        local rx,ry=0,.45
        local finger,startX,startY,originX,originY,moved
        local function place(dx,dy)
            local size=screen.AbsoluteSize
            local w,h=math.max(1,size.X-84),math.max(1,size.Y-154)
            if dx then
                rx=math.clamp(originX+dx/w,0,1)
                ry=math.clamp(originY+dy/h,0,1)
            end
            pocket.Position=offset(14+math.round(rx*w),84+math.round(ry*h))
        end
        local function cancel() finger=nil end
        on(screen:GetPropertyChangedSignal("AbsoluteSize"),function() cancel() place() end)
        on(UIS.WindowFocusReleased,cancel)
        on(pocket.InputBegan,function(i)
            if finger or not pocket.Visible or i.UserInputType~=Enum.UserInputType.Touch then return end
            finger,startX,startY=i,i.Position.X,i.Position.Y
            originX,originY,moved=rx,ry,false
        end)
        local function track(i)
            local dx,dy=i.Position.X-startX,i.Position.Y-startY
            if moved or dx*dx+dy*dy>=64 then
                moved=true
                place(dx,dy)
            end
        end
        on(UIS.InputChanged,function(i) if i==finger then track(i) end end)
        on(UIS.InputEnded,function(i)
            if i~=finger then return end
            cancel()
            if i.UserInputState==Enum.UserInputState.Cancel then return end
            track(i)
            if not moved and alive and pocket.Visible then hub:Open() end
        end)
        local requested=false
        local function portrait()
            local image
            local ok=pcall(function()
                local raw=game:HttpGet("https://raw.githubusercontent.com/feath3red/Sincerity-Hub/refs/heads/main/assets/mobile.b64")
                if not alive then return end
                local codec=game:GetService("EncodingService")
                local data=codec:Base64Decode(buffer.fromstring((raw:gsub("%s",""))))
                local format=Enum.CompressionAlgorithm.Zstd
                assert(codec:GetDecompressedBufferSize(data,format)==112*112*4)
                local pixels=codec:DecompressBuffer(data,format)
                local size=Vector2.new(112,112)
                image=game:GetService("AssetService"):CreateEditableImage({Size=size})
                image:WritePixelsBuffer(Vector2.zero,size,pixels)
                if not alive then return end
                local face=round(make("ImageLabel",pocket,{Name="Portrait",Size=full,
                    BackgroundTransparency=1,ImageTransparency=1,ImageContent=Content.fromObject(image)}),16)
                tween(face,{ImageTransparency=0},.2)
            end)
            if ok and alive then images._portrait=image
            elseif image then image:Destroy() end
        end
        setPocket=function(visible)
            cancel()
            pocket.Visible=visible
            if not visible then return end
            place()
            scaleIn.Scale=.86
            tween(scaleIn,{Scale=1},.22)
            if not requested then
                requested=true
                task.spawn(portrait)
            end
        end
    end
    local function motion(open)
        cancelCapture()
        if not alive or starting then return end
        serial=serial+1
        local id=serial
        shown=open
        if setPocket then setPocket(false) end
        binding=false
        drag=nil
        shortcut.Text=key.Name
        keyButton.Text=key.Name
        if not shell.Visible then
            scale.Scale=.962
            position()
        end
        shell.Visible=true
        local duration=open and .36 or .22
        local curve=open and Enum.EasingStyle.Cubic or Enum.EasingStyle.Sine
        local direction=open and Enum.EasingDirection.Out or Enum.EasingDirection.InOut
        tween(scale,{Scale=open and 1 or .962},duration,curve,direction)
        local fade={GroupTransparency=open and 0 or 1}
        tween(hat,fade,duration,curve,direction)
        local visibility=tween(panel,fade,duration,curve,direction)
        if not open then
            visibility.Completed:Once(function(state)
                if state~=Enum.PlaybackState.Completed or not alive or serial~=id then return end
                shell.Visible=false
                if setPocket and not starting then setPocket(true) end
            end)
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
    -- One shared fade surface; only the two affected nav buttons animate.
    local displayed,tabTicket=nil,0
    local function selectTab(t)
        cancelCapture()
        if active==t then return end
        if binding then binding=false keyButton.Text=key.Name end
        tabTicket=tabTicket+1
        local ticket=tabTicket
        local previous=active
        active=t
        drag=nil
        local function highlight(item,selected)
            local transparency=selected and 0 or (item==tabs[1] and .38 or 1)
            tween(item.NavButton,{BackgroundTransparency=transparency},.22,Enum.EasingStyle.Sine)
            tween(item.Dot,{BackgroundTransparency=selected and 0 or 1},.18,Enum.EasingStyle.Sine)
        end
        if previous then highlight(previous,false) end
        highlight(t,true)
        local direction=displayed and t.NavButton.LayoutOrder<displayed.NavButton.LayoutOrder and -1 or 1
        local function shift(distance)
            return compact and offset(distance*direction,0) or offset(0,distance*direction)
        end
        local function enter()
            if not alive or ticket~=tabTicket then return end
            if displayed~=t then
                if displayed then displayed.Page.Visible=false end
                displayed=t
                t.Page.Position=shown and shift(10) or offset(0,0)
                t.Page.Visible=true
            end
            tween(body,{GroupTransparency=0},.2,Enum.EasingStyle.Sine)
            tween(t.Page,{Position=offset(0,0)},.265,Enum.EasingStyle.Cubic)
        end
        if not displayed or displayed==t or not shown then
            enter()
        else
            tween(displayed.Page,{Position=shift(-6)},.105,Enum.EasingStyle.Sine)
            local exit=tween(body,{GroupTransparency=1},.105,Enum.EasingStyle.Sine)
            exit.Completed:Once(function(state)
                if state==Enum.PlaybackState.Completed then enter() end
            end)
        end
    end
    function hub:Tab(name,symbol,order)
        local t={Resizers={},Width=math.max(112,Text:GetTextSize(name,13,bold,Vector2.new(1000,40)).X+61)}
        local first=#tabs==0
        local b=button(nav,"",offset(0,0),offset(145,43),first and white or "field",ink,function() selectTab(t) end)
        b.LayoutOrder=order or #tabs
        t.NavButton=b
        if first then
            gild(b)
            make("UIStroke",b,{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Color=gold,Transparency=.28})
        else
            gradient(b,white,rgb("E4BD9B"),15)
        end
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
            return label(self.Page,text,offset(0,0),dim(1,-5,0,26),15,"accent",true)
        end
        function t:Text(name,detail)
            local box=row(self,68)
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
                Color=function(_,hex)
                    assert(hex:match("^#%x%x%x%x%x%x$"),"Expected #RRGGBB")
                    for i,r in ipairs(colors) do
                        if r[1]==copy then table.remove(colors,i) break end
                    end
                    copy.TextColor3=rgb(hex:sub(2))
                end,
                Size=function(_,n) copy.TextSize=n resize() end,
            }
        end
        function t:Button(name,callback)
            return button(self.Page,name,offset(0,0),dim(1,-4,0,44),"field","text",callback)
        end
        function t:Toggle(id,name,default,callback)
            local box=row(self,54)
            title(box,name,84)
            local c
            local track=button(box,"",dim(1,-62,.5,-13),offset(46,26),gold,ink,function() c:Set(not c.value) end)
            round(track,14)
            local knob=block(track,offset(4,4),offset(18,18),ink,10)
            c=register(id,default,function(v) return type(v)=="boolean" end,function(v)
                tween(track,{BackgroundColor3=v and gold or rgb(themes[theme].line)},.22,Enum.EasingStyle.Sine)
                tween(knob,{Position=offset(v and 24 or 4,4),BackgroundColor3=v and ink or white},.225,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut)
            end,callback)
            return c
        end
        function t:Slider(id,name,lo,hi,default,callback)
            assert(hi>lo and lo%1==0 and hi%1==0)
            local box=row(self,76)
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
            local box=row(self,58)
            title(box,name,157)
            local c
            local b=button(box,"",dim(1,-145,0,10),offset(132,38),"field","text",function()
                c:Set(choices[table.find(choices,c.value)%#choices+1])
            end)
            c=register(id,default,function(v) return table.find(choices,v)~=nil end,function(v) b.Text=v.."   ›" end,callback)
            return c
        end
        attach(t,name)
        if first then selectTab(t) else b.BackgroundTransparency=1 t.Dot.BackgroundTransparency=1 end
        resize()
        return t
    end
    on(UIS.InputChanged,function(i)
        if drag and (i==drag.input or (i.UserInputType==Enum.UserInputType.MouseMovement and drag.input.UserInputType==Enum.UserInputType.MouseButton1)) then
            drag.update(i.Position.X,i.Position.Y)
        end
    end)
    on(UIS.InputEnded,function(i) if drag and drag.input==i then drag=nil end end)
    on(UIS.WindowFocusReleased,function() drag=nil end)
    local toast=block(screen,dim(.5,0,1,100),offset(280,74),"card",14,true)
    toast.AnchorPoint=Vector2.new(.5,1)
    toast.Visible=false
    local toastTitle=label(toast,"",offset(14,9),offset(251,21),14,"accent",true)
    local toastBody=label(toast,"",offset(14,31),offset(251,35),13,"text")
    toastBody.TextWrapped=true
    local ticket=0
    function hub:Notify(o)
        ticket=ticket+1
        local id=ticket
        toastTitle.Text=o.Title or "Sincerity"
        toastBody.Text=o.Content or o.Text or ""
        toast.Visible=true
        tween(toast,{Position=dim(.5,0,1,-14)},.32)
        task.delay(o.Duration or 3,function()
            if not alive or id~=ticket then return end
            tween(toast,{Position=dim(.5,0,1,100)},.24)
            task.delay(.25,function() if alive and id==ticket then toast.Visible=false end end)
        end)
    end
    local shade=make("TextButton",panel,{Size=full,Text="",BackgroundColor3=ink,AutoButtonColor=false,
        BorderSizePixel=0,BackgroundTransparency=.35,Visible=false,ZIndex=10})
    local dialogFrame=make("CanvasGroup",shade,{BackgroundTransparency=1,BorderSizePixel=0,
        Size=offset(272,182),Position=dim(.5,0,.5,0),AnchorPoint=center,GroupTransparency=1})
    local modal=block(dialogFrame,offset(4,4),offset(264,174),"card",15,true)
    local heading=label(modal,"",offset(15,12),offset(234,26),16,"text",true)
    local message=label(modal,"",offset(15,41),offset(234,68),13,"sub")
    message.TextWrapped=true
    local dialogScale=make("UIScale",dialogFrame)
    local answer,dialogTicket,closing=nil,0,false
    local function dismiss(value)
        if closing or not shade.Visible then return end
        closing=true
        local ticket=dialogTicket
        local fn=answer
        answer=nil
        tween(dialogScale,{Scale=.95},.16,Enum.EasingStyle.Sine,Enum.EasingDirection.In)
        tween(dialogFrame,{GroupTransparency=1,Position=dim(.5,0,.5,12)},.16,Enum.EasingStyle.Sine,Enum.EasingDirection.In)
        local fade=tween(shade,{BackgroundTransparency=1},.16,Enum.EasingStyle.Sine)
        fade.Completed:Once(function(state)
            if alive and ticket==dialogTicket and state==Enum.PlaybackState.Completed then shade.Visible=false end
        end)
        if fn then task.spawn(fn,value) end
    end
    button(modal,"Cancel",offset(14,120),offset(113,40),"field","text",function() dismiss(false) end)
    local confirmButton=button(modal,"Confirm",offset(137,120),offset(113,40),gold,ink,function() dismiss(true) end)
    function hub:Dialog(o)
        cancelCapture()
        drag=nil
        confirmButton.Text=o.ConfirmText or "Confirm"
        heading.Text=o.Title or "Confirm"
        message.Text=o.Content or o.Text or ""
        dialogTicket=dialogTicket+1
        closing=false
        answer=o.Callback
        if not shade.Visible then
            shade.BackgroundTransparency=1
            dialogFrame.Position=dim(.5,0,.5,16)
            dialogScale.Scale=.94
        end
        shade.Visible=true
        tween(shade,{BackgroundTransparency=.35},.21,Enum.EasingStyle.Sine)
        tween(dialogScale,{Scale=1},.28,Enum.EasingStyle.Cubic)
        tween(dialogFrame,{GroupTransparency=0,Position=dim(.5,0,.5,0)},.28,Enum.EasingStyle.Cubic)
        if not shown then self:Open() end
    end
    local home=hub:Tab("Sincerity","home",0)
    function hub:Home() home:Select() nav.CanvasPosition=Vector2.zero end
    local cover=row(home,144)
    cover.Name="SincerityBanner"
    local veil=block(cover,offset(0,0),full,"wash",13)
    gradient(veil,white,white,18).Transparency=NumberSequence.new(.03,.92)
    local crest=mark(veil,dim(.5,0,.5,0),100)
    crest.AnchorPoint=center
    crest.ImageTransparency=.81
    local poster=round(make("ImageLabel",cover,{Name="Banner",BackgroundTransparency=1,Size=full,
        ScaleType=Enum.ScaleType.Crop,ImageTransparency=1}),13)
    local point=ColorSequenceKeypoint.new
    make("UIGradient",poster,{Rotation=90,Color=ColorSequence.new({
        point(0,rgb("755B50")),point(.12,rgb("D9C6B9")),
        point(.30,white),point(.62,white),
        point(.84,rgb("CEB9AC")),point(1,rgb("503932")),
    })})
    local fallback=label(cover,"Sincerity",offset(0,0),full,26,"accent",true,mid)
    -- Center crop the 16:9 artwork, keeping both lines of the title visible.
    local function fitCover(w)
        cover.Size=dim(1,-4,0,math.round((w-12)*.31))
    end
    table.insert(home.Resizers,fitCover)
    do
        local pending=true
        local function reveal()
            if alive and fallback.Visible then
                fallback.Visible=false
                veil.Visible=false
                tween(poster,{ImageTransparency=0},.36)
            end
        end
        local function useAsset(id)
            if not alive or not pending then return end
            pending=false
            poster.ImageTransparency=.99
            poster.Image=id
            local function loaded()
                if alive and poster.IsLoaded then reveal() end
            end
            on(poster:GetPropertyChangedSignal("IsLoaded"),loaded)
            loaded()
        end
        if options.BannerImage then
            useAsset(options.BannerImage)
        else
            local function backup()
                useAsset("rbxassetid://110177626924702")
            end
            task.delay(8,backup)
            task.spawn(function()
                local image
                local ok=pcall(function()
                    local raw=game:HttpGet("https://raw.githubusercontent.com/feath3red/Sincerity-Hub/refs/heads/main/assets/banner.b64")
                    if not alive or not pending then return end
                    local codec=game:GetService("EncodingService")
                    local data=codec:Base64Decode(buffer.fromstring((raw:gsub("%s",""))))
                    local format=Enum.CompressionAlgorithm.Zstd
                    assert(codec:GetDecompressedBufferSize(data,format)==512*288*4)
                    local pixels=codec:DecompressBuffer(data,format)
                    local size=Vector2.new(512,288)
                    image=game:GetService("AssetService"):CreateEditableImage({Size=size})
                    image:WritePixelsBuffer(Vector2.zero,size,pixels)
                    if not alive or not pending then return end
                    poster.ImageContent=Content.fromObject(image)
                end)
                if not ok or not alive or not pending then
                    if image then image:Destroy() end
                    if not ok then backup() end
                    return
                end
                pending=false
                images._banner=image
                reveal()
            end)
        end
    end
    local social=layer(home.Page,offset(0,0),dim(1,-4,0,44))
    local linksList={
        {"Discord","discord","https://discord.gg/zCgffKbYah"},
        {"Telegram","telegram","https://t.me/SincerityUI"},
        {"YouTube","youtube","https://www.youtube.com/@sincerityHub"},
    }
    local manual=round(make("TextBox",home.Page,{Visible=false,Size=dim(1,-4,0,42),
        Text="",ClearTextOnFocus=false,TextEditable=true,Font=regular,TextSize=13,BorderSizePixel=0}),10)
    paint(manual,"BackgroundColor3","field")
    paint(manual,"TextColor3","text")
    local function share(name,url)
        if type(setclipboard)=="function" then
            local ok,result=pcall(setclipboard,url)
            if ok and result~=false then
                manual.Visible=false
                hub:Notify({Title=name,Content="Link copied",Duration=2})
                return
            end
        end
        manual.Text=url
        manual.Visible=true
        manual:CaptureFocus()
        manual.CursorPosition=#url+1
        manual.SelectionStart=1
    end
    for i,entry in ipairs(linksList) do
        local name,symbol,url=entry[1],entry[2],entry[3]
        local b=button(social,"",dim((i-1)/3,(i-1)*3,0,0),dim(1/3,-6,1,0),i==1 and white or "field","text",function()
            share(name,url)
        end)
        b.Name=name
        local tint=i==1 and ink or "text"
        if i==1 then
            gild(b)
        else
            gradient(b,white,rgb("E8D5DD"),32)
        end
        local glyph=icon(b,symbol,offset(0,0),tint)
        local caption=label(b,name,offset(0,0),full,13,tint,true,mid)
        local function fitLink(w)
            local narrow=w<350
            glyph.Position=narrow and dim(.5,-10,0,5) or dim(.5,-45,.5,-10)
            caption.Position=narrow and offset(0,24) or offset(23,0)
            caption.Size=narrow and dim(1,0,0,17) or dim(1,-23,1,0)
            caption.TextSize=narrow and 11 or 13
        end
        table.insert(home.Resizers,fitLink)
    end
    local hero=row(home,96)
    hero.ClipsDescendants=true
    local wash=block(hero,offset(0,0),full,"wash",13)
    wash.BackgroundTransparency=.1
    local fade=gradient(wash,white,white,14)
    fade.Transparency=NumberSequence.new(.05,.85)
    local watermark=mark(hero,dim(1,-159,.5,-104),211)
    watermark.ImageTransparency=.63
    watermark.Rotation=13
    local avatarFrame=block(hero,offset(14,11),offset(74,74),gold,38)
    avatarFrame.BackgroundColor3=white
    gild(avatarFrame,54)
    local avatar=round(make("ImageLabel",avatarFrame,{Size=offset(68,68),Position=offset(3,3),Image="rbxthumb://type=AvatarHeadShot&id="..player.UserId.."&w=150&h=150",BackgroundColor3=ink}),35)
    block(avatarFrame,offset(57,57),offset(14,14),rgb("54BE85"),8,true)
    label(hero,"WELCOME BACK",offset(101,10),dim(1,-119,0,18),11,"accent",true)
    label(hero,player.DisplayName,offset(100,30),dim(1,-118,0,32),22,"text",true)
    label(hero,"@"..player.Name,offset(101,64),dim(1,-119,0,21),14,"sub")
    home:Section("Your account")
    local stats=layer(home.Page,offset(0,0),dim(1,-4,0,77))
    for i,data in ipairs({{"Account age",player.AccountAge.." days"},{"User ID",tostring(player.UserId)}}) do
        local card=block(stats,dim((i-1)*.5,(i-1)*5,0,0),dim(.5,-5,1,0),"card",13,true)
        label(card,data[1],offset(13,12),dim(1,-22,0,18),12,"sub")
        label(card,data[2],offset(13,34),dim(1,-22,0,26),15,"text",true)
    end
    local settings=hub:Tab("Settings","gear",10001)
    settings:Section("Appearance")
    local swatches=layer(settings.Page,offset(0,0),dim(1,-4,0,91))
    local edges={}
    local refreshAuto,auto
    function hub:SetTheme(name)
        assert(themes[name],"Unknown theme")
        theme=name
        if refreshAuto then refreshAuto(auto) end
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
        cancelCapture()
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
        if shade.Visible and shown then
            if i.KeyCode==Enum.KeyCode.Escape then dismiss(false) end
            return
        end
        if capture then
            local target=capture
            cancelCapture()
            if not processed and validKey(i.KeyCode.Name) then target:Set(i.KeyCode.Name) end
        elseif binding then
            if i.KeyCode==Enum.KeyCode.Escape then setKey(key)
            elseif not processed and i.KeyCode~=Enum.KeyCode.Unknown then setKey(i.KeyCode) end
        elseif not processed and i.KeyCode==key then hub:Toggle()
        elseif not processed then
            for _,entry in ipairs(shortcuts) do
                if entry.action and entry.control:Get()==i.KeyCode.Name then task.spawn(entry.action) end
            end
        end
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
        return {version=1,theme=theme,key=key.Name,values=values,x=anchorX,y=anchorY}
    end
    function hub:Export() return Http:JSONEncode(snapshot()) end
    function hub:Import(str)
        if type(str)~="string" or #str>16000 then return false end
        local ok,data,k=pcall(function()
            local d=Http:JSONDecode(str)
            assert(type(d)=="table" and d.version==1 and themes[d.theme] and type(d.values)=="table")
            for _,axis in ipairs({"x","y"}) do
                local n=d[axis]
                assert(n==nil or (type(n)=="number" and n>=0 and n<=1))
            end
            local code=Enum.KeyCode[d.key]
            assert(typeof(code)=="EnumItem" and code~=Enum.KeyCode.Unknown and code~=Enum.KeyCode.Escape and code.Value>0 and code.Value<1000)
            for id,value in pairs(d.values) do
                if controls[id] then assert(controls[id].validate(value)) end
            end
            return d,code
        end)
        if not ok then return false end
        drag=nil
        anchorX,anchorY=data.x or .5,data.y or .5
        position()
        setKey(k)
        hub:SetTheme(data.theme)
        pending={}
        for id,value in pairs(data.values) do
            if controls[id] then controls[id]:Set(value) else pending[id]=value end
        end
        return true
    end
    local config=hub:Tab("Configs","star",10000)
    local namespace=options.Id or "Default"
    assert(namespace:match("^[%w_%-]+$") and #namespace<=24,"Invalid Id")
    local prefix="Sincerity_"..player.UserId.."_"..namespace
    local disk=type(readfile)=="function" and type(writefile)=="function"
    local bridge=not disk and Shared:FindFirstChild("SincerityProfiles")
    local mode=disk and "Local" or bridge and "Cloud" or "Session only"
    local busy=false
    auto=0
    local status,buttons={},{}
    local info=config:Section("Profiles  •  "..mode)
    -- Only data is stored. Alternate two generations so a partial write
    -- never replaces the last verified record.
    local function readRecord(i)
        local best,revision,side=nil,0,1
        for n=0,1 do
            local path=prefix.."_"..i.."_"..n..".json"
            local ok,text=pcall(readfile,path)
            if ok and type(text)=="string" and #text<=100000 then
                local valid,r=pcall(function()
                    local data=Http:JSONDecode(text)
                    assert(type(data)=="table" and type(data.rev)=="number" and data.rev%1==0)
                    assert(type(data.value)=="string")
                    if i==0 then
                        assert(data.value:match("^[0-3]$"))
                    else
                        local d=Http:JSONDecode(data.value)
                        assert(#data.value<=16000 and d.version==1 and themes[d.theme] and type(d.values)=="table" and validKey(d.key))
                    end
                    return data
                end)
                if valid and r.rev>revision then best,revision,side=r.value,r.rev,n end
            end
        end
        return best,revision,side
    end
    local function storage(i,value)
        if disk then
            local old,rev,side=readRecord(i)
            if value==nil then return old end
            local path=prefix.."_"..i.."_"..(1-side)..".json"
            local text=Http:JSONEncode({rev=rev+1,value=value})
            writefile(path,text)
            assert(readfile(path)==text and readRecord(i)==value,"Write verification failed")
            return true
        elseif bridge then
            local result=bridge:InvokeServer(namespace,i,value)
            assert(result~=false and (value==nil or result==true),"Cloud unavailable")
            return result
        end
        local name=prefix.."_"..i
        local holder=gui:FindFirstChild(name)
        if value==nil then return holder and holder.Value or slots[i] end
        holder=holder or make("StringValue",gui,{Name=name})
        holder.Value=value
        slots[i]=value
        return true
    end
    local function run(fn)
        if busy or not alive then return false end
        busy=true
        local ok,success=pcall(fn)
        busy=false
        if not ok and alive then info.Text=mode.."  •  Storage error" end
        return ok and success==true
    end
    local function validSlot(i)
        return type(i)=="number" and i%1==0 and i>=1 and i<=3
    end
    local function apply(i,value)
        if not alive then return false end
        if not value then status[i].Text="Empty" return false end
        local ok=hub:Import(value)
        status[i].Text=ok and "Loaded" or "Invalid"
        return ok
    end
    local function operate(i,save)
        assert(validSlot(i),"Choose slot 1–3")
        if busy then return false end
        local ok=run(function()
            status[i].Text=save and "Saving…" or "Loading…"
            info.Text="Profiles  •  "..mode
            if not save then return apply(i,storage(i)) end
            local value=hub:Export()
            if #value>16000 then status[i].Text="Too large" return false end
            storage(i,value)
            if alive then status[i].Text=mode=="Session only" and "In memory" or "Saved" end
            return true
        end)
        if alive and not ok and (status[i].Text=="Saving…" or status[i].Text=="Loading…") then status[i].Text="Try again" end
        return ok
    end
    function hub:SaveConfig(i) return operate(i,true) end
    function hub:LoadConfig(i) return operate(i,false) end
    refreshAuto=function(i)
        auto=i
        for n,b in pairs(buttons) do
            tween(b,{BackgroundColor3=n==i and gold or rgb(themes[theme].field),
                TextColor3=n==i and ink or rgb(themes[theme].text)},.2)
        end
    end
    function hub:SetAutoload(i)
        assert(i==0 or validSlot(i),"Use 0 to disable or select slot 1–3")
        return run(function()
            storage(0,tostring(i))
            if alive then
                refreshAuto(i)
                info.Text=mode.."  •  "..(i==0 and "Auto off" or "Auto 0"..i)
            end
            return true
        end)
    end
    function hub:GetAutoload() return auto end
    for i=1,3 do
        local box=row(config,63)
        label(box,"Slot 0"..i,offset(13,9),dim(1,-167,0,22),14,"text",true)
        status[i]=label(box,"—",offset(13,32),dim(1,-161,0,18),11,"sub")
        button(box,"Save",dim(1,-147,0,13),offset(64,37),gold,ink,function() hub:SaveConfig(i) end)
        button(box,"Load",dim(1,-76,0,13),offset(64,37),"field","text",function() hub:LoadConfig(i) end)
    end
    config:Section("Autoload")
    local picks=layer(config.Page,offset(0,0),dim(1,-4,0,40))
    for i=0,3 do
        buttons[i]=button(picks,i==0 and "Off" or "0"..i,dim(i/4,3,0,0),dim(.25,-6,0,38),
            gold,ink,function() hub:SetAutoload(i) end)
    end
    refreshAuto(0)
    local introDone,notifyLoaded=false,false
    local function showAutoloadNotice()
        if alive and introDone and notifyLoaded then
            notifyLoaded=false
            hub:Notify({Title="Sincerity Hub",Content="Saved Config Loaded!",Duration=3})
        end
    end
    local function restore()
        run(function()
            local marker=storage(0)
            if not alive then return false end
            local i=type(marker)=="string" and tonumber(marker) or 0
            local preset
            if type(marker)=="table" then
                i=tonumber(marker.slot)
                preset=marker.profile
            end
            if not validSlot(i) then return true end
            refreshAuto(i)
            if not bridge then preset=storage(i) end
            local loaded=apply(i,preset)
            notifyLoaded=loaded
            showAutoloadNotice()
            if alive then info.Text=mode.."  •  Auto 0"..i..(loaded and " loaded" or " unavailable") end
            return loaded
        end)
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
        animateSnow(dt)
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
    -- The stage is transparent. Two opaque leaves form the backdrop and part
    -- along the same diagonal as the negative space in the wing.
    local opening=false
    local function playIntro()
        local stage=layer(splash,offset(0,0),full)
        local k,n=ColorSequenceKeypoint.new,NumberSequenceKeypoint.new
        local angle=math.rad(-24)
        local sin,cos=math.sin(angle),math.cos(angle)
        local night,bronze,honey=rgb("09080F"),rgb("41202A"),rgb("FFCC76")
        local leaves={}
        for _,sign in ipairs({-1,1}) do
            local leaf=block(stage,offset(0,0),offset(0,0),white)
            leaf.AnchorPoint=center
            leaf.Rotation=-24
            local wash=make("UIGradient",leaf,{Rotation=sign<0 and 90 or -90,
                Color=ColorSequence.new({k(0,night),k(.56,rgb("130E19")),k(.88,rgb("291722")),k(1,bronze)})})
            local silk=mark(leaf,dim(.5,0,.5,0),1)
            silk.AnchorPoint=center
            silk.Rotation=sign<0 and 24 or 204
            silk.ImageTransparency=1
            make("UIGradient",silk,{Rotation=40,Color=ColorSequence.new({
                k(0,rgb("511D23")),k(.38,honey),k(.63,rgb("A54627")),k(1,night)})})
            local rim=block(leaf,dim(.5,0,sign<0 and 1 or 0,0),dim(1,0,0,3),white)
            rim.AnchorPoint=Vector2.new(.5,sign<0 and 1 or 0)
            rim.BackgroundTransparency=1
            local edge=make("UIGradient",rim,{Color=ColorSequence.new({
                k(0,bronze),k(.35,honey),k(.5,white),k(.65,honey),k(1,bronze)}),
                Transparency=NumberSequence.new({n(0,1),n(.5,0),n(1,1)})})
            table.insert(leaves,{sign=sign,leaf=leaf,silk=silk,rim=rim,edge=edge,wash=wash})
        end

        local wing=mark(stage,dim(.5,0,.5,0),1)
        wing.AnchorPoint=center
        wing.ImageTransparency=1
        local foil=make("UIGradient",wing,{Rotation=25,Color=ColorSequence.new({
            k(0,rgb("A04B28")),k(.34,honey),k(.48,white),k(.65,rgb("EA9142")),k(1,white)})})
        local shine=mark(wing,offset(0,0),1)
        shine.Size=full
        shine.ImageTransparency=1
        local glint=make("UIGradient",shine,{Rotation=24,Transparency=NumberSequence.new({
            n(0,1),n(.38,1),n(.5,0),n(.62,1),n(1,1)})})

        local word="Sincerity Hub"
        local function measure(str)
            return Text:GetTextSize(str,60,bold,Vector2.new(1600,120)).X
        end
        local width=measure(word)
        local clip=layer(stage,dim(.5,0,.5,0),offset(width+120,88))
        clip.AnchorPoint=center
        clip.ClipsDescendants=true
        local titleScale=make("UIScale",clip)
        local letters={}
        for i=1,#word do
            local ch=word:sub(i,i)
            if ch~=" " then
                local cw=measure(ch)
                local x=measure(word:sub(1,i))-cw/2-width/2
                local tint=i<10 and rgb("FFF5E3") or honey
                local glyph=label(clip,ch,offset(0,140),offset(cw+14,84),60,tint,true,mid)
                glyph.AnchorPoint=center
                glyph.TextTransparency=1
                table.insert(letters,{glyph=glyph,x=x,tint=tint})
            end
        end
        local function ease(v) return v*v*(3-2*v) end
        local function blend(a,b,v) return a+(b-a)*v end
        local time=0
        local function phase(at,duration) return math.clamp((time-at)/duration,0,1) end
        local start=os.clock()
        local span,depth,fit=0,0,1
        local previous
        repeat
            if not alive then return end
            time=os.clock()-start
            if not opening and time>=2.34 then
                opening=true
                starting=false
                resize()
                hub:Open()
            end

            local size=stage.AbsoluteSize
            local cx,cy=size.X/2,size.Y/2
            if previous~=size then
                previous=size
                -- Project all four screen corners onto the rotated axes.
                span=size.X*cos-size.Y*sin+12
                depth=(size.Y*cos-size.X*sin)/2+6
                fit=math.max(.1,math.min(1.48,(size.X-36)/(width+24),size.Y/282))
                for _,part in ipairs(leaves) do
                    part.leaf.Size=offset(span,depth+4)
                    local side=math.min(depth*.74,span*.64)
                    part.silk.Size=offset(side,side)
                end
            end

            local pull=1-(1-ease(phase(.19,.89)))^3
            local lift=ease(phase(.78,.56))
            local split=ease(phase(2.35,.76))
            local flight=ease(phase(2.19,.92))
            local arc=4*flight*(1-flight)
            local slit=phase(.02,.23)*(1-phase(.27,.44))
            local light=phase(2.04,.28)*(1-split)
            for _,part in ipairs(leaves) do
                local sign=part.sign
                local d=sign*(depth/2+split*(depth+8))
                part.leaf.Position=offset(cx-sin*d,cy+cos*d)
                part.silk.Position=dim(.5+sign*(.39-.095*pull-.04*lift+.14*split),0,.5,0)
                part.silk.ImageTransparency=1-(.24-.12*lift)*pull*(1-split)
                part.wash.Offset=Vector2.new(0,-sign*.13*(1-pull+split))
                part.edge.Offset=Vector2.new(1.45*phase(0,.69)-.72-.72*phase(.69,.25)+.38*light*sign,0)
                part.rim.BackgroundTransparency=1-math.max(slit,light)
            end

            -- Macro detail resolves into the crest. A second highlight travels
            -- only inside the silhouette, without emitting any particles.
            local macro=math.max(size.X,size.Y)*1.32
            local side=blend(macro,166*fit,pull)-54*fit*lift
            local x=cx+(.5-phase(0,.55))*macro*.32*(1-pull)
            local y=cy-41*fit*lift+16*fit*math.sin(math.pi*pull)
            local target=pillMark.AbsolutePosition-stage.AbsolutePosition+pillMark.AbsoluteSize*.5
            wing.Position=offset(blend(x,target.X,flight)-fit*78*arc,blend(y,target.Y,flight)+fit*18*arc)
            side=blend(side,23,flight)+fit*22*arc
            wing.Size=offset(side,side)
            wing.Rotation=-15*(1-pull)+7*math.sin(math.pi*lift)-26*arc
            wing.ImageTransparency=1-ease(phase(.08,.27))
            foil.Offset=Vector2.new(blend(.94,-1.12,ease(phase(.08,1.14))),0)
            shine.ImageTransparency=1-phase(.64,.22)*(1-flight)
            glint.Offset=Vector2.new(-.95+1.9*phase(.79,.76),0)

            local release=ease(phase(1.99,.39))
            titleScale.Scale=fit*(1+.1*(1-lift)-.06*release)
            clip.Position=dim(.5,0,.5,60*fit)
            for i,item in ipairs(letters) do
                local delay=(i-1)*.032
                local enter=1-(1-phase(.89+delay,.48))^4
                local leave=ease(phase(2.02+delay*.52,.31))
                local gleam=math.max(0,1-math.abs(time-1.42-delay*1.35)/.2)
                local glyph=item.glyph
                glyph.Position=offset(width/2+60+item.x*(1+.17*(1-enter)+.21*release),
                    44+92*(1-enter)-86*leave)
                glyph.TextTransparency=1-enter*(1-leave)
                glyph.TextColor3=item.tint:Lerp(honey,gleam):Lerp(white,gleam^4)
            end
            if time<3.11 then RS.RenderStepped:Wait() end
        until time>=3.11
        if not starting then pill.Visible=true end
    end
    task.delay(.18,function() if alive then restore() end end)
    task.defer(function()
        if not alive then return end
        local ok,err=pcall(playIntro)
        if not alive then return end
        splash:Destroy()
        if not ok then
            warn("Sincerity intro: "..tostring(err))
            if not opening then
                starting=false
                pill.Visible=true
                resize()
                hub:Open()
            elseif not starting then
                pill.Visible=true
            end
        end
        introDone=true
        showAutoloadNotice()
    end)
    return hub
end
function Hub:CreateWindow(options)
    return Hub.new(options)
end

-- Icon artwork (32 x 32). Dots are transparent, # is opaque.
local function mask(rows)
    return (rows:gsub("%s", ""):gsub("%.", "0"):gsub("#", "f"))
end

masks.home = mask([[
................................
................................
.............179971.............
............7e####e7............
..........1b###ee###b1..........
.........3d##d4..4d##d3.........
........6e##a1....1a###7........
.......9###7........6###a1......
.....2c##e4..........4e##c2.....
....3e##c2............2c##e3....
...1e##9................9##e1...
...9##7..................7##9...
...e#b....................b#e...
..3##6....................6##3..
..4##4....................4##4..
..4##4....................4##4..
..4##4.........32.........4##4..
..4##4.......6e##e6.......4##4..
..4##4......8######8......4##4..
..4##4.....3##d66d##3.....4##4..
..4##4.....6##2..3##6.....4##4..
..4##4.....9#e....e#9.....4##4..
..4##4.....9#e....e#9.....4##4..
..3##5.....9#e....e#9.....5##3..
..1##8.....9#e....e#9.....8##1..
...c#e2....9#e....e#9....2e#c...
...5##e8544b#e....e#b4458e##5...
....8########b....b########8....
.....5c#####d2....2d#####c5.....
.......13443........34431.......
................................
................................
]])

masks.star = mask([[
................................
...............11...............
..............9##9..............
.............7####7.............
............2##dd##2............
............9##44##9............
...........2##b..b##2...........
...........9##3..3##9...........
..........2##b....b##2..........
.....2579ce##3....3##ec9752.....
..19d#######7......7#######d91..
..b#####ec94........49ce#####b..
.1##c741................147c##1.
..e#d1....................1d#e..
..6##c1..................1c##6..
...a##c1................1c##a...
....a##d2..............1c##a....
.....a##c..............c##a.....
......a##7............7##a......
.......d#9............9#d.......
.......e#9............9#e.......
......2##7............7##2......
......4##4............4##4......
......7##2....3773....2##7......
......9#e...3b####b3...e#9......
......a#d.2a########a2.d#a......
......a#eb####9229####be#a......
......7#####a2....2a#####6......
.......9#e93........39e#9.......
................................
................................
................................
]])

masks.more = mask([[
................................
................................
................................
................................
................................
................................
................................
................................
................................
................................
................................
................................
................................
.....684......2882......586.....
....a###7....2e##e2....7###a....
...2####e....8####8....e####1...
...1####d....8####7....e####1...
....a###7....2e##e2....7###a....
.....684......2772......486.....
................................
................................
................................
................................
................................
................................
................................
................................
................................
................................
................................
................................
................................
]])

masks.gear = mask([[
................................
...............11...............
.............6d##d7.............
............3######5............
.......153..9##77e#b..141.......
......6e##c8e#b..9##8a##e6......
.....6########4..2e#######6.....
....1e#e58d#d5....4d##a6e#e1....
....4##6............21..5##4....
....1##a................8##3....
.....a##1.....3663......e#c.....
.....8##2...3c####c3....##8.....
...5b##d...3e######e3...d#e93...
..7###e4...c##8228##c...5####6..
..d#e92...4##8....8##3...4b##d..
.1##7.....6##2....2##6.....7##1.
.1##7.....6##2....2##6.....7##1.
..d##b4...3##8....8##3...29e#d..
..6####5...c##8228##c...4e###7..
...39e#d...3e######e3...d##b5...
.....8##....3c####c3...2##7.....
.....c#d......3663.....1##a.....
....3##8................a##1....
....5##5..12............6##4....
....1e#e6a##d4....5d#e85e#e1....
.....6#######e2..4########6.....
......6e##98##9..b#e8c##e6......
.......141..b#e77##9..341.......
............5######3............
.............7d##d6.............
...............11...............
................................
]])

masks.eye = mask([[
................................
................................
................................
................................
................................
.............356653.............
.........16b#######eb61.........
........7e############e7........
......3c###e96322369e###c3......
.....5e##d6..........6d##e5.....
....5###8.....3663.....8###5....
...4##e5....3c####c3....5###3...
..1d##5....3e######e3....4##d1..
..9##7.....c##8228##c.....7##9..
.2##b.....4##8....8##3.....b##2.
.5##3.....6##2....2##6.....3##5.
.5##3.....6##2....2##6.....3##5.
.2##b.....3##8....8##3.....b##2.
..9##7.....c##8228##c.....7##9..
..1d##4....3e######e3....5##d1..
...3###5....3c####c3....5##e3...
....5###8.....3663....18###5....
.....4e##d6..........6d##e4.....
......3c###e9643346ae###c3......
........7e############e7........
.........16be######eb5..........
.............345542.............
................................
................................
................................
................................
................................
]])

masks.swd = mask([[
................................
................................
..........................12....
......................37ad##a...
....................1b#######2..
...................2d###dac##1..
..................2d##a2..a#d...
.................1d##9....d#a...
................2d##9....2##7...
...............2d##9.....a##3...
..............2d##9.....9##b....
.............2d##9.....9##d1....
............1d##9.....9##d2.....
......4c81.2d##9.....9##d2......
......9##d5d##9.....9##d2.......
......2c#####9.....9##d2........
........7e##d.....9##d2.........
.........3e##9...9##d2..........
..........2d##7.9##d2...........
..........24d##c##d2............
.........5##5e###d2.............
........5###24###3..............
.......5###5..7##b..............
......5###5....a##7.............
..1dd6###5.....1d#c.............
..3#####5.......294.............
...8###6........................
....8##d........................
.....8#d........................
......31........................
................................
................................
]])

masks.user = mask([[
................................
................................
.............146641.............
............8e####e8............
..........1c########c1..........
..........b##c5225c##b..........
.........5##a......b##5.........
.........b#e1......1e#b.........
.........e#9........9#e.........
........1##7........7##1........
.........##9........9##.........
.........c#d........d#c.........
.........6##8......8##6.........
..........d##a2..2a##c..........
..........2e###ee###d2..........
...........2b######a2...........
.............379973.............
...........47abccba74...........
........3ae##########ea3........
......19#####ecbbce#####91......
.....1c###a51......15a###c1.....
.....b##c2............2c##b.....
....4##b................b##4....
....a#e1................1e#a....
....c#b..................b#c....
....d#d5................5d#d....
....7###eb975433334579be###7....
.....7e##################e7.....
......16ace##########eca61......
...........2345555432...........
................................
................................
]])

masks.aim = mask([[
................................
...............77...............
..............3##3..............
..............4##4..............
............38b##b83............
..........6d########d6..........
........2c####e##e####c2........
.......3e##d724##427e##e3.......
......2e##91...99...19##e2......
......c##7............7##c......
.....6##9..............9##6.....
.....d#d1.....3663.....1e#d.....
....3##7....1a####a1....7##3....
....8##2....a######a....2##8....
..34b#e4...3##b22b##3...4e#b43..
.6######8..6##2..2##6..8######6.
.6######8..6##2..2##6..8######6.
..34b#e4...3##b22b##3...4e#b43..
....8##2....a######a....2##8....
....3##7....1a####a1....7##3....
.....d#e1.....3663.....1e#d.....
.....6##9..............9##6.....
......c##7............7##c......
......2e##91...99...19##e2......
.......3e##e724##427e##e3.......
........2c####e##e####c2........
..........6d########d6..........
............38b##b83............
..............4##4..............
..............3##3..............
...............77...............
................................
]])

masks.moon = mask([[
................................
................................
............23.........1........
..........6b##c.......4#b.......
........4d#####4......9##1......
.......7###ec##2......d##5......
......9##e7.a#e.....3a###e51....
.....7##d3..b#c...5####e####b...
....3##d2...c#b...9####8e####1..
....c##3....b#c...18b#####d95...
...4##8.....9##1.....4###a......
...a#e1.....5##5......b##3......
...##a......1e#c......8#e.......
..3##6.......8##6.....195.......
..5##3.......1e##4..............
..6##2........4###6.............
..6##2.........6###c51....24....
..5##3..........4e####cbce##c...
..2##6...........18e#########3..
...e#b.............159bcb9c##2..
...9##2..................1e#b...
...3##a..................7##6...
....a##4................3e#c....
....2e#e3..............2d##4....
.....5##e4............3d##7.....
......7###a2........18###9......
.......5e###b632236a####7.......
........2a############c3........
..........39e#######a4..........
.............256653.............
................................
................................
]])

masks.discord = mask([[
................................
................................
................................
...........1........1...........
.......37bec........deb72.......
.....6c#####98abba89#####c6.....
....8######################8....
...3########################3...
...b########################b...
..3##########################4..
..b##########################b..
.2############################2.
.8############################8.
.c############################c.
2#######e513b######b315e#######2
5#######5...1d####d1...4#######5
8######e.....8####9.....e######8
b######d.....7####8.....d######b
d#######2....b####b....1#######d
e#######b1..6######6..1a#######e
#########d9b########b9d########e
################################
e##############################e
e######dc##############cd######d
5e#####c438c########c835c#####e5
.2a######a..13555531..b######a1.
...3b####4............5####b3...
.....39ea..............ae93.....
........1..............1........
................................
................................
................................
]])

masks.telegram = mask([[
..........159ce##ec951..........
........29e##########e92........
......18e###############8.......
.....1c##################c1.....
....3d####################d3....
...1d######################d2...
...c########################c1..
..8##########################8..
.2###########################e1.
.9###################ebe######9.
1e#################a3..9######e1
5###############d71....a#######5
9#############b4.......c#######9
c##########e92...181...e#######c
e########d61....4d4...2########e
#######b4.....19#4....4#########
######4......4de4.....6#########
e#####b51..19#e3......8########e
c########cbe#e3.......b########c
9############a........e########9
5#############8......1#########5
1e#############c3....4########e1
.9###############8...7########9.
.2################c31c########2.
..8##########################8..
...c########################c...
...1d######################d2...
....3d####################d3....
.....1b##################c1.....
.......8e###############8.......
........19e##########e92........
..........159ce##ec951..........
]])

masks.youtube = mask([[
................................
................................
................................
................................
.......112333444444333211.......
..29bd####################db82..
.5############################5.
1e############################e1
6##############################6
8##############################8
b##############################b
c###########ca#################c
d###########b.4c###############d
e###########b...6e#############e
e###########b....18############e
############b......2a###########
############b......2a###########
e###########b....18############e
e###########b...6e#############e
d###########b.4c###############d
c###########ca#################c
b##############################b
8##############################8
6##############################6
1e############################e1
.5############################5.
..28bd####################db82..
.......112333344443333211.......
................................
................................
................................
................................
]])

return Hub
