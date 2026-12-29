// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=4b31eeb0256a
//=============================================================================
// A909Attachment.
//
// 3rd person weapon attachment for A909 Skrith Blades
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class KnucklesAttachment extends BallisticMeleeAttachment;

/*var Actor LeftOne;

simulated function PostNetBeginPlay()
{
	Super.PostNetBeginPlay();

	if (Instigator != None)
	{
		LeftOne = Spawn(class'A909LeftBlades');
		Instigator.AttachToBone(LeftOne,'lfarm');
	}
}

simulated function Destroyed()
{
	if (LeftOne != None)
		LeftOne.Destroy();

	super.Destroyed();
}*/
defaultproperties
{
	ImpactManager=Class'BallisticProV55.IM_GunHit'
	BrassMode=MU_None
	InstantMode=MU_Both
	FlashMode=MU_None
	LightMode=MU_None
	bHeavy=True
	DrawScale=0.150000
	WeaponClass=Class'KnucklesWeapon'
}
