MODULE A_14048_9_Railing_ST1_LLLL
    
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
    LOCAL PERS num Th:=1113;

    !Height of railing (From backside of top rail to backside of bottom rail)
    LOCAL PERS num h:=1034;
    
    !Total lengh of railing (back to back)
    LOCAL PERS num l:=2212;

    !Final width of railing (Normally width of top rail)
    LOCAL PERS num w:=50;
    
    !Number of Posts
    LOCAL PERS num n1:=4;
    
    !Number of Balusters
    LOCAL PERS num n2:=21;
    
    !Distance Between <<!!***Right SIDE***!!>> of first post scabilon and disk surface
    LOCAL PERS num ds:=1629;   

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
    LOCAL PERS num OdP{5}:=[0,737,1467,2204,0];
    
    !Corrected top position of Railing posts (abreviated as CorrPT)
    LOCAL PERS pos CorrPT{5}:=[[1.36216,-3.20632,-4.08688],[4.78611,-0.871084,733.887],[1.21496,1.58463,1465.5],[-0.736824,3.12614,2196.83],[0,0,0]];
    
    !Corrected Bottom position of Railing posts (abreviated as CorrPB)
    LOCAL PERS pos CorrPB{5}:=[[-4.80902,-1.02467,1.60296],[-2.53574,1.05087,744.065],[-2.57674,3.5512,1471.68],[-2.32965,5.4397,2200.39],[0,0,0]];
    
    !Ordinate Dimensions of Balusters (abreviated as odB)
    !Put origin on right side of railing then dimention for first internal edge after that all right side of railing's post to the end
    !Refer to page 10 of <<Railing code analysis>>
    LOCAL PERS num OdB{50}:=  [92,184,276,369,461,553,645,828,920,1011
                        ,1102,1193,1285,1376,1559,1651,1743,1836,1928,2020
                        ,2112,1893,1980,2066,2153,2610,2704,2729.3,2820.4,2911.6
                        ,3002.7,3093.9,3185,3276.1,3367.3,3458.4,3549.6,3640.7,3731.9,0
                        ,0,0,0,0,0,0,0,0,0,0];

    !Corrected top position of Balusters (abreviated as CorrBT)
    LOCAL PERS pos CorrBT{50}:=[[3.00179,-2.2902,86.2061],[3.66138,-1.63284,177.642],[4.23871,-1.55433,267.454],[3.74006,-0.988577,359.636],[4.30334,-0.746665,456.247]
                        ,[3.577,-0.908129,546.546],[5.01045,-0.989288,639.44],[5.8875,-0.746169,821.701],[5.72172,-0.346059,913.942],[5.63112,0.132496,1003.88]
                        ,[6.03979,0.541292,1093.84],[5.2272,1.02234,1186.05],[4.67685,1.18324,1278.45],[5.54106,1.02332,1367.93],[3.70923,1.67326,1550.94]
                        ,[2.69187,1.59424,1643.19],[3.01371,2.00054,1736.95],[2.26503,2.3208,1826.97],[0.844713,2.32184,1920.5],[0.272583,2.64738,2011.85]
                        ,[0.271282,3.1348,2104.65],[3.18213,1.84363,1889.99],[2.61293,1.75866,1977.16],[3.56377,1.76084,2061.23],[2.03495,1.35919,2152.74]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]];

    !Corrected bottom position of Balusters (abreviated as CorrBB)
    LOCAL PERS pos CorrBB{50}:=[[-2.48352,-0.0175305,87.218],[-2.70692,0.558453,180.613],[-2.7971,0.71602,276.725],[-2.64091,0.960509,367.721],[-1.9274,1.4492,458.359]
                        ,[-2.66411,1.69239,550.727],[-2.48806,1.28293,641.362],[-2.5084,2.18659,825.153],[-1.99774,2.74832,915.58],[-2.22206,3.06362,1008.57]
                        ,[-1.58092,3.71229,1098.78],[-2.38745,4.0322,1194.31],[-1.90775,3.8719,1282.82],[-2.38851,3.55197,1376],[-2.53002,4.5956,1554.33]
                        ,[-2.37756,4.99269,1649.27],[-2.47779,5.32301,1739.18],[-2.57656,5.56711,1833.62],[-1.5952,5.40469,1926.22],[-2.4908,5.73247,2016.08]
                        ,[-2.55969,5.48591,2106.58],[0.0278091,2.98048,1891.1],[-1.2368,2.89992,1978.35],[-2.31405,2.32779,2063.46],[-1.35977,2.00157,2151.9]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]];
                        
    LOCAL PERS num wobjA:=45; !Angle of table

    LOCAL PERS num partCounter:=4; !counter
    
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

    LOCAL PERS num dx:=100;    !X coordination of inside Down right edge of part
    LOCAL PERS num dy:=-509;  !Y coordination of Down right edge of part
    LOCAL PERS num dz:=1629;    !Z coordination of Down right edge of part

    !**************************************************************************************************************    
    !**************************Special robot targets to use in procedures and functions****************************    
    !**************************Search positioning targets aimed vertically to the part*****************************
    !*******************Weld positioning targets have special angels in different positions************************    
    !**************************************************************************************************************    

    !Reference Robtarget shows Down, inside part of frame (Abreviated as RefT page 25 of <<Sotware analysis handbook>> )
    LOCAL PERS robtarget RefT:= [[75,-542,1601],[0.5,-0.5,-0.5,0.5],[1,-2,1,0],[370,9E+09,9E+09,9E+09,0,9E+09]];!wRot1
    
    LOCAL PERS robtarget RT:= [[0,0,0],[0.5,-0.5,-0.5,0.5],[0,0,-1,0],[950,9E+09,9E+09,9E+09,0,9E+09]];!wRot1
    
    LOCAL PERS robtarget RT0 := [[0,0,-1],[0.5,-0.5,-0.5,0.5],[1,-1,0,0],[2116,9E+09,9E+09,9E+09,0,9E+09]];!wobjUse\ using for search positions and Weld_2G_H and Weld_2G_V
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
    
    LOCAL PERS wobjdata wobjSt1:=[FALSE,FALSE,"STN1",[[0,0,0],[1,0,0,0]],[[101,-510,1616],[1,0,0,0]]];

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
    
    PROC Main_A_14048_9_Railing_ST1_LLLL()
        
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
            TPReadNum t4,  "(Roundbar diameter, Pipe height)";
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
        weldCorner WobjN, 1, Odp{1},CorrPT{1},1;
        
        !Top Second Post weld up to (n1-1)th Post
        FOR i FROM 2 TO n1-1 DO
        WobjN:=WobjCorr (wobjSt1,OdP{i},1,h,w,t2,t1,t2,t3,t4);
        weldCorner WobjN, 2, Odp{i},CorrPT{i},1;
        ENDFOR
       
        !Top last Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{n1},2,h,w,t2,t1,t2,t3,t4);
        weldCorner WobjN, 3, Odp{n1},CorrPT{n1},2;
        
        MoveJ Offs(overST1,0,h/2,0), v1000, z50, tWeldGun\WObj:=wRot1;            
    
        !top side of Balusters welding
        FOR i FROM 1 TO n2 DO
            WobjN:=WobjCorr (wobjSt1,OdB{i},5,h,w,t2,t1,t2,t3,t4);
            Weld_Bal_N WobjN,OdB{i},CorrBT{i},t3,t4;
        ENDFOR

        !Move to other side
        MoveJ safeST1_0, v1000, z50, tWeldGun;            
        
        SetDO doExhaustStn1, 0;

        PosSearchBottom;
        
        SetDO doExhaustStn1,1;
        
        !Bottom first Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{1},3,h,w,t2,t1,t2,t3,t4);
        weldCorner WobjN, 4,Odp{1},CorrPB{1},3;

        FOR i FROM 2 TO n1-1 DO
            
            !Bottom Second Post weld up to (n1-1)th Post
            WobjN:=WobjCorr (wobjSt1,OdP{i},3,h,w,t2,t1,t2,t3,t4);
            weldCorner WobjN, 5, Odp{i},CorrPB{i},3;
        
        ENDFOR
        
        !Top last Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{n1},4,h,w,t2,t1,t2,t3,t4);
        weldCorner WobjN, 6, Odp{n1},CorrPB{n1},4;

        !Bottom side of Balusters welding
        FOR i FROM 1 TO n2 DO
            WobjN:=WobjCorr (wobjSt1,OdB{i},6,h,w,t2,t1,t2,t3,t4);
            Weld_Bal_S WobjN,OdB{i},CorrBB{i},t3,t4;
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
        dx:=60+40;
        wobjSt1.oframe.trans:=wRot1.oframe.trans+[dx,dy,dz];
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
        
        PosSearchTop;
        
        
        SetDO doExhaustStn1,1;
    
        !Top first Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{1},1,h,w,t2,t1,t2,t3,t4);
        Weld_2G_v WobjN,OdP{1},CorrPT{1},"OvT",t1;

        !Top Second Post weld up to (n1-1)th Post
        FOR i FROM 2 TO n1-1 DO
            WobjN:=WobjCorr (wobjSt1,OdP{i},1,h,w,t2,t1,t2,t3,t4);
            Weld_2G_V WobjN,OdP{i},CorrPT{i},"OvT",t1;
            Weld_2G_V WobjN,OdP{i},CorrPT{i},"RT",t1;
        ENDFOR
        
        !Top last Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{n1},2,h,w,t2,t1,t2,t3,t4);
        Weld_2G_v WobjN,OdP{n1},CorrPT{n1},"OvT",t1;
        
        MoveJ Offs(overST1,0,h/2,0), v1000, z50, tWeldGun\WObj:=wRot1;

        !Top side of Balusters welding
        FOR i FROM 1 TO n2 DO
            WobjN:=WobjCorr (wobjSt1,OdB{i},5,h,w,t2,t1,t2,t3,t4);
            Weld_Bal_N WobjN,OdB{i},CorrBT{i},t3,t4;
        ENDFOR
        MoveJ Offs(overST1,0,h/2,0), v1000, z50, tWeldGun\WObj:=wRot1;                

        SetDO doExhaustStn1,0;
        
        PosSearchBottom;

        SetDO doExhaustStn1,1;
            
        !Bottom first Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{1},3,h,w,t2,t1,t2,t3,t4);
        Weld_2G_H WobjN,OdP{1},CorrPB{1},"RB",t1;
        
        !Bottom Second Post weld up to (n1-1)th Post
        FOR i FROM 2 TO n1-1 DO
            WobjN:=WobjCorr (wobjSt1,OdP{i},3,h,w,t2,t1,t2,t3,t4);
            Weld_2G_H WobjN,OdP{i},CorrPB{i},"RB",t1;
        ENDFOR

        !Bottom last Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{n1},4,h,w,t2,t1,t2,t3,t4);
        Weld_2G_H WobjN,OdP{n1},CorrPB{n1},"LB",t1;

        MoveJ Offs(overST1,0,h/2,0), v1000, z50, tWeldGun\WObj:=wRot1;            

        !Bottom side of Balusters welding
        FOR i FROM 1 TO n2 DO
            WobjN:=WobjCorr (wobjSt1,OdB{i},6,h,w,t2,t1,t2,t3,t4);
            Weld_Bal_S WobjN,OdB{i},CorrBB{i},t3,t4;
        ENDFOR

        !Move to other side
        MoveJ safeST1_0, v1000, z50, tWeldGun;    
        
        SetDO doExhaustStn1,0;
    
        Cleaning;
        StartStn1;
    
    ENDPROC

   

    LOCAL PROC weldCorner(wobjdata WobjN,num cornerPositionNumber, num Odp, pos CorrP , num sp)
        
        IF cornerPositionNumber=1 THEN
            
            Weld_3F_SW WobjN,OdP,CorrP,w;
            Weld_3G_E WobjN,OdP,CorrP,w;
            Weld_2G_H WobjN,OdP,CorrP,"RT",t1;
            
        ELSEIF cornerPositionNumber=2 THEN
            
            Weld_3F_SW WobjN,OdP,CorrP,w;
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t1;
            Weld_3F_SE WobjN,OdP,CorrP,w;
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z+t1;
            Weld_2G_H WobjN,OdP,CorrP,"MT",t1;
            
        ELSEIF cornerPositionNumber=3 THEN
            
            WobjN.oframe.trans.Z:= WobjN.oframe.trans.Z-t1;
            Weld_3F_SE WobjN,OdP,CorrP,w;

            WobjN.oframe.trans.Z:= WobjN.oframe.trans.Z+t1;
            Weld_3G_W WobjN,OdP,CorrP,w;
            
            WobjN.oframe.trans.Z:= WobjN.oframe.trans.Z-t1;
            Weld_2G_H WobjN,OdP,CorrP,"LT",t1;
            
        ELSEIF cornerPositionNumber=4 THEN
            
            Weld_3F_NW WobjN,OdP,CorrP,w;
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t1;
            Weld_3F_SW WobjN,OdP,CorrP,w;
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z+t1;
            Weld_2G_V WobjN,OdP,CorrP,"LB",t1;
            
        ELSEIF cornerPositionNumber=5 THEN
            
            Weld_3F_NW WobjN,OdP,CorrP,w;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t1;
            Weld_3F_NE WobjN,OdP,CorrP,w;
            
            WobjN.oframe.trans.y:=WobjN.oframe.trans.y-t1;
            Weld_3F_SE WobjN,OdP,CorrP,w;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z+t1;
            Weld_3F_SW WobjN,OdP,CorrP,w;
            
            WobjN.oframe.trans.y:=WobjN.oframe.trans.y+t1;
            Weld_2G_V WobjN,OdP,CorrP,"LB",t1;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t1;
            Weld_2G_V WobjN,OdP,CorrP,"LB",t1;
        
        ELSEIF cornerPositionNumber=6 THEN
            
            WobjN.oframe.trans.Z:= WobjN.oframe.trans.Z-t1;
            Weld_3F_NE WobjN,OdP,CorrP,w;
            Weld_3F_SE WobjN,OdP,CorrP,w;
            Weld_2G_V WobjN,OdP,CorrP,"RB",t1;
            
        ELSEIF cornerPositionNumber=7 THEN
            
            Weld_3F_NW WobjN,OdP,CorrP,w;
            Weld_3G_E WobjN,OdP,CorrP,w;
            Weld_2G_H WobjN,OdP,CorrP,"LB",t1;
            
        ELSEIF cornerPositionNumber=8 THEN
            
            Weld_3F_NW WobjN,OdP,CorrP,w;
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t1;
            Weld_3F_NE WobjN,OdP,CorrP,w;
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z+t1;
            Weld_2G_H WobjN,OdP,CorrP,"MB",t1;
        
        ELSEIF cornerPositionNumber=9 THEN
            
            Weld_3F_NE WobjN,OdP,CorrP,w;
            Weld_3G_W WobjN,OdP,CorrP,w;
            Weld_2G_H WobjN,OdP,CorrP,"LB",t1;

        ELSEIF cornerPositionNumber=10 THEN
            
            Weld_3F_SW WobjN,OdP,CorrP,w;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t2;
            Weld_3F_SE_L WobjN,OdP,CorrP,w,t2;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z+t2;
            Weld_2G_H WobjN,OdP,CorrP,"RT",t2;

        ELSEIF cornerPositionNumber=11 THEN
            
            Weld_3F_SE WobjN,OdP,CorrP,w;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z+t2;
            Weld_3F_SW_L WobjN,OdP,CorrP,w,t2;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t2;
            Weld_2G_H WobjN,OdP,CorrP,"LT",t2;

        ELSEIF cornerPositionNumber=12 THEN
            
            Weld_3F_NW WobjN,OdP,CorrP,w;

            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t2;
            Weld_3F_NE_L WobjN,OdP,CorrP,w,t2;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z+t2;
            Weld_2G_H WobjN,OdP,CorrP,"RB",t2;

        ELSEIF cornerPositionNumber=13 THEN
            
            Weld_3F_NE WobjN,OdP,CorrP,w;

            WobjN.oframe.trans.z:=WobjN.oframe.trans.z+t2;
            Weld_3F_NW_L WobjN,OdP,CorrP,w,t2;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t2;
            Weld_2G_H WobjN,OdP,CorrP,"LB",t2;

        ELSEIF cornerPositionNumber=14 THEN
            
            Weld_3F_NW WobjN,OdP,CorrP,w;
            Weld_3G_E WobjN,OdP,CorrP,w;
            
        ELSEIF cornerPositionNumber=15 THEN
            
            Weld_3F_NW WobjN,OdP,CorrP,w;
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t1;
            Weld_3F_NE WobjN,OdP,CorrP,w;
        
        ELSEIF cornerPositionNumber=16 THEN
            
            Weld_3F_NE WobjN,OdP,CorrP,w;
            Weld_3G_W WobjN,OdP,CorrP,w;
            
        ENDIF        
        
        !Weld_2G_H WobjN,OdP,CorrP,"LB",t2;
    ENDPROC
    
    !This procedure search all Top connections and store correct positions on position array
    LOCAL PROC PosSearchTop()
        
        SearchPrepare;

        SetWobjUse wobjSt1 ,0,0,0;
        
        !store the correctposition of top Posts
        FOR i FROM 1 TO n1-1 DO             
            CorrPT{i}:=PosCorr(wobjSt1,Odp{i},1, h,w,t2,t1,t2,t3,t4)+[0,0,Odp{i}];         
        ENDFOR
        
        CorrPT{n1}:=PosCorr(wobjSt1,odp{n1},2, h,w,t2,t1,t2,t3,t4)+[0,0,Odp{n1}];         

        !store the correctposition of top balusters
        FOR i FROM 1 TO n2 DO
            CorrBT{i}:=PosCorr(wobjSt1,OdB{i},5, h,w,t2,t1,t2,t3,t4)+[0,0,OdB{i}];       
        ENDFOR
        
        MoveJ Offs(overSt1,0,0,0), v1000, z50, tWeldGun\WObj:=wRot1;            
        
    ENDPROC
    
    !This procedure search all Bottom connections and store correct positions on position array
    LOCAL PROC PosSearchBottom()
        
        SearchPrepare;

        SetWobjUse wobjSt1 ,0,0,0;

        !store the correctposition of Bottom Posts
        FOR i FROM 1 TO n1-1 DO
            CorrPB{i}:=PosCorr(wobjSt1,Odp{i},3, h,w,t2,t1,t2,t3,t4)+[0,0,Odp{i}];         
        ENDFOR
        
        CorrPB{n1}:=PosCorr(wobjSt1,odp{n1},4, h,w,t2,t1,t2,t3,t4)+[0,0,Odp{n1}];        

        !store the correctposition of bottom balusters
        FOR i FROM 1 TO n2 DO
            CorrBB{i}:=PosCorr(wobjSt1,OdB{i},6, h,w,t2,t1,t2,t3,t4)+[0,0,OdB{i}];       
        ENDFOR
        
        MoveJ Offs(overSt1,0,0,0), v1000, z50, tWeldGun\WObj:=wRot1;
        !MoveJ Offs(overSt1,0,0,0), v1000, z50, tWeldGun\WObj:=wRot1;        
        
    ENDPROC
  
ENDMODULE