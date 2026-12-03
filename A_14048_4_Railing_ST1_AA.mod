MODULE A_14048_4_Railing_ST1_AA
    
    !You can find explanation about the variables along with drawings, on which the variables are marked, in <<sotware analysis handbook>> pages 1 and 10.
    !You can find this document on system's backup USB, inside of documents folder.


    
    LOCAL PERS num hashem:=0; !Just for Spacing, Also this is my signature in all my project!
    

    !**************************************************************************************************************      
    !********************************************project no. 15542-1-IAM-0014**************************************  
    !************************************************************************************************************** 
    
    !**************************************************************************************************************      
    !********************************************Railing Dimention*************************************************    
    !**************************************************************************************************************      
    
    !Total Height of railing (From backside of top rail to backside of bottom rail)
    LOCAL PERS num Th:=1100;

    !Height of railing (From backside of top rail to backside of bottom rail)
    LOCAL PERS num h:=1100;
    
    !Total lengh of railing (back to back)
    LOCAL PERS num l:=2337;

    !Final width of railing (Normally width of top rail)
    LOCAL PERS num w:=50;
    
    !Number of Posts
    LOCAL PERS num n1:=2;
    
    !Number of Balusters
    LOCAL PERS num n2:=25;
    
    !Distance Between <<!!***Right SIDE***!!>> of first post scabilon and disk surface
    LOCAL PERS num ds:=1610;   

    !Distance between balusters
    LOCAL PERS num d1:=85;
    
    !Flatbars thicknes (Top rail, Bottom rail, Posts)
    LOCAL PERS num t1:=8;

    !Angle profil thicknes
    LOCAL PERS num t2:=3;

    !Balusters width (Roundbar diameter, Pipe width)
    LOCAL PERS num t3:=8;

    !Balusters Height (Roundbar diameter, Pipe width)
    LOCAL PERS num t4:=30;

    !Ordinate Dimensions of railing's Posts (abreviated as odP)
    !Put origin on right side of railing then dimention for first internal edge after that all right side of railing's post to the end
    !Refer to page 10 of <<Railing code analysis>>
    LOCAL PERS num OdP{5}:=[0,2240,1697,2797,0];
    
    !Corrected top position of Railing posts (abreviated as CorrPT)
    LOCAL PERS pos CorrPT{5}:=[[4.98282,-1.47523,-1.67413],[0.000811577,0.532462,2238.14],[3.16634,1.27444,1698.51],[0,0,0],[0,0,0]];
    
    !Corrected Bottom position of Railing posts (abreviated as CorrPB)
    LOCAL PERS pos CorrPB{5}:=[[-3.2275,0.241381,-1.96338],[-0.0521584,1.52589,2239.05],[2.42629,3.14055,1697.42],[0,0,0],[0,0,0]];
    
    !Ordinate Dimensions of Balusters (abreviated as odB)
    !Put origin on right side of railing then dimention for first internal edge after that all right side of railing's post to the end
    !Refer to page 10 of <<Railing code analysis>>
    LOCAL PERS num OdB{50}:=  [82,169,255,342,429,516,603,690,775,861
                        ,946,1032,1118,1203,1289,1374,1460,1545,1632,1719
                        ,1806,1893,1980,2066,2153,2610,2704,2729.3,2820.4,2911.6
                        ,3002.7,3093.9,3185,3276.1,3367.3,3458.4,3549.6,3640.7,3731.9,0
                        ,0,0,0,0,0,0,0,0,0,0];

    !Corrected top position of Balusters (abreviated as CorrBT)
    LOCAL PERS pos CorrBT{50}:=[[4.18626,-0.477144,80.1684],[3.77933,0.16681,166.041],[5.63391,0.820101,254.723],[4.98981,1.13916,340.28],[4.99922,1.77797,425.075]
                        ,[5.4702,2.09614,512.556],[5.15559,1.69717,598.668],[5.95547,1.21586,684.225],[5.87769,1.37555,768.991],[6.02884,1.53484,857.31]
                        ,[5.79437,1.61322,943.713],[6.19689,1.61446,1027.84],[6.78528,1.93163,1111.49],[5.63289,1.84952,1199.97],[4.43874,1.69351,1285.31]
                        ,[4.75772,1.69288,1367.65],[5.38919,1.85236,1455.27],[4.43413,1.53398,1540.11],[4.27565,1.37226,1627.99],[4.10422,1.53183,1715.23]
                        ,[4.27993,1.53224,1802.39],[2.57156,1.13604,1888.35],[1.05184,1.05646,1974.63],[1.38736,1.36826,2063.71],[-1.23968,0.89647,2149.32]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]];

    !Corrected bottom position of Balusters (abreviated as CorrBB)
    LOCAL PERS pos CorrBB{50}:=[[-1.18623,0.0536241,79.1979],[-1.51152,1.26479,164.112],[-1.43694,1.83654,251.517],[-1.11863,2.00087,338.823],[-0.366307,1.6711,426.891]
                        ,[0.017724,2.49364,512.875],[-0.293085,2.97785,599.105],[-1.09788,2.90056,688.238],[-0.536724,3.622,773.995],[-0.308124,4.01276,857.44]
                        ,[0.276005,4.01474,942.941],[0.523497,3.85425,1029.03],[0.924108,4.01859,1117.48],[0.0384121,3.93802,1201.53],[0.608706,3.93691,1286.44]
                        ,[0.18726,4.01657,1373.73],[1.40104,3.85843,1458.07],[0.680353,3.53829,1543.75],[0.603677,3.38002,1631.93],[0.748753,3.46169,1716.81]
                        ,[0.203585,3.22626,1807.12],[1.13519,2.90254,1891.91],[-0.622102,2.58023,1977.92],[-1.70442,2.24706,2063.62],[-0.213372,2.00402,2153.54]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]];
                        
    LOCAL PERS num wobjA:=45; !Angle of table

    LOCAL PERS num partCounter:=3; !counter
    
    !**************************************************************************************************************    
    !**********************************************local variables*************************************************    
    !**************************************************************************************************************

    LOCAL VAR num PosAn; !Angle of Table
    LOCAL VAR num i;
    LOCAL VAR num j;
    LOCAL VAR num s; !for TPReadFK selector
    LOCAL VAR num testvar;
    
    LOCAL VAR pos testpos;
    LOCAL VAR pose PoseOffs;
    
    !**************************************************************************************************************    
    !**********************************************local Persistent*************************************************    
    !**************************************************************************************************************

    LOCAL PERS num dx:=90;    !X coordination of inside Down right edge of part
    LOCAL PERS num dy:=-542;  !Y coordination of Down right edge of part
    LOCAL PERS num dz:=1610;    !Z coordination of Down right edge of part

    !**************************************************************************************************************    
    !**************************Special robot targets to use in procedures and functions****************************    
    !**************************Search positioning targets aimed vertically to the part*****************************
    !*******************Weld positioning targets have special angels in different positions************************    
    !**************************************************************************************************************    

    !Reference Robtarget shows Down, inside part of frame (Abreviated as RefT page 25 of <<Sotware analysis handbook>> )
    LOCAL PERS robtarget RefT:= [[75,-542,1601],[0.5,-0.5,-0.5,0.5],[1,-2,1,0],[370,9E+09,9E+09,9E+09,0,9E+09]];!wRot1
    
    LOCAL PERS robtarget RT:= [[0,0,0],[0.5,-0.5,-0.5,0.5],[0,0,-1,0],[950,9E+09,9E+09,9E+09,0,9E+09]];!wRot1
    
    LOCAL PERS robtarget RT0 := [[0,0,-1],[0.5,-0.5,-0.5,0.5],[1,-1,0,0],[2097,9E+09,9E+09,9E+09,0,9E+09]];!wobjUse\ using for search positions and Weld_2G_H and Weld_2G_V
    LOCAL PERS robtarget RT1 := [[0,-2,0],[0.93,-0.19,-0.25,0.19],[1,-1,-1,0],[1306.45,9E+09,9E+09,9E+09,0,9E+09]];!wobjUse\ using for Weld_3G_E
    LOCAL PERS robtarget RT2 := [[0,0,0],[0.45,-0.76,-0.47,0.09],[0,-2,1,1],[3356.99,9E+09,9E+09,9E+09,40,9E+09]];!wobjUse\ using for Weld_3F_SW and Weld_3F_SW_L
    LOCAL PERS robtarget Rt3 := [[0,0,0],[0.76,-0.45,-0.09,0.47],[1,-1,-1,0],[4621.83,9E+09,9E+09,9E+09,40,9E+09]];!wobjUse\ using for Weld_3F_SE and Weld_3F_SE_L
    LOCAL PERS robtarget RT4 := [[0,-2,0],[0.3,-0.6,-0.73,0.13],[0,-2,1,1],[5369.73,9E+09,9E+09,9E+09,0,9E+09]];!wobjUse\ using for Weld_3G_W
    LOCAL PERS robtarget RT5 := [[0,0,0],[0.45,0.76,-0.47,-0.09],[1,-1,1,0],[3356.99,9E+09,9E+09,9E+09,30,9E+09]];!wobjUse\ using for Weld_3F_NW and Weld_3F_NW_L
    LOCAL PERS robtarget RT6 := [[0,0,0],[0.76,0.45,-0.09,-0.47],[0,0,-2,0],[4621.83,9E+09,9E+09,9E+09,30,9E+09]];!wobjUse\ using for Weld_3F_NE and Weld_3F_NE_L

    LOCAL PERS robtarget RB1 := [[1,0,-6],[0.54,-0.75,-0.28,0.21],[1,-1,-1,0],[5041.78,9E+09,9E+09,9E+09,-30,9E+09]];!wobjUse\ using for  Weld_ARC_N
    LOCAL PERS robtarget RB2 := [[0,0,-7],[0.75,0.54,-0.21,-0.28],[0,-1,-2,0],[4542.11,9E+09,9E+09,9E+09,30,9E+09]];!wobjUse\ using for  Weld_ARC_S
    
    !**************************************************************************************************************
    !********************************************Work Object data**************************************************    
    !**************************************************************************************************************   
    
    LOCAL PERS wobjdata wobjSt1:=[FALSE,FALSE,"STN1",[[0,0,0],[1,0,0,0]],[[91,-543,1597],[1,0,0,0]]];

    !**************************************************************************************************************    
    !*************************************************OLD DATA*****************************************************    
    !**************************************************************************************************************    
    
    !I take this variables from old program, still doesn't have any idea about them
    !Maybe in the future try to change them!!!!
    !timeSFRJ2Sr for svejse tid.
    local var num time2SFRJ2S_1;
    local VAR clock TT3;
    local PERS num time2SFRJ2s_2:=0;
    local VAR clock TT4;
    
    !**************************************************************************************************************    
    !*************************************************Local Variables********************************************** 
    !**************************************************************************************************************    
    
    LOCAL VAR pose RTSx;
    LOCAL VAR pose RTSy;
    LOCAL VAR pose RTSz;
    LOCAL VAR num myX;
    LOCAL VAR num myY;
    LOCAL VAR num myZ;
    
    LOCAL VAR wobjdata Cwobj; 
    LOCAL VAR pos myPos;     
    
    !**************************************************************************************************************    
    
    PROC Main_A_14048_4_Railing_ST1_AA()
        
    !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!##################################################!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    
        s:=0;
        TPErase;
        TPReadFK s, "Is it new Railing project?",
            "Yes",
            "No",
            "",
            "",
            "";       
        IF s=1 THEN
            ReadyToWork 1;
            RailingJob TRUE;
        ELSE
            RailingJob FALSE;
        ENDIF
        
        EndOfWork;

    !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!##################################################!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!     
        
    ENDPROC

    !This procedure used for data entry ( refer to page 1 of sotware analysis handbook )    
    LOCAL PROC DataEntry()
        
        s:=0;
        WHILE s<>1 DO !Main Dimentions (Height, Lengh and Width)
            !Data entry
            TPErase;
            TPWrite "****************************************";
            TPWrite "************Main Data Entry************";
            TPWrite "****************************************";       
            TPReadNum Th,  "Enter Total Height";
            TPWrite "****************************************";
            TPReadNum h,  "Enter Height of railing (Back to Back)";
            TPWrite "****************************************";
            TPReadNum l, "Enter lengh of railing (Back to Back)";
            TPWrite "****************************************";
            TPWrite "Enter width of railing";
            TPReadNum w,  "(Normally width of top rail)";     
            
            !Data show
            TPErase;
            TPWrite "****************************************";
            TPWrite "************Main Data Entry************";
            TPWrite "****************************************";
            TPWrite "Total Height= "\Num:=Th;
            TPWrite "Height of railing (Back to Back)= "\Num:=h;
            TPWrite "Distance Between:";
            TPWrite "lengh of railing (Back to Back)= "\Num:=l;
            TPWrite "width of railing= "\Num:=w;
            
            !User acceptence
            TPReadFK s,
            "Are you sure about numbers?",
            "Yes",
            "No",
            "",
            "",
            "";
        ENDWHILE 
        
        s:=0;
        WHILE s<>1 DO !Ordinate dimensions of posts
            TPErase;
            TPWrite "****************************************";
            TPWrite "******Ordinate dimensions (Posts)*******";
            TPWrite "****************************************";
            TPReadNum n1,  "Enter Number of Posts";
            TPWrite "Enter ordinate dimensions of posts";
                FOR i FROM 1 TO n1 DO
                !TPWrite "text "\Num:=i;
                TPReadNum OdP{i}, "";            
                ENDFOR

            !User acceptence
            TPReadFK s,
            "Are you sure about numbers?",
            "Yes",
            "No",
            "",
            "",
            "";
        ENDWHILE

        s:=0;
        WHILE s<>1 DO !Ordinate dimensions of Balusters
            TPErase;
            TPWrite "****************************************";
            TPWrite "****Ordinate dimensions (Balusters)*****";
            TPWrite "****************************************";
            TPReadNum n2,  "Enter Number of Balusters";
            TPWrite "Enter ordinate dimensions of Balusters";
                FOR i FROM 1 TO n2 DO
                !TPWrite "text "\Num:=i;
                TPReadNum OdB{i}, "";            
                ENDFOR
                
            !User acceptence
            s:=0;
            TPReadFK s,
            "Are you sure about numbers?",
            "Yes",
            "No",
            "",
            "",
            "";
        ENDWHILE

        s:=0;
        WHILE s<>1 DO !Other dimentions    

            !Data entry
            TPErase;
            TPWrite "****************************************";
            TPWrite "************Other dimensions************";
            TPWrite "****************************************";
            TPWrite "Enter Flatbars thicknes";
            TPReadNum t1,  "(Top rail, Bottom rail, Posts)";
            TPWrite "****************************************";
