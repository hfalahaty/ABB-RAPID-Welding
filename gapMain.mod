%%%
  VERSION:1
  LANGUAGE:ENGLISH
%%%

MODULE gapMain
    
    
    PROC main()
        
        Main_A_14048_9_Railing_ST1_LLLL;
        
        !A_LinearWeld_Main;
        
        !SetDO doExhaustStn2,1;
        !Stop;
        !SetDO doExhaustStn1,0;
        !Stop;
        
        !Railing_Sync;
        !MainTest;
        !Railing_St1_ASA;
        !Railing_St1_ALA;
        !Railing_St2_SS;
        !AAA_testMain;
        !Move_Calib_Positions;
        !ReadyToWork 1;
        !PMgrRunMenu mTeach1;
        !WeldTeachMain;
        !BEToolCheck;
        !gunclean;
        !EndOfWork;
        !straight_weld;

    ENDPROC
    
ENDMODULE
