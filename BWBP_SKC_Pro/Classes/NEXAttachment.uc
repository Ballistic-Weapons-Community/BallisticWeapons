// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=3e1394cad818
//=============================================================================
// NEXAttachment.
//
// Attachment for NEX plasma sword.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class NEXAttachment extends BallisticMeleeAttachment;

#exec OBJ LOAD FILE=BWBP_SKBP10_Anims.ukx
var   bool			bMeleeing;		//zip zop zobbidy bop.

simulated function InstantFireEffects(byte Mode)
{

	if (bMeleeing)
	{

		ImpactManager = class'IM_GunHit';
	}
	else
	{
		ImpactManager=default.ImpactManager;
	}
		super.InstantFireEffects(Mode);
}
defaultproperties
{
	ImpactManager=Class'BWBP_SKC_Pro.IM_NEX'
	BrassMode=MU_None
	InstantMode=MU_Both
	FlashMode=MU_None
	LightMode=MU_None
	TrackAnimMode=MU_Both
	bHeavy=True
	Mesh=SkeletalMesh'BWBP_SKBP10_Anims.3RD-NEX'
	DrawScale=0.130000
	WeaponClass=Class'NEXPlasEdge'
}
