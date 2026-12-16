MODULE A_15936_5_Railing_ST1_SLLS
    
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
    LOCAL PERS num l:=2639;

    !Final width of railing (Normally width of top rail)
    LOCAL PERS num w:=50;
    
    !Number of Posts
    LOCAL PERS num n1:=4;
    
    !Number of Balusters
    LOCAL PERS num n2:=24;
    
    !Distance Between <<!!***Right SIDE***!!>> of first post scabilon and disk surface
    LOCAL PERS num ds:=1368;   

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
    LOCAL PERS num OdP{5}:=[0,876,1753,2629,0];
    
    !Corrected top position of Railing posts (abreviated as CorrPT)
    LOCAL PERS pos CorrPT{5}:=[[4.2812,-1.72168,-1.93273],[6.61798,-2.5194,874.725],[5.80658,-1.96352,1752.04],[4.61476,1.61071,2627.71],[0,0,0]];
    
    !Corrected Bottom position of Railing posts (abreviated as CorrPB)
    LOCAL PERS pos CorrPB{5}:=[[0.644249,-0.0110068,-1.02945],[2.8799,-0.253666,876.67],[2.09181,0.38849,1753.91],[0.885458,3.87514,2627.72],[0,0,0]];
    
    !Ordinate Dimensions of Balusters (abreviated as odB)
    !Put origin on right side of railing then dimention for first internal edge after that all right side of railing's post to the end
    !Refer to page 10 of <<Railing code analysis>>
    LOCAL PERS num OdB{50}:=  [96,193,291,388,486,584,681,779,972,1070
                        ,1167,1265,1362,1460,1557,1655,1848,1946,2043,2141
                        ,2239,2336,2434,2531,2597,2694,2790,2887,2983,3079
                        ,3176,3272,3369,3276.1,3367.3,3458.4,3549.6,3640.7,3731.9,0
                        ,0,0,0,0,0,0,0,0,0,0];

    !Corrected top position of Balusters (abreviated as CorrBT)
    LOCAL PERS pos CorrBT{50}:=[[3.77273,-2.10726,96.3353],[2.64411,-2.50718,193],[4.82802,-2.75436,293.654],[3.60825,-2.91443,388.891],[3.77201,-3.07466,481.885]
                        ,[4.16171,-2.83412,581.266],[4.17685,-2.5093,681.415],[2.73348,-2.51059,776.498],[4.58729,-2.26727,971.684],[3.45772,-2.18629,1069.69]
                        ,[5.39017,-1.86563,1168.46],[5.21796,-1.70354,1264.44],[5.13375,-1.69233,1359.8],[4.65324,-1.93135,1458.78],[5.69566,-1.93074,1555.69]
                        ,[3.04067,-1.85178,1651.28],[2.79939,-1.61673,1846.28],[3.85151,-1.29237,1944.04],[6.36597,-1.05238,2042.26],[3.36777,-0.81209,2138.3]
                        ,[3.76739,-0.489748,2236.14],[3.19941,-0.00349096,2334.62],[3.36046,0.636611,2433.83],[3.04347,1.68659,2527.78],[6.18508,0.54458,2602.16]
                        ,[6.03542,0.152733,2697.79],[5.85904,0.471715,2796.21],[4.40648,0.629739,2890.55],[3.84474,0.872996,2986.32],[4.98324,1.75042,3086.48]
                        ,[3.77942,1.27325,3182.04],[4.90272,1.51278,3278.85],[2.87983,1.8389,3373.37],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]];

    !Corrected bottom position of Balusters (abreviated as CorrBB)
    LOCAL PERS pos CorrBB{50}:=[[1.66866,0.163224,99.5077],[0.231465,0.0779298,197.46],[0.161173,-0.165879,290.485],[1.82624,-0.330324,387.82],[0.655725,-0.32977,488.447]
                        ,[0.804964,-0.248149,581.657],[0.940209,0.0791423,680.816],[3.04763,0.16113,777.933],[1.66903,0.0800841,976.069],[1.52031,0.648375,1066.81]
                        ,[2.32417,0.815148,1166.23],[1.1872,0.976092,1264.14],[2.72891,0.814289,1363.17],[1.2678,0.896234,1461.77],[1.51363,0.73227,1557.16]
                        ,[3.2973,0.647549,1656.16],[4.76044,1.05581,1848.48],[1.4247,1.46587,1946.36],[2.64188,1.70365,2041.33],[0.137589,2.02003,2141.91]
                        ,[0.638834,2.49943,2238.42],[0.385213,2.90213,2336.07],[-1.06872,3.14519,2430.12],[0.0579624,3.87217,2531.04],[0.450496,2.00904,2603.28]
                        ,[1.57513,2.25242,2698.62],[0.528276,2.57061,2793.8],[1.0963,2.89026,2893.69],[0.936652,3.05149,2989.85],[1.68742,3.29839,3085.58]
                        ,[-1.01239,3.38023,3181.23],[0.0506716,3.54194,3276.35],[-1.89929,3.62524,3374.25],[0,0,0],[0,0,0]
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

    LOCAL PERS num dx:=70;    !X coordination of inside Down right edge of part
    LOCAL PERS num dy:=-570;  !Y coordination of Down right edge of part
    LOCAL PERS num dz:=1368;    !Z coordination of Down right edge of part

    !**************************************************************************************************************    
    !**************************Special robot targets to use in procedures and functions****************************    
    !**************************Search positioning targets aimed vertically to the part*****************************
    !*******************Weld positioning targets have special angels in different positions************************    
    !**************************************************************************************************************    

    !Reference Robtarget shows Down, inside part of frame (Abreviated as RefT page 25 of <<Sotware analysis handbook>> )
    LOCAL PERS robtarget RefT:= [[75,-542,1601],[0.5,-0.5,-0.5,0.5],[1,-2,1,0],[370,9E+09,9E+09,9E+09,0,9E+09]];!wRot1
    
    LOCAL PERS robtarget RT:= [[0,0,0],[0.5,-0.5,-0.5,0.5],[0,0,-1,0],[950,9E+09,9E+09,9E+09,0,9E+09]];!wRot1
    
    LOCAL PERS robtarget RT0 := [[0,0,-1],[0.5,-0.5,-0.5,0.5],[1,-1,0,0],[1855,9E+09,9E+09,9E+09,0,9E+09]];!wobjUse\ using for search positions and Weld_2G_H and Weld_2G_V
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
    
    LOCAL PERS wobjdata wobjSt1:=[FALSE,FALSE,"STN1",[[0,0,0],[1,0,0,0]],[[71,-571,1355],[1,0,0,0]]];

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
    
    PROC Main_A_15936_5_Railing_ST1_SLLS()
        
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
       
        
        PosSearchTop;

        !WobjN:=wobjST1;

        SetDO doExhaustStn1,1;
   
        !Top first Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{1},1,h,w,t1,t1,t2,t3,t4);
        weldCorner WobjN, 1, Odp{1},CorrPT{1},1;
        
        !Top Second Post weld up to (n1-1)th Post
        FOR i FROM 2 TO n1-1 DO
        WobjN:=WobjCorr (wobjSt1,OdP{i},1,h,w,t1,t1,t2,t3,t4);
        weldCorner WobjN, 2, Odp{i},CorrPT{i},1;
        ENDFOR
       
        !Top last Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{n1},2,h,w,t1,t1,t2,t3,t4);
        weldCorner WobjN, 3, Odp{n1},CorrPT{n1},2;
        
        MoveJ Offs(overST1,0,h/2,0), v1000, z50, tWeldGun\WObj:=wRot1;            
    
        !top side of Balusters welding
        FOR i FROM 1 TO n2 DO
            WobjN:=WobjCorr (wobjSt1,OdB{i},5,h,w,t1,t1,t2,t3,t4);
            Weld_ARC_N WobjN,OdB{i},CorrBT{i};
        ENDFOR

        !Move to other side
        MoveJ safeST1_0, v1000, z50, tWeldGun;            
        
        SetDO doExhaustStn1, 0;

        PosSearchBottom;
        
        SetDO doExhaustStn1,1;
        
        !Bottom first Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{1},3,h,w,t1,t1,t2,t3,t4);
        weldCorner WobjN, 7,Odp{1},CorrPB{1},3;

        FOR i FROM 2 TO n1-1 DO
            
            !Bottom Second Post weld up to (n1-1)th Post
            WobjN:=WobjCorr (wobjSt1,OdP{i},3,h,w,t1,t1,t2,t3,t4);
            weldCorner WobjN, 5, Odp{i},CorrPB{i},3;
        
        ENDFOR
        
        !Top last Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{n1},4,h,w,t1,t1,t2,t3,t4);
        weldCorner WobjN, 9, Odp{n1},CorrPB{n1},4;

        !Bottom side of Balusters welding
        FOR i FROM 1 TO n2 DO
            WobjN:=WobjCorr (wobjSt1,OdB{i},6,h,w,t1,t1,t2,t3,t4);
            Weld_ARC_S WobjN,OdB{i},CorrBB{i};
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
        dx:=60+10;
        wobjSt1.oframe.trans:=wRot1.oframe.trans+[dx,dy,dz];
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
        
        PosSearchTop;
        
        
        SetDO doExhaustStn1,1;
    
        !Top first Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{1},1,h,w,t1,t1,t2,t3,t4);
        Weld_2G_H WobjN,OdP{1},CorrPT{1},"RT",t1;

        !Top Second Post weld up to (n1-1)th Post
        FOR i FROM 2 TO n1-1 DO
            WobjN:=WobjCorr (wobjSt1,OdP{i},1,h,w,t1,t1,t2,t3,t4);
            Weld_2G_V WobjN,OdP{i},CorrPT{i},"OvT",t1;
            Weld_2G_V WobjN,OdP{i},CorrPT{i},"RT",t1;
        ENDFOR
        
        !Top last Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{n1},2,h,w,t1,t1,t2,t3,t4);
        Weld_2G_H WobjN,OdP{n1},CorrPT{n1},"LT",t1;
        
        MoveJ Offs(overST1,0,h/2,0), v1000, z50, tWeldGun\WObj:=wRot1;

        !Top side of Balusters welding
        FOR i FROM 1 TO n2 DO
            WobjN:=WobjCorr (wobjSt1,OdB{i},5,h,w,t1,t1,t2,t3,t4);
            Weld_ARC_N WobjN,OdB{i},CorrBT{i};
        ENDFOR
        MoveJ Offs(overST1,0,h/2,0), v1000, z50, tWeldGun\WObj:=wRot1;                

        SetDO doExhaustStn1,0;
        
        PosSearchBottom;

        SetDO doExhaustStn1,1;
            
        !Bottom first Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{1},3,h,w,t1,t1,t2,t3,t4);
        Weld_2G_H WobjN,OdP{1},CorrPB{1},"RB",t1;
        
        !Bottom Second Post weld up to (n1-1)th Post
        FOR i FROM 2 TO n1-1 DO
            WobjN:=WobjCorr (wobjSt1,OdP{i},3,h,w,t1,t1,t2,t3,t4);
            Weld_2G_H WobjN,OdP{i},CorrPB{i},"RB",t1;
        ENDFOR

        !Bottom last Post weld
        WobjN:=WobjCorr (wobjSt1,OdP{n1},4,h,w,t1,t1,t2,t3,t4);
        Weld_2G_H WobjN,OdP{n1},CorrPB{n1},"LB",t1;

        MoveJ Offs(overST1,0,h/2,0), v1000, z50, tWeldGun\WObj:=wRot1;            

        !Bottom side of Balusters welding
        FOR i FROM 1 TO n2 DO
            WobjN:=WobjCorr (wobjSt1,OdB{i},6,h,w,t1,t1,t2,t3,t4);
            Weld_ARC_S WobjN,OdB{i},CorrBB{i};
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
!            Weld_3F_SE WobjN,OdP,CorrP,w;
            Weld_2G_V WobjN,OdP,CorrP,"OvB",t1;
            
        ELSEIF cornerPositionNumber=7 THEN
            
            Weld_3F_NW WobjN,OdP,CorrP,w;
            Weld_3G_E WobjN,OdP,CorrP,w;
            Weld_2G_H WobjN,OdP,CorrP,"RB",t1;
            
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
            CorrPT{i}:=PosCorr(wobjSt1,Odp{i},1, h,w,t1,t1,t2,t3,t4)+[0,0,Odp{i}];         
        ENDFOR
        
        CorrPT{n1}:=PosCorr(wobjSt1,odp{n1},2, h,w,t1,t1,t2,t3,t4)+[0,0,Odp{n1}];         

        !store the correctposition of top balusters
        FOR i FROM 1 TO n2 DO
            CorrBT{i}:=PosCorr(wobjSt1,OdB{i},5, h,w,t1,t1,t2,t3,t4)+[0,0,OdB{i}];       
        ENDFOR
        
        MoveJ Offs(overSt1,0,0,0), v1000, z50, tWeldGun\WObj:=wRot1;            
        
    ENDPROC
    
    !This procedure search all Bottom connections and store correct positions on position array
    LOCAL PROC PosSearchBottom()
        
        SearchPrepare;

        SetWobjUse wobjSt1 ,0,0,0;

        !store the correctposition of Bottom Posts
        FOR i FROM 1 TO n1-1 DO
            CorrPB{i}:=PosCorr(wobjSt1,Odp{i},3, h,w,t1,t1,t2,t3,t4)+[0,0,Odp{i}];         
        ENDFOR
        
        CorrPB{n1}:=PosCorr(wobjSt1,odp{n1},4, h,w,t1,t1,t2,t3,t4)+[0,0,Odp{n1}];        

        !store the correctposition of bottom balusters
        FOR i FROM 1 TO n2 DO
            CorrBB{i}:=PosCorr(wobjSt1,OdB{i},6, h,w,t1,t1,t2,t3,t4)+[0,0,OdB{i}];       
        ENDFOR
        
        MoveJ Offs(overSt1,0,0,0), v1000, z50, tWeldGun\WObj:=wRot1;
        !MoveJ Offs(overSt1,0,0,0), v1000, z50, tWeldGun\WObj:=wRot1;        
        
    ENDPROC
  
ENDMODULE