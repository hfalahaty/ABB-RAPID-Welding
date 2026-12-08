MODULE SmartTools
  !-------------------------------------------------------------------------------------------
  ! 																																													
  !   © Robot 24-7																																						
  !     Godthåbsvej 2																																					
  !     9900 Frederikshavn																																		
  !     Tel. +45 20 21 00 18																																	
  !																																														
  !-------------------------------------------------------------------------------------------
  !																																														
  ! Module:       SmartTools.mod  																														
  !																																														
  ! Written by:   Göran Persson																																
  !																																														
  ! Description:  Module that automatically	loads program from USB										
  !																										 														
  !																																														
  !  BUILD REV  = 001																																					
  !  BUILD DATE = 2017-03-14																																	
  !																																														
  !   History:																																								
  !               001.First release                                                           
  !-------------------------------------------------------------------------------------------
  PERS string strUSB:="/bd1:1/";
  LOCAL PERS string Ustr1:="/bd1:1/";
  LOCAL PERS string Ustr2:="/bd2:1/";
  LOCAL PERS string Ustr3:="/bd3:1/";
  LOCAL PERS string Ustr4:="/bd4:1/";
  LOCAL PERS string Ustr5:="c:/SmartTools/";

  PROC A_RunLoad()
  IF RobOS() THEN
	  IF NOT ModExist ("Station1")THEN
		  strUSB:=Ustr1;
		  Load\Dynamic, Ustr1\File:="Station1.mod";			
    ENDIF
	  IF NOT ModExist ("Station1")THEN
		  strUSB:=Ustr2;
		  Load\Dynamic, Ustr2\File:="Station1.mod";			
	  ENDIF
	  IF NOT ModExist ("Station1")THEN
		  strUSB:=Ustr3;
		  Load\Dynamic, Ustr3\File:="Station1.mod";			
	  ENDIF
	  IF NOT ModExist ("Station1")THEN
		  strUSB:=Ustr4;
		  Load\Dynamic, Ustr4\File:="Station1.mod";			
	  ENDIF
  ELSE
	  IF NOT ModExist ("Station1")THEN
		  Load\Dynamic, Ustr5\File:="Station1.mod";			
      strUSB:=Ustr5;
    ENDIF
  ENDIF
  %"WorkObjekt"%;
ERROR 
	TRYNEXT;
  ENDPROC
ENDMODULE  	