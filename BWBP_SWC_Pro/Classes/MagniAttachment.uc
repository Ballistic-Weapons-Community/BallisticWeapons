// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=5b118fdc6f9f
//=============================================================================
// M290Attachment.
//
// 3rd person weapon attachment for M290 Shotgun
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class MagniAttachment extends BallisticShotgunAttachment;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
var MagniPack 	Pack;			// The Magni Backpack

simulated function FlashMuzzleFlash(byte Mode)
{
	local rotator R;

	if (FlashMode == MU_None || (FlashMode == MU_Secondary && Mode == 0) || (FlashMode == MU_Primary && Mode != 0))
		return;
	if (Instigator.IsFirstPerson() && PlayerController(Instigator.Controller).ViewTarget == Instigator)
		return;

	if (AltMuzzleFlashClass != None && AltMuzzleFlash == None)
		class'BUtil'.static.InitMuzzleFlash (AltMuzzleFlash, AltMuzzleFlashClass, DrawScale*FlashScale*0.35, self, AltFlashBone);
	if (MuzzleFlashClass != None && MuzzleFlash == None)
		class'BUtil'.static.InitMuzzleFlash (MuzzleFlash, MuzzleFlashClass, DrawScale*FlashScale*0.35, self, FlashBone);

	R = Instigator.Rotation;
	R.Pitch = Rotation.Pitch;
	if (Mode == 0 || Mode == 2)
	{
		if (class'BallisticMod'.default.bMuzzleSmoke)
			Spawn(class'MRT6Smoke',,, AltMuzzleFlash.Location, R);
		AltMuzzleFlash.Trigger(self, Instigator);
	}
	if (Mode == 0 || Mode == 1)
	{
		if (class'BallisticMod'.default.bMuzzleSmoke)
			Spawn(class'MRT6Smoke',,, MuzzleFlash.Location, R);
		MuzzleFlash.Trigger(self, Instigator);
	}

}

// Fling out shell casing
simulated function EjectBrass(byte Mode)
{
	if (Mode == 0 || Mode == 2)
	{
		BrassBone = 'EjectorR';
		BrassClass = Class'BallisticProV55.Brass_M290Right';
		super.EjectBrass(Mode);
	}
	if (Mode == 0 || Mode == 1)
	{
		BrassBone = 'EjectorR';
		BrassClass = Class'BallisticProV55.Brass_M290Left';
		super.EjectBrass(Mode);
	}
}

function M290UpdateHit(Actor HitActor, vector HitLocation, vector HitNormal, int HitSurf, optional bool bIsRight)
{
	mHitNormal = HitNormal;
	mHitActor = HitActor;
	mHitLocation = HitLocation;
	if (bIsRight)
		FiringMode = 2;
	else
		FiringMode = 1;
	FireCount++;
	ThirdPersonEffects();
}

simulated function SetOverlayMaterial( Material mat, float time, bool bOverride )
{
	Super.SetOverlayMaterial(mat, time, bOverride);
	if ( Pack != None )
		Pack.SetOverlayMaterial(mat, time, bOverride);
}


simulated function Hide(bool NewbHidden)
{
	super.Hide(NewbHidden);
	if (Pack!= None)
		Pack.bHidden = NewbHidden;
}

simulated function PostNetBeginPlay()
{
	Super.PostNetBeginPlay();
	Pack = Spawn(class'MagniPack');
	if (Instigator != None)
		Instigator.AttachToBone(Pack,'Spine');
	Pack.SetBoneScale(0, 0.0001, 'Bone03');
}
simulated function Destroyed()
{
	if (Pack != None)
		Pack.Destroy();
	super.Destroyed();
}
defaultproperties
{
	MuzzleFlashClass=Class'BWBP_SWC_Pro.MagniMuzzleFlash'
	AltMuzzleFlashClass=Class'BWBP_SWC_Pro.MagniMuzzleFlash'
	AltFlashBone="tip2"
	FlashScale=3.500000
	BrassClass=Class'BallisticProV55.Brass_M290Left'
	BrassMode=MU_Both
	InstantMode=MU_None
	FlashMode=MU_Both
	LightMode=MU_Both
	TracerChance=0.000000
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.MiniThor3rd'
	DrawScale=0.160000
	WeaponClass=Class'MagniCannon'
}
