// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=67a7a2a3d21d
//=============================================================================
// R78NSRifle.
//
// Powerful, accurate rifle with quick cocking after each shot and reasonable
// reload time, but low clip capacity. Secondary fire makes it use the iron
// sights. This is a No Scoped version of the R78A1.
//
// Makes use of Camo System V4. Online functional!
//
// by Sergeant Kelly with an imported bit from Kaboodles
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class R78NSRifle extends BallisticCamoWeapon;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SKBP10_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SKBP10_Sounds.uax
#exec OBJ LOAD FILE=BWBP_SKBP10_Anims.ukx
var() name		ScopeBone;			// Bone to use for hiding scope

//Kaboodles' neat idle anim fix.
simulated function PlayIdle()
{
	if (BFireMode[0].IsFiring())
		return;
	if (bPendingSightUp)
		ScopeBackUp();
	else if (SightingState != SS_None)
	{
		if (SafePlayAnim(IdleAnim, 1.0))
			FreezeAnimAt(0.0);
	}
	else if (bScopeView)
	{
		if(SafePlayAnim(ZoomOutAnim, 1.0))
			FreezeAnimAt(0.0);
	}
	else
	    SafeLoopAnim(IdleAnim, IdleAnimRate, IdleTweenTime, ,"IDLE");
}

simulated function AdjustCamoProperties(int Index)
{
	local float f;

		f = FRand();
		if ( (Index == -1 && f > 0.99) || Index == 8)
		{
			Skins[0]=CamoMaterials[8];
			bAimDisabled=True;
			GunLength = 0;
			BallisticInstantFire(FireMode[0]).Damage = 127.5;
			BallisticInstantFire(FireMode[0]).HeadMult = 1.49;
			BallisticInstantFire(FireMode[0]).LimbMult = 0.549;
			SKCamoIndex=8;
		}
		else if ( (Index == -1 && f > 0.97) || Index == 7)
		{
			Skins[0]=CamoMaterials[7];
			CockAnimRate=1.5;
			ReloadAnimRate=1.25;
			SKCamoIndex=7;
		}
		else if ( (Index == -1 && f > 0.95) ||  Index == 6)
		{
			Skins[0]=CamoMaterials[6];
			CockAnimRate=0;
			ReloadAnimRate=0.8;
			BallisticInstantFire(FireMode[0]).Damage = 92.5;
			BallisticInstantFire(FireMode[0]).HeadMult = 1.514;
			BallisticInstantFire(FireMode[0]).LimbMult = 0.432;
			SKCamoIndex=6;
		}
		else if ( (Index == -1 && f > 0.85) || Index == 5)
		{
			Skins[0]=CamoMaterials[5];
			BallisticInstantFire(FireMode[0]).Damage = 115;
			BallisticInstantFire(FireMode[0]).HeadMult = 1.565;
			BallisticInstantFire(FireMode[0]).LimbMult = 0.435;
			AimComponent.CrouchMultiplier		= 0.7;
			RcComponent.YawFactor		*= 0.7;
			AimComponent.ChaosTurnThreshold	*= 0.8;
			RcComponent.XRandFactor		*= 0.6;
			RcComponent.YRandFactor		*= 0.6;
			AimComponent.ChaosSpeedThreshold	*= 0.8;
			SKCamoIndex=5;
		}
		else if ( (Index == -1 && f > 0.75) || Index == 4)
		{
			Skins[0]=CamoMaterials[4];
			BallisticInstantFire(FireMode[0]).Damage = 115;
			BallisticInstantFire(FireMode[0]).HeadMult = 1.565;
			BallisticInstantFire(FireMode[0]).LimbMult = 0.478;
			AimComponent.CrouchMultiplier		= 0.7;
			RcComponent.YawFactor		*= 0.7;
			AimComponent.ChaosTurnThreshold	*= 0.8;
			RcComponent.XRandFactor		*= 0.6;
			RcComponent.YRandFactor		*= 0.6;
			AimComponent.ChaosSpeedThreshold	*= 0.8;
			SKCamoIndex=4;
		}
		else if ( (Index == -1 && f > 0.60) || Index == 3)
		{
			Skins[0]=CamoMaterials[3];
			SKCamoIndex=3;
		}
		else if ( (Index == -1 && f > 0.40) || Index == 2)
		{
			Skins[0]=CamoMaterials[2];
			SKCamoIndex=2;
		}
		else if ( (Index == -1 && f > 0.20) || Index == 1)
		{
			Skins[0]=CamoMaterials[1];
			SKCamoIndex=1;
		}
		else
		{
			Skins[0]=CamoMaterials[0];
			SKCamoIndex=0;
		}
}



