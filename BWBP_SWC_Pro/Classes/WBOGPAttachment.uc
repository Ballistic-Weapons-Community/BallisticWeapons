// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=c50983a1b6ad
//=============================================================================
// BOGPAttachment.
//
// 3rd person weapon attachment for BOGP Pistol
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class WBOGPAttachment extends HandgunAttachment;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
// Return the location of the muzzle.
simulated function Vector GetTipLocation()
{
    local Coords C;

	if (Instigator != None && Instigator.IsFirstPerson() && PlayerController(Instigator.Controller).ViewTarget == Instigator)
	{
		if (HandGun != None)
			C = HandGun.GetBoneCoords('tip');
		else
			C = Instigator.Weapon.GetBoneCoords('tip');
	}
	else
		C = GetBoneCoords('tip');
	if (Instigator != None && VSize(C.Origin - Instigator.Location) > 200)
		return Instigator.Location;
    return C.Origin;
}
defaultproperties
{
	MuzzleFlashClass=Class'BallisticProV55.M50M900FlashEmitter'
	FlashScale=0.650000
	BrassMode=MU_None
	InstantMode=MU_None
	WaterTracerMode=MU_None
	bHeavy=True
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.WBOGP3rd'
	DrawScale=0.325000
	Skins(0)=Texture'BWBP_SkrithInv_Tex.WBOGP.whiteBOGP_Main'
	Skins(1)=Texture'BWBP_SkrithInv_Tex.WBOGP.whiteBOGP_Scope'
	WeaponClass=Class'WBOGPPistol'
}
