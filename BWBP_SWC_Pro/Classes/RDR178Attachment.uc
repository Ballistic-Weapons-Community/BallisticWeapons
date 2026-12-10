// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=f3b708f48c61
//=============================================================================
// FP9Attachment.
//
// 3rd person weapon attachment for FP9 Explosive.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class RDR178Attachment extends HandgunAttachment;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
var Actor LeftOne;
defaultproperties
{
	BrassMode=MU_None
	InstantMode=MU_None
	FlashMode=MU_None
	LightMode=MU_None
	TrackAnimMode=MU_Primary
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.RadarGun-3rd'
	DrawScale=0.200000
	Skins(0)=Texture'BWBP_SkrithInv_Tex.RadarGun.RadarGunSkin'
	Skins(1)=Combiner'BW_Core_WeaponTex.M50.NoiseComb'
	WeaponClass=Class'RDR178Radar'
}
