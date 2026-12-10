// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=1dfe21223a3b
//=============================================================================
// M50CameraBase.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class SARDCameraBase extends Actor;

#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
defaultproperties
{
	DrawType=DT_StaticMesh
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.M50.M50CameraBase'
	RemoteRole=ROLE_SimulatedProxy
	CollisionRadius=10.000000
	CollisionHeight=10.000000
}