!            TPWrite "Enter Angle thicknes";
!            TPReadNum t2,  "";
            TPWrite "****************************************";
            TPWrite "Enter Balusters width";
            TPReadNum t3,  "(Roundbar diameter, Pipe width)";
            TPWrite "Enter Balusters height";
            TPReadNum t4,  "(Roundbar diameter, Pipe width)";
            TPWrite "         Enter distance Between ";
            TPWrite "<<!!***LEFT SIDE***!!>> of first Post";
            TPWrite "           and disk surface";
            TPReadNum ds,  "";
            
    !Distance Between <<!!***LEFT SIDE***!!>> of first Baluster and disk surface
            

            !Data show
            TPErase;
            TPWrite "****************************************";
            TPWrite "************Other dimensions************";
            TPWrite "****************************************";
            TPWrite "Flatbars thicknes= "\Num:=t1;
!            TPWrite "Angle thicknes= "\Num:=t2;
            TPWrite "Balusters Width= "\Num:=t3;
            TPWrite "Balusters Height= "\Num:=t4;
            TPWrite "Reference Distance= "\Num:=ds;
            
            !User acceptence
            s:=0;
            TPReadFK s,                
            "Are you sure about numbers?",
            "Yes",
            "No",
            "",
            "",
            "";
        ENDWHILE
        
        partCounter:=0;
        
        dx:=60;
        dy:=-(h-2*t1)/2;
        dz:=ds;
        
        SetWobjUse wRot1,dx,dy,dz;
        wobjSt1:=wobjUse;
        wobjSt1.oframe.trans:=wRot1.oframe.trans+[dx,dy,dz];
        
        StartStn1;

        MoveJ safeSt1_0, v1000, z50, tWeldGun\WObj:=wobj0;
        MoveJ overSt1, v1000, z50, tWeldGun\WObj:=wRot1;
        
        RT0.extax.eax_a:=wRot1.oframe.trans.z+ds+500;        
        MoveJ Offs(RT0,10,0,0), v1000, fine, tWeldGun\WObj:=wobjSt1;
        WaitTime 5;
        
        !wobjSt1.oframe.trans.x:=wRot1.oframe.trans.x+dx;
        !wobjSt1.oframe.trans.y:=wRot1.oframe.trans.y+dy;
        !wobjSt1.oframe.trans.z:=wRot1.oframe.trans.z+dz;
        
    ENDPROC    
    
    LOCAL PROC RailingJob(bool firstRailing)
        
        StartStn1;
        
        IF firstRailing THEN
            MoveJ HomeSt1_0,v1000,z50,tWeldGun\WObj:=wobj0;
            TPErase;
            TPWrite"!!!!You can load new parts for railing!!!!!";
            TPReadFK s, "!!!!!!!!press ok when ready to strat!!!!!!!",
                "ok",
                "",
                "",
                "",
                "";             
            DataEntry;
        ELSE
            MoveJ HomeSt1_0,v1000,z50,tWeldGun\WObj:=wobj0;
            TPErase;
            TPWrite"!!!!You can load new parts for railing!!!!!";
            TPReadFK s, "!!!!!!!!press ok when ready to strat!!!!!!!",
                "ok",
                "",
                "",
                "",
                "";             
                s:=0;
        ENDIF
            
        MoveJ safeSt1_0,v1000,z50,tWeldGun\WObj:=wobj0;
            WHILE s<>2 DO
                
                WeldingFront;
                
                UnloadTurn (FALSE);
                
                WeldingBack;
                
                UnloadTurn (TRUE);
                partCounter:=partCounter+1;
                s:=0;
                TPErase;
                TPWrite "number of maded pieces= "\Num:=partCounter;
                TPReadFK s, "Do you want to continue made another?",
                    "Yes",
                    "No",
                    "",
                    "",
                    "";       
                IF s=1 THEN
                    MoveJ HomeSt1_0,v1000,z50,tWeldGun\WObj:=wobj0;
                    TPErase;
                    TPWrite     "!!!!You can load new parts for railing!!!!!";
                    TPReadFK s, "!!!!!!!!press ok when ready to strat!!!!!!!",
                        "ok",
                        "",
                        "",
                        "",
                        "";      
                ELSE
                    MoveJ safeSt1,v1000,z50,tWeldGun\WObj:=wobj0;
                    MoveJ HomeSt1_0,v1000,z50,tWeldGun\WObj:=wobj0;
                ENDIF                
            ENDWHILE
    ENDPROC
    
     !This procedure welds on front side of railing
    LOCAL PROC WeldingFront()
        
        VAR wobjdata WobjN;
        VAR pose PoseOffs;
        
        !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
        dx:=60;
        wobjSt1.oframe.trans:=wRot1.oframe.trans+[dx,dy,dz];
        !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
       
        StartStn1;
        
        PosSearchTop;

        !WobjN:=wobjST1;

        SetDO doExhaustStn1,1;
   
        !Top first Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{1},1,h,w,t2,t1,t2,t3,t4);
        weldCorner WobjN, 10, Odp{1},CorrPT{1},1;
       
        !Top last Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{n1},2,h,w,t2,t1,t2,t3,t4);
        weldCorner WobjN, 11, Odp{n1},CorrPT{n1},2;
        
        MoveJ Offs(overST1,0,h/2,0), v1000, z50, tWeldGun\WObj:=wRot1;            
    
        !top side of Balusters welding
        FOR i FROM 1 TO n2 DO
            WobjN:=WobjCorr (wobjSt1,OdB{i},5,h,w,t2,t1,t2,t3,t4);
            Weld_Bal_N WobjN,OdB{i},CorrBT{i},0,t3,t4;
        ENDFOR

        !Move to other side
        MoveJ safeST1_0, v1000, z50, tWeldGun;            
        
        SetDO doExhaustStn1, 0;

        PosSearchBottom;
        
        SetDO doExhaustStn1,1;
        
        !Bottom first Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{1},3,h,w,t2,t1,t2,t3,t4);
        weldCorner WobjN, 12,Odp{1},CorrPB{1},3;

        !Top last Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{n1},4,h,w,t2,t1,t2,t3,t4);
        weldCorner WobjN, 13, Odp{n1},CorrPB{n1},4;

        !Bottom side of Balusters welding
        FOR i FROM 1 TO n2 DO
            WobjN:=WobjCorr (wobjSt1,OdB{i},6,h,w,t2,t1,t2,t3,t4);
            Weld_Bal_S WobjN,OdB{i},CorrBB{i},0,t3,t4;
        ENDFOR

        SetDO doExhaustStn1,0;
        
        !Move to other side
        MoveJ safeST1_0, v1000, z50, tWeldGun;   
        
        Cleaning;
        StartStn1;
    
    ENDPROC
    
    !This procedure welds on back side of railing
    LOCAL PROC WeldingBack()
        
        VAR wobjdata WobjN;
        VAR pose PoseOffs;

