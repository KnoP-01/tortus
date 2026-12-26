MODULE Example
  ! Example ABB RAPID file
  ! TODO: Strive for world peace
  CONST jointtarget jHome:=[[0,-30,30,0,90,0],[9E9,9E9,9E9,9E9,9E9,9E9]];
  CONST robtarget pPick:=[
          [600,0,400],[0,0,1,0],[0,0,0,0],
          [9E9,9E9,9E9,9E9,9E9,9E9]
  ];
  TASK PERS tooldata tGrip:=[
          TRUE,[[0,0,150],[1,0,0,0]],[2.5,[0,0,60],[1,0,0,0],0,0,0]
  ];
  PERS num nParts:=0;

  PROC main()
    MoveAbsJ jHome, v1000, fine, tGrip;

    for i from 1 to 3 do
      Pick pPick \nHeight:=50 * i;
    endfor

    TPWrite "Parts in ""Box 1"": " \Num:=nParts;
  ERROR
    if ERRNO=ERR_WAIT_MAXTIME then
      TPWrite "No part\0Dcheck the gripper";
      Stop;
      retry;
    endif
    raise;
  ENDPROC

  LOCAL PROC Pick(robtarget pPart \num nHeight)
    VAR num nZ:=100;

    if Present(nHeight) nZ:=nHeight;

    MoveJ Offs(pPart,0,0,nZ), v500, z50, tGrip \WObj:=wobj0;
    MoveL pPart, v100, fine, tGrip \WObj:=wobj0;

    SetDO doGrip, 1;
    WaitDI diPart, 1 \MaxTime:=2;

    if bIsLast(nParts) and diPart=1 nParts:=0;

    Incr nParts;
  ENDPROC

  LOCAL FUNC bool bIsLast(num nPart)
    return nPart >= 16 or (nPart mod 8 = 0 and nPart > 0);
  ENDFUNC
ENDMODULE
