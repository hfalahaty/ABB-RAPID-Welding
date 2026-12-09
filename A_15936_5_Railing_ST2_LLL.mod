MODULE A_15936_5_Railing_ST2_LLL
    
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
    LOCAL PERS num Th:=1200;

    !Height of railing (From backside of top rail to backside of bottom rail)
    LOCAL PERS num h:=1160;
    
    !Total lengh of railing (back to back)
    LOCAL PERS num l:=2328;

    !Final width of railing (Normally width of top rail)
    LOCAL PERS num w:=50;
    
    !Number of Posts
    LOCAL PERS num n1:=3;
    
    !Number of Balusters
    LOCAL PERS num n2:=22;
    
    !Distance Between <<!!***Right SIDE***!!>> of first post scabilon and disk surface
    LOCAL PERS num ds:=852;   

    !Distance between balusters
    LOCAL PERS num d1:=85;
    
    !Flatbars thicknes (Top rail, Bottom rail, Posts)
    LOCAL PERS num t1:=10;

    !Angle profil thicknes
    LOCAL PERS num t2:=3;

    !Balusters width (Roundbar diameter, Pipe width)
    LOCAL PERS num t3:=12;

    !Balusters Height (Roundbar diameter, Pipe width)
    LOCAL PERS num t4:=12;

    !Ordinate Dimensions of railing's Posts (abreviated as odP)
    !Put origin on right side of railing then dimention for first internal edge after that all right side of railing's post to the end
    !Refer to page 10 of <<Railing code analysis>>
    LOCAL PERS num OdP{5}:=[0,1159,2318,2204,0];
    
    !Corrected top position of Railing posts (abreviated as CorrPT)
    LOCAL PERS pos CorrPT{5}:=[[-0.0542955,-2.79085,0.940757],[0.504789,-3.19299,1161.24],[0.580963,-2.27772,2318.15],[-0.736824,3.12614,2196.83],[0,0,0]];
    
    !Corrected Bottom position of Railing posts (abreviated as CorrPB)
    LOCAL PERS pos CorrPB{5}:=[[4.84611,-0.4044,-0.805249],[3.07875,-1.05916,1162.81],[2.83212,0.164365,2314.43],[-2.32965,5.4397,2200.39],[0,0,0]];
    
    !Ordinate Dimensions of Balusters (abreviated as odB)
    !Put origin on right side of railing then dimention for first internal edge after that all right side of railing's post to the end
    !Refer to page 10 of <<Railing code analysis>>
    LOCAL PERS num OdB{50}:=  [95,192,288,385,482,579,675,772,869,966
                        ,1062,1254,1351,1447,1544,1641,1738,1834,1931,2028
                        ,2125,2221,1980,2066,2153,2610,2704,2729.3,2820.4,2911.6
                        ,3002.7,3093.9,3185,3276.1,3367.3,3458.4,3549.6,3640.7,3731.9,0
                        ,0,0,0,0,0,0,0,0,0,0];

    !Corrected top position of Balusters (abreviated as CorrBT)
    LOCAL PERS pos CorrBT{50}:=[[-2.85192,-2.90022,94.9717],[-4.29135,-2.97691,192.94],[-4.61909,-2.66015,291.433],[-2.85457,-2.18386,384.074],[-3.2512,-1.94222,479.597]
                        ,[-4.94347,-1.78538,577.167],[-3.90706,-2.18599,671.066],[-4.78069,-2.50063,768.155],[-1.08315,-2.65983,863.781],[-4.70005,-2.42812,962.234]
                        ,[-5.18689,-2.81704,1061.16],[-5.09244,-3.05942,1254.71],[-3.58071,-3.14035,1347.98],[-5.02036,-2.50464,1445.91],[-2.77369,-2.10714,1540.88]
                        ,[-1.57259,-2.34909,1635.36],[-5.09826,-2.19103,1734.47],[-4.45452,-2.26992,1834.2],[-3.4234,-2.34896,1925.69],[-5.02382,-1.70831,2025.83]
                        ,[-1.82077,-2.35106,2117.91],[-3.57004,-2.35246,2221.61],[2.61293,1.75866,1977.16],[3.56377,1.76084,2061.23],[2.03495,1.35919,2152.74]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]];

    !Corrected bottom position of Balusters (abreviated as CorrBB)
    LOCAL PERS pos CorrBB{50}:=[[-0.754681,-0.16723,92.7411],[1.61699,-0.00831399,189.269],[-3.33947,0.242828,290.428],[-1.80049,0.485917,385.412],[-0.989317,0.651294,482.15]
                        ,[-1.48045,0.569076,577.604],[-0.16264,0.324066,675.488],[-1.04259,0.243222,771.676],[-0.666336,0.0735756,864.384],[-0.915318,-0.176033,963.294]
                        ,[-1.8047,-0.419811,1059.66],[0.0619307,-0.418445,1253],[-0.910168,-0.419867,1352.5],[-0.735118,-0.00982691,1447.58],[-0.243302,0.319033,1544.99]
                        ,[-0.822938,0.395806,1638.77],[-3.97538,0.235074,1734.94],[-1.63759,0.318219,1829.25],[-2.44148,0.396854,1929.19],[6.21534,-1.215,2026.06]
                        ,[2.85758,-1.61668,2118.01],[4.43693,-0.805268,2221.54],[-1.2368,2.89992,1978.35],[-2.31405,2.32779,2063.46],[-1.35977,2.00157,2151.9]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]];
                        
    LOCAL PERS num wobjA:=45; !Angle of table

    LOCAL PERS num partCounter:=1; !counter
    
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

    LOCAL PERS num dx:=70;    !X coordination of inside Down right edge of part
    LOCAL PERS num dy:=-570;  !Y coordination of Down right edge of part
    LOCAL PERS num dz:=852;    !Z coordination of Down right edge of part

    !**************************************************************************************************************    
    !**************************Special robot targets to use in procedures and functions****************************    
    !**************************Search positioning targets aimed vertically to the part*****************************
    !*******************Weld positioning targets have special angels in different positions************************    
    !**************************************************************************************************************    

    !Reference Robtarget shows Down, inside part of frame (Abreviated as RefT page 25 of <<Sotware analysis handbook>> )
    LOCAL PERS robtarget RefT:= [[75,-542,1601],[0.5,-0.5,-0.5,0.5],[1,-2,1,0],[370,9E+09,9E+09,9E+09,0,9E+09]];!wRot1
    
    LOCAL PERS robtarget RT:= [[0,0,0],[0.5,-0.5,-0.5,0.5],[0,0,-1,0],[950,9E+09,9E+09,9E+09,0,9E+09]];!wRot1
    
    LOCAL PERS robtarget RT0 := [[0,0,-1],[0.5,-0.5,-0.5,0.5],[1,-1,0,0],[1340,9E+09,9E+09,9E+09,0,9E+09]];!wobjUse\ using for search positions and Weld_2G_H and Weld_2G_V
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
    
    LOCAL PERS wobjdata wobjSt2:=[FALSE,FALSE,"STN2",[[0,0,0],[1,0,0,0]],[[73,-571,840],[1,0,0,0]]];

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
    
    PROC Main_A_15936_5_Railing_ST2_LLL()
        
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
            ReadyToWork 2;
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
        
        SetWobjUse wRot2,dx,dy,dz;
        wobjSt2:=wobjUse;
        wobjSt2.oframe.trans:=wRot2.oframe.trans+[dx,dy,dz];
        
        StartStn2;

        MoveJ safeSt2_0, v1000, z50, tWeldGun\WObj:=wobj0;
        MoveJ overSt2, v1000, z50, tWeldGun\WObj:=wRot2;
        
        RT0.extax.eax_a:=wRot2.oframe.trans.z+ds+500;        
        MoveJ Offs(RT0,10,0,0), v1000, fine, tWeldGun\WObj:=wobjSt2;
        WaitTime 5;
        
        !wobjSt1.oframe.trans.x:=wRot1.oframe.trans.x+dx;
        !wobjSt1.oframe.trans.y:=wRot1.oframe.trans.y+dy;
        !wobjSt1.oframe.trans.z:=wRot1.oframe.trans.z+dz;
        
    ENDPROC    
    
    LOCAL PROC RailingJob(bool firstRailing)
        
        StartStn2;
        
        IF firstRailing THEN
            MoveJ HomeSt2_0,v1000,z50,tWeldGun\WObj:=wobj0;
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
            MoveJ HomeSt2_0,v1000,z50,tWeldGun\WObj:=wobj0;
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
            
        MoveJ safeSt2_0,v1000,z50,tWeldGun\WObj:=wobj0;
            WHILE s<>2 DO
                
                WeldingFront;
                
                UnloadTurn (FALSE);
                
                WeldingBack;
                
                UnloadTurn (TRUE);
                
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
                    MoveJ HomeSt2_0,v1000,z50,tWeldGun\WObj:=wobj0;
                    TPErase;
                    TPWrite     "!!!!You can load new parts for railing!!!!!";
                    TPReadFK s, "!!!!!!!!press ok when ready to strat!!!!!!!",
                        "ok",
                        "",
                        "",
                        "",
                        "";      
                ELSE
                    MoveJ safeSt2,v1000,z50,tWeldGun\WObj:=wobj0;
                    MoveJ HomeSt2_0,v1000,z50,tWeldGun\WObj:=wobj0;
                ENDIF                
            ENDWHILE
    ENDPROC
    
     !This procedure welds on front side of railing
    LOCAL PROC WeldingFront()
        
        VAR wobjdata WobjN;
        VAR pose PoseOffs;
        
        !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
        dx:=60;
        wobjSt2.oframe.trans:=wRot2.oframe.trans+[dx,dy,dz];
        !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
       
        PosSearchTop;

        !WobjN:=wobjST1;

        SetDO doExhaustStn2,1;
   
        !Top first Post weld
        WobjN:=WobjCorr (wobjSt2,OdP{1},1,h,w,t1,t1,t2,t3,t4);
        weldCorner WobjN, 1, Odp{1},CorrPT{1},1;
        
        !Top Second Post weld up to (n1-1)th Post
        FOR i FROM 2 TO n1-1 DO
        WobjN:=WobjCorr (wobjSt2,OdP{i},1,h,w,t1,t1,t2,t3,t4);
        weldCorner WobjN, 2, Odp{i},CorrPT{i},1;
        ENDFOR
       
        !Top last Post weld
        WobjN:=WobjCorr (wobjSt2,OdP{n1},2,h,w,t1,t1,t2,t3,t4);
        weldCorner WobjN, 3, Odp{n1},CorrPT{n1},2;
        
        MoveJ Offs(overST2,0,h/2,0), v1000, z50, tWeldGun\WObj:=wRot2;            
    
        !top side of Balusters welding
        FOR i FROM 1 TO n2 DO
            WobjN:=WobjCorr (wobjSt2,OdB{i},5,h,w,t1,t1,t2,t3,t4);
            Weld_ARC_N WobjN,OdB{i},CorrBT{i};
        ENDFOR

        !Move to other side
        MoveJ safeST2_0, v1000, z50, tWeldGun;            
        
        SetDO doExhaustStn2, 0;

        PosSearchBottom;
        
        SetDO doExhaustStn2,1;
        
        !Bottom first Post weld
        WobjN:=WobjCorr (wobjSt2,OdP{1},3,h,w,t1,t1,t2,t3,t4);
        weldCorner WobjN, 4,Odp{1},CorrPB{1},3;

        FOR i FROM 2 TO n1-1 DO
            
            !Bottom Second Post weld up to (n1-1)th Post
            WobjN:=WobjCorr (wobjSt2,OdP{i},3,h,w,t1,t1,t2,t3,t4);
            weldCorner WobjN, 5, Odp{i},CorrPB{i},3;
        
        ENDFOR
        
        !Bottom last Post weld
        WobjN:=WobjCorr (wobjSt2,OdP{n1},4,h,w,t1,t1,t2,t3,t4);
        weldCorner WobjN, 6, Odp{n1},CorrPB{n1},4;

        !Bottom side of Balusters welding
        FOR i FROM 1 TO n2 DO
            WobjN:=WobjCorr (wobjSt2,OdB{i},6,h,w,t1,t1,t2,t3,t4);
            Weld_ARC_S WobjN,OdB{i},CorrBB{i};
        ENDFOR

        SetDO doExhaustStn2,0;
        
        !Move to other side
        MoveJ safeST2_0, v1000, z50, tWeldGun;   
        
        Cleaning;
    
    ENDPROC
    
    !This procedure welds on back side of railing
    LOCAL PROC WeldingBack()
        
        VAR wobjdata WobjN;
        VAR pose PoseOffs;

