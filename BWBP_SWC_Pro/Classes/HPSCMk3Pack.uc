// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=3a2855569cd2
//=============================================================================
// HVCMk9Pack.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class HPSCMk3Pack extends Actor;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
defaultproperties
{
	DrawType=DT_StaticMesh
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.PurpLG.PurpLGPack'
	bOnlyDrawIfAttached=True
	RemoteRole=ROLE_None
	RelativeLocation=(X=20.000000,Y=20.000000)
	RelativeRotation=(Yaw=-16384,Roll=16384)
	DrawScale=0.450000
	PrePivot=(X=10.000000,Z=10.000000)
}
