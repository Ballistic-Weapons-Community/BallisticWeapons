// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=e9708ab7ace9
//=============================================================================
// SRSM2Attachment.
//
// Third person actor for the SRS Mod-2 rifle
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class SRSM2Attachment extends BallisticCamoAttachment;

#exec OBJ LOAD FILE=BWBP_SKBP10_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SKBP10_Anims.ukx
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
var() Material          MatAltEO;      	// Blue + scars.
var() Material          MatAltEO2;      	// green.

simulated function Vector GetTipLocation()
{
    local Coords C;
    local Vector X, Y, Z;

	if (Instigator.IsFirstPerson())
	{
		if (SRSM2BattleRifle(Instigator.Weapon).bScopeView)
		{
			Instigator.Weapon.GetViewAxes(X,Y,Z);
			return Instigator.Location + X*20 + Z*5;
		}
		else
			C = Instigator.Weapon.GetBoneCoords('tip');
	}
	else
		C = GetBoneCoords('tip');
    return C.Origin;
}

simulated event ThirdPersonEffects()
{
    if ( Level.NetMode != NM_DedicatedServer && Instigator != None)
	{
		if (FiringMode == 1)
			SetBoneScale (0, 1.0, 'Silencer');
		else
			SetBoneScale (0, 0.0, 'Silencer');
    }
	super.ThirdPersonEffects();
}

simulated event PostBeginPlay()
{
	super.PostBeginPlay();
	SetBoneScale (0, 0.0, 'Silencer');
}

simulated function FlashMuzzleFlash(byte Mode)
{
	if (FlashMode == MU_None || (FlashMode == MU_Secondary && Mode == 0) || (FlashMode == MU_Primary && Mode != 0))
		return;
	if (Instigator.IsFirstPerson() && PlayerController(Instigator.Controller).ViewTarget == Instigator)
		return;

	if (Mode != 0 && AltMuzzleFlashClass != None)
	{
		if (AltMuzzleFlash == None)
			class'BUtil'.static.InitMuzzleFlash (AltMuzzleFlash, AltMuzzleFlashClass, DrawScale*0.6, self, AltFlashBone);
		AltMuzzleFlash.Trigger(self, Instigator);
	}
	else if (Mode == 0 && MuzzleFlashClass != None)
	{
		if (MuzzleFlash == None)
			class'BUtil'.static.InitMuzzleFlash (MuzzleFlash, MuzzleFlashClass, DrawScale*FlashScale, self, FlashBone);
		MuzzleFlash.Trigger(self, Instigator);
	}
}


//Do your camo changes here
simulated function PostNetBeginPlay()
{
	if (SKCamoIndex != default.SKCamoIndex) 
	{
		Skins[0] = CamoWeapon.default.CamoMaterials[SKCamoIndex];
		if (SKCamoIndex == 4 || SKCamoIndex == 5 ||SKCamoIndex == 6)
		{
			Skins[2] = MatAltEO;
			Skins[3] = MatAltEO;
		}
		else if (SKCamoIndex == 3)
		{
			Skins[2] = MatAltEO2;
			Skins[3] = MatAltEO2;
		}

	}
}
defaultproperties
{
	MatAltEO=FinalBlend'BWBP_SKBP10_Tex.SKS650.SRS-BSight-FB'
	MatAltEO2=FinalBlend'BWBP_SKBP10_Tex.SKS650.SRS-GSight-FB'
	CamoWeapon=Class'BWBP_SKC_Pro.SRSM2BattleRifle'
	MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter'
	AltMuzzleFlashClass=Class'BallisticProV55.XK2SilencedFlash'
	ImpactManager=Class'BallisticProV55.IM_Bullet'
	AltFlashBone="tip2"
	FlashScale=0.900000
	BrassClass=Class'BallisticProV55.Brass_Rifle'
	TracerClass=Class'BallisticProV55.TraceEmitter_Default'
	WaterTracerClass=Class'BallisticProV55.TraceEmitter_WaterBullet'
	WaterTracerMode=MU_Both
	FlyBySound=(Sound=SoundGroup'BW_Core_WeaponSound.FlyBys.Bullet-Whizz',Volume=0.700000)
	bRapidFire=True
	bAltRapidFire=True
	Mesh=SkeletalMesh'BWBP_SKBP10_Anims.SRS-3rd'
	RelativeRotation=(Pitch=32768)
	DrawScale=0.250000
	Skins(0)=Texture'BWBP_SKBP10_Tex.SKS650.SRSNSGrey'
	Skins(1)=Texture'BW_Core_WeaponTex.SRS900.SRS900Ammo'
	Skins(2)=FinalBlend'BWBP_SKBP10_Tex.SKS650.SRS-HSight-FB'
	Skins(3)=FinalBlend'BWBP_SKBP10_Tex.SKS650.SRS-HSight-FB'
	WeaponClass=Class'SRSM2BattleRifle'
}