!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
        dx:=60+30;
        wobjSt1.oframe.trans:=wRot1.oframe.trans+[dx,dy,dz];
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
        
        PosSearchTop;
        
        
        SetDO doExhaustStn1,1;
    
        !Top first Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{1},1,h,w,t2,t1,t2,t3,t4);
        Weld_2G_H WobjN,OdP{1},CorrPT{1},"RT",w;

        !Top last Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{n1},2,h,w,t2,t1,t2,t3,t4);
        Weld_2G_H WobjN,OdP{n1},CorrPT{n1},"LT",w;
        
        MoveJ Offs(overST1,0,h/2,0), v1000, z50, tWeldGun\WObj:=wRot1;

        !Top side of Balusters welding
        FOR i FROM 1 TO n2 DO
            WobjN:=WobjCorr (wobjSt1,OdB{i},5,h,w,t2,t1,t2,t3,t4);
            Weld_Bal_N WobjN,OdB{i},CorrBT{i},0,t3,t4;
        ENDFOR
        MoveJ Offs(overST1,0,h/2,0), v1000, z50, tWeldGun\WObj:=wRot1;                

        SetDO doExhaustStn1,0;
        
        PosSearchBottom;

        SetDO doExhaustStn1,1;
            
        !Bottom first Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{1},3,h,w,t2,t1,t2,t3,t4);
        Weld_2G_H WobjN,OdP{1},CorrPB{1},"RB",w;
        
        !Bottom last Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{n1},4,h,w,t2,t1,t2,t3,t4);
        Weld_2G_H WobjN,OdP{n1},CorrPB{n1},"LB",w;

        MoveJ Offs(overST1,0,h/2,0), v1000, z50, tWeldGun\WObj:=wRot1;            

        !Bottom side of Balusters welding
        FOR i FROM 1 TO n2 DO
            WobjN:=WobjCorr (wobjSt1,OdB{i},6,h,w,t2,t1,t2,t3,t4);
            Weld_Bal_S WobjN,OdB{i},CorrBB{i},0,t3,t4;
        ENDFOR

        !Move to other side
        MoveJ safeST1_0, v1000, z50, tWeldGun;    
        
        SetDO doExhaustStn1,0;
    
        Cleaning;
        StartStn1;
    
    ENDPROC

   

    LOCAL PROC weldCorner(wobjdata WobjN,num cornerPositionNumber, num Odp, pos CorrP , num sp)
        
        IF cornerPositionNumber=1 THEN
            
            Weld_3F_SW WobjN,OdP,CorrP,PosAn,w;
            Weld_3G_E WobjN,OdP,CorrP,PosAn,w;
            Weld_2G_H WobjN,OdP,CorrP,"RT",t1;
            
        ELSEIF cornerPositionNumber=2 THEN
            
            Weld_3F_SW WobjN,OdP,CorrP,PosAn,w;
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t1;
            Weld_3F_SE WobjN,OdP,CorrP,PosAn,w;
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z+t1;
            Weld_2G_H WobjN,OdP,CorrP,"MT",t1;
            
        ELSEIF cornerPositionNumber=3 THEN
            
            WobjN.oframe.trans.Z:= WobjN.oframe.trans.Z-t1;
            Weld_3F_SE WobjN,OdP,CorrP,PosAn,w;

            WobjN.oframe.trans.Z:= WobjN.oframe.trans.Z+t1;
            Weld_3G_W WobjN,OdP,CorrP,PosAn,w;
            
            WobjN.oframe.trans.Z:= WobjN.oframe.trans.Z-t1;
            Weld_2G_H WobjN,OdP,CorrP,"LT",t1;
            
        ELSEIF cornerPositionNumber=4 THEN
            
            Weld_3F_NW WobjN,OdP,CorrP,PosAn,w;
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t1;
            Weld_3F_SW WobjN,OdP,CorrP,PosAn,w;
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z+t1;
            Weld_2G_V WobjN,OdP,CorrP,"LB",t1;
            
        ELSEIF cornerPositionNumber=5 THEN
            
            Weld_3F_NW WobjN,OdP,CorrP,PosAn,w;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t1;
            Weld_3F_NE WobjN,OdP,CorrP,PosAn,w;
            
            WobjN.oframe.trans.y:=WobjN.oframe.trans.y-t1;
            Weld_3F_SE WobjN,OdP,CorrP,PosAn,w;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z+t1;
            Weld_3F_SW WobjN,OdP,CorrP,PosAn,w;
            
            WobjN.oframe.trans.y:=WobjN.oframe.trans.y+t1;
            Weld_2G_V WobjN,OdP,CorrP,"LB",t1;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t1;
            Weld_2G_V WobjN,OdP,CorrP,"LB",t1;
        
        ELSEIF cornerPositionNumber=6 THEN
            
            WobjN.oframe.trans.Z:= WobjN.oframe.trans.Z-t1;
            Weld_3F_NE WobjN,OdP,CorrP,PosAn,w;
            Weld_3F_SE WobjN,OdP,CorrP,PosAn,w;
            Weld_2G_V WobjN,OdP,CorrP,"LB",t1;
            
        ELSEIF cornerPositionNumber=7 THEN
            
            Weld_3F_NW WobjN,OdP,CorrP,PosAn,w;
            Weld_3G_E WobjN,OdP,CorrP,PosAn,w;
            Weld_2G_H WobjN,OdP,CorrP,"RB",t1;
            
        ELSEIF cornerPositionNumber=8 THEN
            
            Weld_3F_NW WobjN,OdP,CorrP,PosAn,w;
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t1;
            Weld_3F_NE WobjN,OdP,CorrP,PosAn,w;
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z+t1;
            Weld_2G_H WobjN,OdP,CorrP,"MB",t1;
        
        ELSEIF cornerPositionNumber=9 THEN
            
            Weld_3F_NE WobjN,OdP,CorrP,PosAn,w;
            Weld_3G_W WobjN,OdP,CorrP,PosAn,w;
            Weld_2G_H WobjN,OdP,CorrP,"LB",t1;

        ELSEIF cornerPositionNumber=10 THEN
            
            Weld_3F_SW WobjN,OdP,CorrP,PosAn,w;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t2;
            Weld_3F_SE_L WobjN,OdP,CorrP,PosAn,w,t2;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z+t2;
            Weld_2G_H WobjN,OdP,CorrP,"RT",t2;

        ELSEIF cornerPositionNumber=11 THEN
            
            Weld_3F_SE WobjN,OdP,CorrP,PosAn,w;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z+t2;
            Weld_3F_SW_L WobjN,OdP,CorrP,PosAn,w,t2;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t2;
            Weld_2G_H WobjN,OdP,CorrP,"LT",t2;

        ELSEIF cornerPositionNumber=12 THEN
            
            Weld_3F_NW WobjN,OdP,CorrP,PosAn,w;

            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t2;
            Weld_3F_NE_L WobjN,OdP,CorrP,PosAn,w,t2;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z+t2;
            Weld_2G_H WobjN,OdP,CorrP,"RB",t2;

        ELSEIF cornerPositionNumber=13 THEN
            
            Weld_3F_NE WobjN,OdP,CorrP,PosAn,w;

            WobjN.oframe.trans.z:=WobjN.oframe.trans.z+t2;
            Weld_3F_NW_L WobjN,OdP,CorrP,PosAn,w,t2;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t2;
            Weld_2G_H WobjN,OdP,CorrP,"LB",t2;

        ENDIF        
        
        !Weld_2G_H WobjN,OdP,CorrP,"LB",t2;
    ENDPROC
    
    !This procedure search all Top connections and store correct positions on position array
    LOCAL PROC PosSearchTop()
        
        SearchPrepare;

        SetWobjUse wobjSt1 ,0,0,0;
        
        !store the correctposition of top Posts
        FOR i FROM 1 TO n1-1 DO             
            CorrPT{i}:=PosCorr(wobjSt1,Odp{i},1,0, h,w,t2,t1,t2,t3,t4)+[0,0,Odp{i}];         
        ENDFOR
        
        CorrPT{n1}:=PosCorr(wobjSt1,odp{n1},2,0, h,w,t2,t1,t2,t3,t4)+[0,0,Odp{n1}];         

        !store the correctposition of top balusters
        FOR i FROM 1 TO n2 DO
            CorrBT{i}:=PosCorr(wobjSt1,OdB{i},5,0, h,w,t2,t1,t2,t3,t4)+[0,0,OdB{i}];       
        ENDFOR
        
        MoveJ Offs(overSt1,0,0,0), v1000, z50, tWeldGun\WObj:=wRot1;            
        
    ENDPROC
    
    !This procedure search all Bottom connections and store correct positions on position array
    LOCAL PROC PosSearchBottom()
        
        SearchPrepare;

        SetWobjUse wobjSt1 ,0,0,0;

        !store the correctposition of Bottom Posts
        FOR i FROM 1 TO n1-1 DO
            CorrPB{i}:=PosCorr(wobjSt1,Odp{i},3,0, h,w,t2,t1,t2,t3,t4)+[0,0,Odp{i}];         
        ENDFOR
        
        CorrPB{n1}:=PosCorr(wobjSt1,odp{n1},4,0, h,w,t2,t1,t2,t3,t4)+[0,0,Odp{n1}];        

        !store the correctposition of bottom balusters
        FOR i FROM 1 TO n2 DO
            CorrBB{i}:=PosCorr(wobjSt1,OdB{i},6,0, h,w,t2,t1,t2,t3,t4)+[0,0,OdB{i}];       
        ENDFOR
        
        MoveJ Offs(overSt1,0,0,0), v1000, z50, tWeldGun\WObj:=wRot1;
        !MoveJ Offs(overSt1,0,0,0), v1000, z50, tWeldGun\WObj:=wRot1;        
        
    ENDPROC
  
ENDMODULE