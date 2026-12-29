-- Original UI demo for Roblox Studio. LocalScript in StarterPlayerScripts.
local player = game:GetService('Players').LocalPlayer
local parent = player:WaitForChild('PlayerGui')
local old = parent:FindFirstChild('ZakaHub')
if old then old:Destroy() end
local function make(class, p, props)
 local o = Instance.new(class)
 for k,v in pairs(props) do o[k]=v end
 o.Parent=p
 return o
end
local dark=Color3.fromRGB(27,30,36)
local surface=Color3.fromRGB(48,54,64)
local accent=Color3.fromRGB(124,96,246)
local white=Color3.fromRGB(248,249,252)
local gui=make('ScreenGui',parent,{Name='ZakaHub',ResetOnSpawn=false})
local function round(o) make('UICorner',o,{CornerRadius=UDim.new(0,9)}) end
local function button(p,t,size,pos)
 local b=make('TextButton',p,{Text=t,Size=size,Position=pos or UDim2.new(),BackgroundColor3=surface,TextColor3=white,Font=Enum.Font.Gotham,TextSize=14})
 round(b) return b
end
local win=make('Frame',gui,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(.85,.75),BackgroundColor3=dark})
round(win)
make('UISizeConstraint',win,{MaxSize=Vector2.new(629,359)})
local avatar=make('ImageLabel',win,{Position=UDim2.fromOffset(12,8),Size=UDim2.fromOffset(30,30),Image='rbxassetid://138533824096476',BackgroundTransparency=1})
round(avatar)
make('TextLabel',win,{Position=UDim2.fromOffset(50,8),Size=UDim2.new(1,-100,0,30),Text='Zaka Hub | v2.0',TextXAlignment=Enum.TextXAlignment.Left,TextColor3=white,Font=Enum.Font.GothamBold,TextSize=16,BackgroundTransparency=1})
local close=button(win,'X',UDim2.fromOffset(30,30),UDim2.new(1,-38,0,8))
local open=button(gui,'Zaka',UDim2.fromOffset(64,40),UDim2.new(0,10,.45,0))
open.Visible=false
close.Activated:Connect(function() win.Visible=false open.Visible=true end)
open.Activated:Connect(function() win.Visible=true open.Visible=false end)
local side=make('Frame',win,{Position=UDim2.fromOffset(8,48),Size=UDim2.new(.27,-8,1,-56),BackgroundTransparency=1})
make('UIListLayout',side,{Padding=UDim.new(0,6)})
local pages={}
local function tab(name)
 local b=button(side,name,UDim2.new(1,0,0,34))
 local page=make('ScrollingFrame',win,{Position=UDim2.new(.27,8,0,48),Size=UDim2.new(.73,-16,1,-56),BackgroundTransparency=1,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=4,Visible=#pages==0})
 make('UIListLayout',page,{Padding=UDim.new(0,6)})
 table.insert(pages,page)
 b.Activated:Connect(function() for _,p in ipairs(pages) do p.Visible=p==page end end)
 return page
end
local home=tab('Home')
local settings=tab('Settings')
local function item(p,t) return button(p,t,UDim2.new(1,-8,0,38)) end
local demo=item(home,'Button demo')
demo.Activated:Connect(function() demo.Text='Button clicked' end)
local enabled=false
local toggle=item(home,'Toggle: OFF')
toggle.Activated:Connect(function() enabled=not enabled toggle.Text=enabled and 'Toggle: ON' or 'Toggle: OFF' toggle.BackgroundColor3=enabled and accent or surface end)
local slider=make('Frame',home,{Size=UDim2.new(1,-8,0,65),BackgroundColor3=surface})
round(slider)
local label=make('TextLabel',slider,{Size=UDim2.new(1,0,0,28),BackgroundTransparency=1,TextColor3=white,Text='Slider: 50'})
local track=button(slider,'',UDim2.new(1,-20,0,20),UDim2.fromOffset(10,34))
track.BackgroundColor3=dark
local fill=make('Frame',track,{Size=UDim2.fromScale(.5,1),BackgroundColor3=accent})
round(fill)
track.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then local v=math.clamp((i.Position.X-track.AbsolutePosition.X)/math.max(1,track.AbsoluteSize.X),0,1) fill.Size=UDim2.fromScale(v,1) label.Text='Slider: '..math.round(v*100) end end)
local dropdown=item(settings,'Theme: Violet ▼')
local themes={Violet=Color3.fromRGB(124,96,246),Rose=Color3.fromRGB(228,92,136),Emerald=Color3.fromRGB(54,190,134),Sunset=Color3.fromRGB(232,106,72),Ice=Color3.fromRGB(96,178,238)}
local options=make('Frame',settings,{Size=UDim2.new(1,-8,0,210),BackgroundTransparency=1,Visible=false})
make('UIListLayout',options,{Padding=UDim.new(0,4)})
dropdown.Activated:Connect(function() options.Visible=not options.Visible end)
for _,name in ipairs({'Violet','Rose','Emerald','Sunset','Ice'}) do local b=item(options,name) b.Activated:Connect(function() dropdown.Text='Theme: '..name..' ▼' accent=themes[name] fill.BackgroundColor3=accent toggle.BackgroundColor3=enabled and accent or surface dropdown.TextColor3=accent options.Visible=false end) end

local UIS=game:GetService('UserInputService')
local dragging=false
local function updateSlider(x)
 local v=math.clamp((x-track.AbsolutePosition.X)/math.max(1,track.AbsoluteSize.X),0,1)
 fill.Size=UDim2.fromScale(v,1)
 label.Text='Slider: '..math.round(v*100)
end
track.InputBegan:Connect(function(i)
 if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dragging=true updateSlider(i.Position.X) end
end)
UIS.InputChanged:Connect(function(i)
 if dragging and (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement) then updateSlider(i.Position.X) end
end)
UIS.InputEnded:Connect(function(i)
 if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dragging=false end
end)
local info=tab('About')
local about=item(info,'Zaka Hub | UI v2.0')
about.Active=false
local note=item(info,'Roblox Studio UI demo')
note.Active=false
open.Text=''
make('ImageLabel',open,{Size=UDim2.fromOffset(36,36),Position=UDim2.fromOffset(14,2),BackgroundTransparency=1,Image=avatar.Image})
