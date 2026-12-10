; click patient list
z::
{
  global xNextPatientPosition, yNextPatientPosition

  Click 10, 222
  Sleep 1000

  if (yNextPatientPosition >= yLastPatient) {
    Click xScrollButton, yScrollDownButton
  }
  Sleep 500


  MouseMove xNextPatientPosition, yNextPatientPosition
  Sleep 500
  
  yNextPosition := yNextPatientPosition + yPatientMove
  if (YNextPosition <= yLastPatient) {
    yNextPatientPosition := yNextPosition
  }

  Sleep 200

  Click 2
}