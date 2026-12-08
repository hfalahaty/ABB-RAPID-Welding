MODULE WeldTeach

    LOCAL VAR robtarget WeldTeach_P1;
    LOCAL VAR robtarget WeldTeach_P2;
    LOCAL VAR btnres answer;


     PROC WeldTeachMain()
         
         
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
!CONST string my_message{5}:= ["Message Line 1","Message Line 2",
!"Message Line 3","Message Line 4","Message Line 5"];
!CONST string my_buttons{2}:=["OK","Skip"];

!answer:= UIMessageBox (
!\Header:="UIMessageBox Header"
!\MsgArray:=my_message
!\BtnArray:=my_buttons
!\Icon:=iconInfo);
!IF answer = 1 THEN
!! Operator selection OK
!ELSEIF answer = 2 THEN
!! Operator selection Skip
!ELSE
!! No such case defined
!ENDIF
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

         

        ! --- ???? 1 ---
        TPWrite "Jog to point 1 and press OK";

        answer := UIMessageBox(
            \Header:="Point 1",
            \Message:="Jog to position, then press OK",
            \Buttons:=btnOKCancel
        );

        IF answer=2 THEN
            WeldTeach_P1 := CRobT(\Tool:=tool0 \WObj:=wobj0);
            TPWrite "Point 1 saved";
        ELSE
            TPWrite "Cancelled";
            RETURN;
        ENDIF


!        ! --- ??? ---
!        TPWrite "Start welding";

!        ArcL  p1, v100, fine, welddata1, seamdata1, tool0\WObj:=wobj0;
!        ArcL p2, v100, fine, welddata1, seamdata1, tool0\WObj:=wobj0;

    ENDPROC

    

ENDMODULE