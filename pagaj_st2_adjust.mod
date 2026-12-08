
MODULE pagaj_st2_adjust
    TASK PERS partdata pd_pagajst2_part:=["pagajst2_part_adjust","tilretning af coordinater til pagaj","",2,0,"",""];
    VAR jointtarget adjustablePointbundNE;
    VAR jointtarget adjustablePointbundSE;
    VAR jointtarget adjustablePointbundSW;
    VAR jointtarget adjustablePointbundNW;
    !plade tykkelse
    VAR num bundbordx:=15;
    !front af emne minus wobj (skulle gerne være 0)
    VAR num bundfronty:=0;
    !pladetykkelse af emne fra fronty til bagy
    VAR num bundbagy:=15;
    !ende ned mod rotor (skulle gerne være 0)
    VAR num bundrotz:=0;
    !ende op mod stel målt fra rotz aka. emnets svejste længde 
    !skulle gerne stå på tegning eller målt i hånden.
    VAR num bundstelz:=249;




    
    VAR robtarget p10:=[[-0.39,-0.90,145.19],[0.645818,-0.191882,-0.665548,-0.321164],[0,-4,2,0],[143.647,9E+09,9E+09,9E+09,0.047555,9E+09]];


    PROC pagajst2_part_adjust()

        ! Define the adjustable points here
     !   Svejbundarcstart:=[[0,0,0,0,0,0],[0,9E9,9E9,9E9,9E9,9E9]];
      !  Svejbundarc2:=[[0,0,0,0,0,0],[0,9E9,9E9,9E9,9E9,9E9]];
       ! Svejbundarc3:=[[0,0,0,0,0,0],[0,9E9,9E9,9E9,9E9,9E9]];
        !Svejbundarc4:=[[0,0,0,0,0,0],[0,9E9,9E9,9E9,9E9,9E9]];
        !Svejbundarc5:=[[0,0,0,0,0,0],[0,9E9,9E9,9E9,9E9,9E9]];
        !Svejbundarc6:=[[0,0,0,0,0,0],[0,9E9,9E9,9E9,9E9,9E9]];
        !Svejbundarc7:=[[0,0,0,0,0,0],[0,9E9,9E9,9E9,9E9,9E9]];
        !Svejbundarc8:=[[0,0,0,0,0,0],[0,9E9,9E9,9E9,9E9,9E9]];
        !Svejbundarc9:=[[0,0,0,0,0,0],[0,9E9,9E9,9E9,9E9,9E9]];
        !Svejbundarc10:=[[0,0,0,0,0,0],[0,9E9,9E9,9E9,9E9,9E9]];
        !Svejbundarc11:=[[0,0,0,0,0,0],[0,9E9,9E9,9E9,9E9,9E9]];
        !Svejbundarcslut:=[[0,0,0,0,0,0],[0,9E9,9E9,9E9,9E9,9E9]];
        !Svejbundarcrep1:=[[0,0,0,0,0,0],[0,9E9,9E9,9E9,9E9,9E9]];
        !Svejbundarcrep2:=[[0,0,0,0,0,0],[0,9E9,9E9,9E9,9E9,9E9]];



    ENDPROC

ENDMODULE