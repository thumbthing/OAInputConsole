#Requires AutoHotkey v2.0

if not A_IsAdmin
  Run('*RunAs "' A_AhkPath '" "' A_ScriptFullPath '"')

#SingleInstance Force

CoordMode "Mouse", "Screen"

; move speed
xMove := 28
yMove := 18

; calendar default position
xStart := 420
yStart := 150

; max position
xEndPosition := xStart + (xMove * 5)
yEndPosition := yStart + (yMove * 6)

xNextDatePosition := xStart
yNextDatePosition := yStart

; checkList Excel first date position
excelXPosition := 1035 
excelYPosition := 820

; patient position
xPatientPosition := 137
yPatientPosition := 180

; patient move amount
yPatientMove := 15

; next patient position
xNextPatientPosition := xPatientPosition
yNextPatientPosition := yPatientPosition

; scroll button
xScrollButton := 657
yScrollDownButton := 975
yScrollUpButton := 159

; end of patient list position
xLastPatient := 137
yLastPatient := 975

; check list scroll down button
xCheckListScrollDown := 1907
yCheckListScrollDown := 969


; NumPad . : 스크립트 비활성화
NumpadDot::
{
  global enabled
  enabled := false

  MsgBox "스크립트 비활성화"
  ExitApp
}

; create new OA
Numpad0::
{
  Click 1500, 700
  Sleep 500
  Send "^s"
  Sleep 500
  Click 1900, 20
  Sleep 500
  Send "n"
  Sleep 500
  Click 1500, 225
  Sleep 500
  SendText "node app.js"
  Sleep 500
  Send "{Enter}"
}

; check list
Numpad4::
{
  Click 1500, 720
  Sleep 100
  SendText "v"
  Sleep 100
  Send "{Tab}"
}


; insert O
Numpad8::
{
  Click 1500, 225
  Sleep 200
  Click 2
  Sleep 100
  Send "^a"
  Sleep 100
  Send "^x"
  Sleep 100
  Send "{Enter}"
  Sleep 100
  Click 700, 225
  Sleep 100
  Send "^a"
  Sleep 100
  Send "^v"
}

; insert A
Numpad9::
{
  global xNextDatePosition, yNextDatePosition
  
  Click 1500, 225
  Sleep 100
  Click 2
  Sleep 100
  Send "^a"
  Sleep 100
  Send "^x"
  Sleep 100
  Send "{Enter}"
  Sleep 100
  Click 900, 150
  Sleep 100
  Send "^a"
  Sleep 100
  Send "^v"
  Sleep 100
  Click xNextDatePosition, yNextDatePosition
}

; fit new OA to sreen area
Numpad2::
{
  Send "{LWin Down}"
  Sleep 100
  Send "{Right}"
  Sleep 50
  Send "{Up}"
  Sleep 20
  Send "{LWin Up}"
  Sleep 400
  
  Click 1143, 317
}

; right hand double click & save
NumPad5::
{
  global xNextDatePosition, yNextDatePosition
  MouseGetPos(&x_pos, &y_pos)
  Sleep 100

  x_pos += xMove

  if (x_pos > xEndPosition) {
    x_pos := xStart
    y_pos += yMove
  } 

  Sleep 100
  xNextDatePosition := x_pos
  yNextDatePosition := y_pos
  Sleep 100
  Click 2
  Sleep 200
  Send "{Enter}"
  Sleep 200

  Send "{Enter}"
}

; right hand y
Numpad6::
{
  Send "{Enter}"
}


; move to first day
q::
{
  MouseMove xStart, yStart
}

; w
w::
{
  global moveSpeed
  MouseMove 0, -yMove, 0, "R"
}

; a
a::
{
  global moveSpeed
  MouseMove -xMove, 0, 0, "R"
}

; s
s::
{
  global moveSpeed
  MouseMove 0, yMove, 0, "R"
}

; d
d::
{
  global moveSpeed
  MouseMove xMove, 0, 0, "R"
}

t::
{
  MouseGetPos(&x_pos, &y_pos)

  MsgBox "X: ", x_pos, "`nY: ", y_pos
}

; double click
e::
{
  Click 2
}

; y
r::
{
  Send "{Enter}"
}

; double click & y
f::
{
  global xNextDatePosition, yNextDatePosition
  MouseGetPos(&x_pos, &y_pos)
  Sleep 100

  x_pos += xMove

  if (x_pos > xEndPosition) {
    x_pos := xStart
    y_pos += yMove
  } 

  Sleep 100
  xNextDatePosition := x_pos
  yNextDatePosition := y_pos
  Sleep 100
  Click 2
  Sleep 200
  Send "{Enter}"
  Sleep 200

  Send "{Enter}"
}

; initialize next day mouse position
g::
{
  global xNextDatePosition, yNextDatePosition

  MouseGetPos(&x_pos, &y_pos)
  x_pos += xMove
  Sleep 100
  xNextDatePosition := x_pos 
  yNextDatePosition := y_pos
  Sleep 100

  Click 2
}



; click patient list
z::
{
  global xNextPatientPosition, yNextPatientPosition

  Click 10, 222
  Sleep 1000

  MouseMove xNextPatientPosition, yNextPatientPosition
}

; move mouse up xPosition small range
x::
{
  global moveSpeed
  MouseMove 0, -yPatientMove, 0, "R"
}

; move mouse down xPosition small range
c::
{
  global moveSpeed
  MouseMove 0, yPatientMove, 0, "R"
}

; initialize patient position
v::
{
  global xNextPatientPosition, yNextPatientPosition

  MouseGetPos(&x_pos, &y_pos)
  
  yNextPosition := y_pos + yPatientMove

  if (yNextPosition > yLastPatient) {
    yNextPosition := y_pos
  }

  xNextPatientPosition := x_pos
  yNextPatientPosition := yNextPosition 
  Sleep 50

  Click 2
  Sleep 50
  Send "{Enter}"
}

; reset patient position
b::
{
  global xNextPatientPosition, yNextPatientPosition

  xNextDatePosition := xPatientPosition
  yNextPatientPosition := yPatientPosition

  MouseMove(xNextPatientPosition, yNextPatientPosition)
}



; insert last day check & scroll lock & down check list Screen & move down
NumPad1::
{
  global excelXPosition, excelYPosition

  Click 1500, 720
  Sleep 100
  SendText "v"
  Sleep 100

  Click excelXPosition, excelYPosition
  Sleep 500
  Send "{Down}"
  Sleep 300
  Click xCheckListScrollDown, yCheckListScrollDown
  Sleep 500
  Click excelXPosition, excelYPosition
}

; check list move to next patient on current day
Numpad7::
{
  global excelXPosition, excelYPosition

  Click 1500, 720
  Sleep 100
  SendText "v"
  Sleep 100

  Send "{Enter}"
  Sleep 200
  Click xCheckListScrollDown, yCheckListScrollDown
}

; check excel sheet screen down
Numpad3::
{
  global excelXPosition, excelYPosition

  Click excelXPosition, excelYPosition
  Sleep 500
  Send "{Down}"
  Sleep 300
  Click xCheckListScrollDown, yCheckListScrollDown
  Sleep 200
}

; check excel sheet move to next date check box
NumpadAdd::
{
  Click 1500, 720
  Sleep 100
  Send "{Tab}"
}
