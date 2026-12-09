// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=286c7850655a
//=============================================================================
// A42Attachment.
//
// 3rd person weapon attachment for A42 Skrith Pistol
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A85Attachment extends HandgunAttachment;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Anims.ukx
defaultproperties
{
	MuzzleFlashClass=Class'BWBP_SWC_Pro.A85FlashEmitter'
	AltMuzzleFlashClass=Class'BWBP_SWC_Pro.A85FlashEmitter'
	ImpactManager=Class'BallisticProV55.IM_A42Projectile'
	BrassMode=MU_None
	TracerMode=MU_None
	InstantMode=MU_None
	FlashMode=MU_Both
	LightMode=MU_Both
	bRapidFire=True
	Mesh=SkeletalMesh'BWBP_SkrithWar_Anims.SkrithShotgun-3rd'
}
