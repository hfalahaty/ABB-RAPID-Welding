MODULE A_15936_5_Railing_ST2_SLS
    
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
    LOCAL PERS num l:=2300;

    !Final width of railing (Normally width of top rail)
    LOCAL PERS num w:=50;
    
    !Number of Posts
    LOCAL PERS num n1:=3;
    
    !Number of Balusters
    LOCAL PERS num n2:=22;
    
    !Distance Between <<!!***Right SIDE***!!>> of first post scabilon and disk surface
    LOCAL PERS num ds:=859;   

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
    LOCAL PERS num OdP{5}:=[0,1150,2290,2204,0];
    
    !Corrected top position of Railing posts (abreviated as CorrPT)
    LOCAL PERS pos CorrPT{5}:=[[-0.466281,-3.57954,-0.904429],[-1.19929,-3.33511,1149.19],[-1.85258,-3.00409,2287.95],[-0.736824,3.12614,2196.83],[0,0,0]];
    
    !Corrected Bottom position of Railing posts (abreviated as CorrPB)
    LOCAL PERS pos CorrPB{5}:=[[2.58902,-1.99735,1.48283],[2.32132,-1.1119,1151.47],[2.33979,-0.0666001,2290.05],[-2.32965,5.4397,2200.39],[0,0,0]];
    
    !Ordinate Dimensions of Balusters (abreviated as odB)
    !Put origin on right side of railing then dimention for first internal edge after that all right side of railing's post to the end
    !Refer to page 10 of <<Railing code analysis>>
    LOCAL PERS num OdB{50}:=  [94,190,286,382,478,574,670,766,862,958
                        ,1054,1244,1340,1436,1532,1628,1724,1820,1916,2012
                        ,2108,2204,1980,2066,2153,2610,2704,2729.3,2820.4,2911.6
                        ,3002.7,3093.9,3185,3276.1,3367.3,3458.4,3549.6,3640.7,3731.9,0
                        ,0,0,0,0,0,0,0,0,0,0];

    !Corrected top position of Balusters (abreviated as CorrBT)
    LOCAL PERS pos CorrBT{50}:=[[3.67812,-3.47384,85.232],[0.110395,-3.55207,178.56],[5.93654,-3.63156,282.227],[3.66905,-3.5519,376.838],[1.32188,-3.71312,472.842]
                        ,[1.72705,-3.54994,568.362],[0.854847,-3.47058,664.207],[1.48344,-3.22602,763.671],[2.70063,-3.3851,859.833],[1.88631,-3.38553,954.548]
                        ,[2.1275,-3.30825,1050.95],[1.40808,-3.22774,1245.98],[3.18346,-3.38671,1343.77],[2.69926,-3.46685,1438.86],[0.526396,-2.91165,1535.74]
                        ,[1.2493,-3.4681,1630.62],[2.52646,-3.3883,1724.75],[1.96445,-3.54756,1821],[1.41899,-3.54857,1920.79],[1.18486,-3.23214,2017.37]
                        ,[1.0357,-3.07012,2115.05],[1.33089,-2.99036,2204.91],[2.61293,1.75866,1977.16],[3.56377,1.76084,2061.23],[2.03495,1.35919,2152.74]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]
                        ,[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]];

    !Corrected bottom position of Balusters (abreviated as CorrBB)
    LOCAL PERS pos CorrBB{50}:=[[3.99014,-0.637302,85.8678],[5.80307,-1.45056,182.07],[4.41921,-0.888423,282.79],[3.52696,-1.21307,375.861],[3.12231,-1.29113,472.037]
                        ,[4.67772,-1.12921,569.367],[4.23161,-0.725026,662.185],[3.52418,-0.47741,762.415],[2.08047,-0.396106,857.879],[4.3204,-0.479255,953.241]
                        ,[4.57837,-1.05001,1051.31],[4.73072,-0.803012,1246.23],[3.49283,-0.885007,1338.52],[5.83789,-0.803145,1438.31],[4.19107,-0.721455,1532.29]
                        ,[2.62929,-0.88583,1628.22],[3.44724,-0.801953,1727.37],[3.68935,-1.12375,1828.23],[3.30729,-0.556934,1917.61],[6.21305,-0.315396,2016.61]
                        ,[5.09283,-0.0808425,2112.02],[5.39842,0.15905,2205.36],[-1.2368,2.89992,1978.35],[-2.31405,2.32779,2063.46],[-1.35977,2.00157,2151.9]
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

    LOCAL PERS num dx:=60;    !X coordination of inside Down right edge of part
    LOCAL PERS num dy:=-570;  !Y coordination of Down right edge of part
    LOCAL PERS num dz:=859;    !Z coordination of Down right edge of part

    !**************************************************************************************************************    
    !**************************Special robot targets to use in procedures and functions****************************    
    !**************************Search positioning targets aimed vertically to the part*****************************
    !*******************Weld positioning targets have special angels in different positions************************    
    !**************************************************************************************************************    

    !Reference Robtarget shows Down, inside part of frame (Abreviated as RefT page 25 of <<Sotware analysis handbook>> )
    LOCAL PERS robtarget RefT:= [[75,-542,1601],[0.5,-0.5,-0.5,0.5],[1,-2,1,0],[370,9E+09,9E+09,9E+09,0,9E+09]];!wRot1
    
    LOCAL PERS robtarget RT:= [[0,0,0],[0.5,-0.5,-0.5,0.5],[0,0,-1,0],[950,9E+09,9E+09,9E+09,0,9E+09]];!wRot1
    
    LOCAL PERS robtarget RT0 := [[0,0,-1],[0.5,-0.5,-0.5,0.5],[1,-1,0,0],[1347,9E+09,9E+09,9E+09,0,9E+09]];!wobjUse\ using for search positions and Weld_2G_H and Weld_2G_V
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
    
    LOCAL PERS wobjdata wobjSt2:=[FALSE,FALSE,"STN2",[[0,0,0],[1,0,0,0]],[[63,-571,847],[1,0,0,0]]];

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
    
    PROC Main_A_15936_5_Railing_ST2_SLS()
        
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
            !ReadyToWork 2;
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

        SetDO doExhaustStn2,1;
   
        !Top first Post weld
        WobjN:=WobjCorr (wobjSt2,OdP{1},1,h,w,t1,t1,t2,t3,t4);
        weldCorner WobjN, 1, Odp{1},CorrPT{1},1;
        
        !Top Second Post weld up to (n1-1)th Post
        FOR i FROM 2 TO n1-1 DO
        WobjN:=WobjCorr (wobjSt2,OdP{i},1,h,w,t1,t1,t2,t3,t4);
        weldCorner WobjN, 2, Odp{i},CorrPT{i},1;
        ENDFOR
       
!        !Top last Post weld
!        WobjN:=WobjCorr (wobjSt2,OdP{n1},2,h,w,t1,t1,t2,t3,t4);
!        weldCorner WobjN, 3, Odp{n1},CorrPT{n1},2;
        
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
        weldCorner WobjN, 7,Odp{1},CorrPB{1},3;

        FOR i FROM 2 TO n1-1 DO
            
            !Bottom Second Post weld up to (n1-1)th Post
            WobjN:=WobjCorr (wobjSt2,OdP{i},3,h,w,t1,t1,t2,t3,t4);
            weldCorner WobjN, 5, Odp{i},CorrPB{i},3;
        
        ENDFOR
        
!        !Bottom last Post weld
!        WobjN:=WobjCorr (wobjSt2,OdP{n1},4,h,w,t1,t1,t2,t3,t4);
!        weldCorner WobjN, 9, Odp{n1},CorrPB{n1},4;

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
        dx:=60+20;
        wobjSt2.oframe.trans:=wRot2.oframe.trans+[dx,dy,dz];
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
        
        PosSearchTop;
        
        SetDO doExhaustStn2,1;
    
        !Top first Post weld
        WobjN:=WobjCorr (wobjSt2,OdP{1},1,h,w,t1,t1,t2,t3,t4);
        Weld_2G_H WobjN,OdP{1},CorrPT{1},"RT",t1;

        !Top Second Post weld up to (n1-1)th Post
        FOR i FROM 2 TO n1-1 DO
            WobjN:=WobjCorr (wobjSt2,OdP{i},1,h,w,t1,t1,t2,t3,t4);
            Weld_2G_V WobjN,OdP{i},CorrPT{i},"OvT",t1;
            Weld_2G_V WobjN,OdP{i},CorrPT{i},"RT",t1;
        ENDFOR
        
!        !Top last Post weld
!        WobjN:=WobjCorr (wobjSt2,OdP{n1},2,h,w,t1,t1,t2,t3,t4);
!        Weld_2G_H WobjN,OdP{n1},CorrPT{n1},"LT",t1;
        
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

!        !Bottom last Post weld
!        WobjN:=WobjCorr (wobjSt2,OdP{n1},4,h,w,t1,t1,t2,t3,t4);
!        Weld_2G_H WobjN,OdP{n1},CorrPB{n1},"LB",t1;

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