!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
        dx:=60+10;
        wobjSt2.oframe.trans:=wRot2.oframe.trans+[dx,dy,dz];
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
        
        PosSearchTop;
        
        SetDO doExhaustStn2,1;
    
        !Top first Post weld
        WobjN:=WobjCorr (wobjSt2,OdP{1},1,h,w,t1,t1,t2,t3,t4);
        Weld_2G_v WobjN,OdP{1},CorrPT{1},"OvT",t1;

        !Top Second Post weld up to (n1-1)th Post
        FOR i FROM 2 TO n1-1 DO
            WobjN:=WobjCorr (wobjSt2,OdP{i},1,h,w,t1,t1,t2,t3,t4);
            Weld_2G_V WobjN,OdP{i},CorrPT{i},"OvT",t1;
            Weld_2G_V WobjN,OdP{i},CorrPT{i},"RT",t1;
        ENDFOR
        
        !Top last Post weld
        WobjN:=WobjCorr (wobjSt2,OdP{n1},2,h,w,t1,t1,t2,t3,t4);
        Weld_2G_V WobjN,OdP{n1},CorrPT{n1},"OvT",t1;
        
        MoveJ Offs(overST2,0,h/2,0), v1000, z50, tWeldGun\WObj:=wRot2;

        !Top side of Balusters welding
        FOR i FROM 1 TO n2 DO
            WobjN:=WobjCorr (wobjSt2,OdB{i},5,h,w,t1,t1,t2,t3,t4);
            Weld_ARC_N WobjN,OdB{i},CorrBT{i};
        ENDFOR
        MoveJ Offs(overST2,0,h/2,0), v1000, z50, tWeldGun\WObj:=wRot2;                

        SetDO doExhaustStn2,0;
        
        PosSearchBottom;

        SetDO doExhaustStn2,1;
            
        !Bottom first Post weld
        WobjN:=WobjCorr (wobjSt2,OdP{1},3,h,w,t1,t1,t2,t3,t4);
        Weld_2G_H WobjN,OdP{1},CorrPB{1},"RB",t1;
        
        !Bottom Second Post weld up to (n1-1)th Post
        FOR i FROM 2 TO n1-1 DO
            WobjN:=WobjCorr (wobjSt2,OdP{i},3,h,w,t1,t1,t2,t3,t4);
            Weld_2G_H WobjN,OdP{i},CorrPB{i},"RB",t1;
        ENDFOR

        !Bottom last Post weld
        WobjN:=WobjCorr (wobjSt2,OdP{n1},4,h,w,t1,t1,t2,t3,t4);
        Weld_2G_H WobjN,OdP{n1},CorrPB{n1},"LB",t1;

        MoveJ Offs(overST2,0,h/2,0), v1000, z50, tWeldGun\WObj:=wRot2;            

        !Bottom side of Balusters welding
        FOR i FROM 1 TO n2 DO
            WobjN:=WobjCorr (wobjSt2,OdB{i},6,h,w,t1,t1,t2,t3,t4);
            Weld_ARC_S WobjN,OdB{i},CorrBB{i};
        ENDFOR

        !Move to other side
        MoveJ safeST2_0, v1000, z50, tWeldGun;    
        
        partCounter:=partCounter+1;
        
        SetDO doExhaustStn2,0;
    
        Cleaning;
    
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
            
            Weld_3F_SE WobjN,OdP,CorrP,w;

            WobjN.oframe.trans.Z:= WobjN.oframe.trans.Z+t1;
            Weld_3G_W WobjN,OdP,CorrP,w;
            
            WobjN.oframe.trans.Z:= WobjN.oframe.trans.Z-t1;
            Weld_2G_H WobjN,OdP,CorrP,"LT",t1;
            
        ELSEIF cornerPositionNumber=4 THEN
            
            Weld_3F_NW WobjN,OdP,CorrP,w;
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t1;
!            Weld_3F_SW WobjN,OdP,CorrP,w;
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z+t1;
            Weld_2G_V WobjN,OdP,CorrP,"OvB",t1;
            
        ELSEIF cornerPositionNumber=5 THEN
            
            Weld_3F_NW WobjN,OdP,CorrP,w;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t1;
            Weld_3F_NE WobjN,OdP,CorrP,w;
            
            WobjN.oframe.trans.y:=WobjN.oframe.trans.y-t1;
