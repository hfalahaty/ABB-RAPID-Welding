%%%
  VERSION:1
  LANGUAGE:ENGLISH
%%%

MODULE PartR1S2
  !
  TASK PERS partdata pdProgStn2:=["ProgStn2","Program station 2","",2,0,"GapEmptyPart200.gif","pdvProgStn2"];
  PERS partadv pdvProgStn2:=[[0,0,0,0,0,0],[0,0,0,0,-68,0],[0,0,0,0,0,0],[0,[0,0,0],[0,0,0,0],0,0,0]];
  !
  PROC ProgStn2()
    !
    StartStn2;
    Stop;
    !
  ENDPROC
ENDMODULE
