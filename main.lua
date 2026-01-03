require "model.util"
--made by Duo
local MediaPlayer = luajava.bindClass "android.media.MediaPlayer"
local MaterialCheckBox = luajava.bindClass "com.google.android.material.checkbox.MaterialCheckBox"
local CheckBox = luajava.bindClass "android.widget.CheckBox"
local cjson = require "cjson"
local str=require "data"
import "android.graphics.*"
local mediaPlayer = MediaPlayer()

h=activity.getHeight()
w=activity.getWidth()


function onMenuItemClick(title)
  switch(title) do
   case "Info"
    print("By Duo")
   default print("Click :"..title)
  end
end


--悬浮按钮点击事件
function onFloatingActionButtonClick(v)
  print("floating action button click")
end


function print_(_)--救救孩子
  if (toast != nil)then
    toast.cancel();
  end
  local _=tostring(_)
  local Toast = luajava.bindClass "android.widget.Toast"
  toast=Toast.makeText(activity,"#",Toast.LENGTH_SHORT).setView(loadlayout({ LinearLayout, { TextView, background="#cc000000", textSize="15sp", TextColor="#ffeeeeee", gravity="center",padding="10dp", text="".._ }})).setGravity(Gravity.BOTTOM,0,120).show()
end

code_typeface=Typeface.createFromFile(activity.getLuaDir().."/res/code.ttf") --设置字体路径，page/main

function dp2px(dpValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity
  return dpValue * scale + 0.5
end
function px2dp(pxValue)
  local scale = activity.getResources().getDisplayMetrics().scaledDensity
  return pxValue / scale + 0.5
end


layout_table=
{
  LinearLayout,
  layout_width="fill",
  layout_height="fill",
  orientation=1,
  id="root",
  {TextView,
    id="txt",
    textSize=math.min(w/40,h/38).."px",
    layout_gravity="center",
    Typeface=code_typeface
  }
}

activity.setContentView(loadlayout(layout_table))


txt.setLineSpacing(0, .55);

local musicurl=activity.getLuaDir().."/res/data.mp3"
mediaPlayer.reset()--初始化参数
--设置播放资源
mediaPlayer.setDataSource(musicurl)
mediaPlayer.prepare()--开始缓冲资源
--是否循环播放该资源
mediaPlayer.setLooping(false)--循环播放 --单次播放则改为 false
mediaPlayer.start()

local n=0
local data=cjson.decode(str)

timer_2=Ticker()
timer_2.Period=170
timer_2.onTick=function()
  n=n+1
  local tx=data[n]
  if tx then
    txt.setText(tx)
   else
    task(666,function()
      activity.finish()
    end)
  end
end
timer_2.start()

function onDestroy()
  timer_2.stop()
  mediaPlayer.stop()
  mediaPlayer.release()
end


function setWindowSize(currentOrientation)
  if currentOrientation==1 then
    txt.setTextSize(px2dp(w/50))
   else
    txt.setTextSize(px2dp(h/82))
  end
end

currentOrientation=activity.resources.configuration.orientation
oldOrientation=currentOrientation
luajava.override(OrientationListener,{
  onOrientationChanged=function(_,orientation)
    currentOrientation=activity.resources.configuration.orientation
    if currentOrientation~=oldOrientation
      setWindowSize(currentOrientation)
    end
    oldOrientation=currentOrientation
  end
}).enable()

--初始化
setWindowSize(activity.getWidth()>activity.getHeight() and 2 or 1)