!            Weld_3F_SE WobjN,OdP,CorrP,w;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z+t1;
!            Weld_3F_SW WobjN,OdP,CorrP,w;
            
            WobjN.oframe.trans.y:=WobjN.oframe.trans.y+t1;
            Weld_2G_V WobjN,OdP,CorrP,"OvB",t1;
            
            WobjN.oframe.trans.z:=WobjN.oframe.trans.z-t1;
            Weld_2G_V WobjN,OdP,CorrP,"OvB",t1;
        
        ELSEIF cornerPositionNumber=6 THEN
            
            Weld_3F_NE WobjN,OdP,CorrP,w;
            !Weld_3F_SE WobjN,OdP,CorrP,w;
            Weld_2G_V WobjN,OdP,CorrP,"OvB",t1;
            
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

        SetWobjUse wobjSt2 ,0,0,0;
        
        !store the correctposition of top Posts
        FOR i FROM 1 TO n1-1 DO             
            CorrPT{i}:=PosCorr(wobjSt2,Odp{i},1, h,w,t1,t1,t2,t3,t4)+[0,0,Odp{i}];         
        ENDFOR
        
        CorrPT{n1}:=PosCorr(wobjSt2,odp{n1},2, h,w,t1,t1,t2,t3,t4)+[0,0,Odp{n1}];         

        !store the correctposition of top balusters
        FOR i FROM 1 TO n2 DO
            CorrBT{i}:=PosCorr(wobjSt2,OdB{i},5, h,w,t1,t1,t2,t3,t4)+[0,0,OdB{i}];       
        ENDFOR
        
        MoveJ Offs(overSt2,0,0,0), v1000, z50, tWeldGun\WObj:=wRot2;            
        
    ENDPROC
    
    !This procedure search all Bottom connections and store correct positions on position array
    LOCAL PROC PosSearchBottom()
        
        SearchPrepare;

        SetWobjUse wobjSt2 ,0,0,0;

        !store the correctposition of Bottom Posts
        FOR i FROM 1 TO n1-1 DO
            CorrPB{i}:=PosCorr(wobjSt2,Odp{i},3, h,w,t1,t1,t2,t3,t4)+[0,0,Odp{i}];         
        ENDFOR
        
        CorrPB{n1}:=PosCorr(wobjSt2,odp{n1},4, h,w,t1,t1,t2,t3,t4)+[0,0,Odp{n1}];        

        !store the correctposition of bottom balusters
        FOR i FROM 1 TO n2 DO
            CorrBB{i}:=PosCorr(wobjSt2,OdB{i},6, h,w,t1,t1,t2,t3,t4)+[0,0,OdB{i}];       
        ENDFOR
        
        MoveJ Offs(overSt2,0,0,0), v1000, z50, tWeldGun\WObj:=wRot2;
        
    ENDPROC
  
ENDMODULE