simulated function BringUp(optional Weapon PrevWeapon)
{
	SetBoneScale (0, 0.0, ScopeBone);
	super.BringUp(PrevWeapon);

}



simulated function PlayCocking(optional byte Type)
{
	if (Type == 2 && HasAnim(CockAnimPostReload))
		SafePlayAnim(CockAnimPostReload, CockAnimRate, 0.2, , "RELOAD");
	else
		SafePlayAnim(CockAnim, CockAnimRate, 0.2, , "RELOAD");

	if (SightingState != SS_None && Type != 1)
		TemporaryScopeDown(0.5);
}

// Secondary fire doesn't count for this weapon
simulated function bool HasAmmo()
{
	//First Check the magazine
	if (!bNoMag && FireMode[0] != None && MagAmmo >= FireMode[0].AmmoPerFire)
		return true;
	//If it is a non-mag or the magazine is empty
	if (Ammo[0] != None && FireMode[0] != None && Ammo[0].AmmoAmount >= FireMode[0].AmmoPerFire)
			return true;
	return false;	//This weapon is empty
}

// AI Interface =====
function byte BestMode()	{	return 0;	}

function float GetAIRating()
{
	local Bot B;
	local float Result, Dist;
	local vector Dir;

	B = Bot(Instigator.Controller);
	if ( (B == None) || (B.Enemy == None) )
		return Super.GetAIRating();

	Dir = B.Enemy.Location - Instigator.Location;
	Dist = VSize(Dir);

	Result = Super.GetAIRating();
	Result += (Dist-1000) / 2000;

	return Result;
}

