// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=9fd60ea42c96
//=============================================================================
// A909LeftBlades.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A906LeftBlades extends Actor;

#exec OBJ LOAD FILE=BW_Core_WeaponAnim.ukx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
defaultproperties
{
	DrawType=DT_Mesh
	bOnlyDrawIfAttached=True
	RemoteRole=ROLE_None
	Mesh=SkeletalMesh'BW_Core_WeaponAnim.A909Left_TPm'
	DrawScale=0.150000
	Skins(0)=Shader'BWBP_SkrithWar_Tex.Main.PoisonWristBladeShiny'
	Skins(1)=Shader'BWBP_SkrithWar_Tex.Main.PoisonWristBladeShiny'
}
