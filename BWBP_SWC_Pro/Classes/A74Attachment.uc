// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=4a1de920031f
//=============================================================================
// A73Attachment.
//
// 3rd person weapon attachment for A73 Skrith Rifle
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A74Attachment extends BallisticAttachment;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
defaultproperties
{
	MuzzleFlashClass=Class'BWBP_SWC_Pro.A74FlashEmitter'
	ImpactManager=Class'BWBP_SWC_Pro.IM_A74Knife'
	FlashScale=0.100000
	BrassMode=MU_None
	InstantMode=MU_Secondary
	TrackAnimMode=MU_Secondary
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.SkrithHR3rd'
	DrawScale=1.700000
	WeaponClass=Class'A74SkrithRifle'
}