// tells bot whether to charge or back off while using this weapon
function float SuggestAttackStyle()	{	return -0.5;	}
// tells bot whether to charge or back off while defending against this weapon
function float SuggestDefenseStyle()	{	return 0.8;	}
// End AI Stuff =====
defaultproperties
{
	ScopeBone="Scope"
	CamoMaterials(0)=Shader'BW_Core_WeaponTex.R78.R78_Main-SD'
	CamoMaterials(1)=Shader'BWBP_SKBP10_Tex.NoScope.R98_UTiger-SD'
	CamoMaterials(2)=Texture'BWBP_SKBP10_Tex.NoScope.RifleSkinDesertCamo'
	CamoMaterials(3)=Texture'BWBP_SKBP10_Tex.NoScope.RifleSkinUrbanCamo'
	CamoMaterials(4)=Shader'BWBP_SKBP10_Tex.NoScope.R98_JTiger-SD'
	CamoMaterials(5)=Shader'BWBP_SKBP10_Tex.NoScope.R98_RTiger-SD'
	CamoMaterials(6)=Shader'BWBP_SKBP10_Tex.NoScope.R98_Winter-SD'
	CamoMaterials(7)=Shader'BWBP_SKBP10_Tex.NoScope.R98_Fire-SD'
	CamoMaterials(8)=Shader'BWBP_SKBP10_Tex.NoScope.GoldRifle-Shine'
	TeamSkins(0)=(RedTex=Shader'BW_Core_WeaponTex.Hands.RedHand-Shiny',BlueTex=Shader'BW_Core_WeaponTex.Hands.BlueHand-Shiny',SkinNum=2)
	TeamSkins(1)=(RedTex=Shader'BW_Core_WeaponTex.Hands.RedHand-Shiny',BlueTex=Shader'BW_Core_WeaponTex.Hands.BlueHand-Shiny',SkinNum=3)
	BigIconMaterial=Texture'BWBP_SKBP10_Tex.NoScope.BigIcon_R98'
	bWT_Bullet=True
	SpecialInfo(0)=(Info="280.0;25.0;0.5;60.0;2.5;0.0;0.0")
	BringUpSound=(Sound=Sound'BW_Core_WeaponSound.R78.R78Pullout')
	PutDownSound=(Sound=Sound'BW_Core_WeaponSound.R78.R78Putaway')
	MagAmmo=5
	CockSound=(Sound=Sound'BWBP_SKBP10_Sounds.R78NS.R78NS-Cock')
	ClipHitSound=(Sound=Sound'BW_Core_WeaponSound.R78.R78-ClipHit')
	ClipOutSound=(Sound=Sound'BW_Core_WeaponSound.R78.R78-ClipOut')
	ClipInSound=(Sound=Sound'BWBP_SKBP10_Sounds.R78NS.R78NS-ClipIn')
	ClipInFrame=0.650000
	bNeedCock=True
	WeaponModes(0)=(ModeName="Single Fire")
	WeaponModes(1)=(bUnavailable=True)
	WeaponModes(2)=(bUnavailable=True)
	CurrentWeaponMode=0
	FullZoomFOV=50.000000
	bNoCrosshairInScope=True
	SightPivot=(Pitch=-32,Roll=-1024)
	SightOffset=(X=10.000000,Y=-1.180000,Z=11.950000)
	GunLength=80.000000
	FireModeClass(0)=Class'BWBP_SKC_Pro.R78NSPrimaryFire'
	FireModeClass(1)=Class'BWBP_SKC_Pro.R78ScopeFire'
	BringUpTime=0.200000
	SelectForce="SwitchToAssaultRifle"
	AIRating=0.600000
	CurrentRating=0.600000
	bSniping=True
	Description="R98 Hunting Rifle||Manufacturer: UTC Defense Tech|Primary: Single Powerful Shot|Secondary: Engage Iron-Sights||The R98 Hunting Rifle is the designated civillian version of the popular R78A1 Sniper Rifle. While it lacks the military scope and superb accuracy of the original, the R98 is still a force to be reckoned with. Comes with a variety of custom camo finishes and a quick action bolt perfect for hunting in the woods. (Good for approx 300 uses.) Like the R78, the R98 is only as good as the soldier using it."
	DisplayFOV=55.000000
	Priority=202
	CustomCrossHairTextureName="Crosshairs.HUD.Crosshair_Cross1"
	InventoryGroup=9
	PickupClass=Class'BWBP_SKC_Pro.R78NSPickup'
	PlayerViewOffset=(X=8.000000,Y=4.000000,Z=-10.000000)
	BobDamping=1.800000
	AttachmentClass=Class'BWBP_SKC_Pro.R78NSAttachment'
	IconMaterial=Texture'BWBP_SKBP10_Tex.NoScope.SmallIcon_R98'
	IconCoords=(X2=127,Y2=31)
	ItemName="R98 Hunting Rifle"
	LightType=LT_Pulse
	LightEffect=LE_NonIncidence
	LightHue=30
	LightSaturation=150
	LightBrightness=150.000000
	LightRadius=5.000000
	Mesh=SkeletalMesh'BWBP_SKBP10_Anims.R78Noscope'
	DrawScale=0.450000
	Skins(0)=Shader'BW_Core_WeaponTex.R78.R78_Main-SD'
	ParamsClasses(0)=Class'R78NSRifleWeaponParamsClassic'
	ParamsClasses(1)=Class'R78NSRifleWeaponParamsClassic'
	ParamsClasses(2)=Class'R78NSRifleWeaponParamsClassic'
	ParamsClasses(3)=Class'R78NSRifleWeaponParamsClassic'
}
