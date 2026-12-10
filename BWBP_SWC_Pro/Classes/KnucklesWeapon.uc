// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=b5dd89e5e64b
//=============================================================================
// A909SkrithBlades.
//
// The A909 Skrith Wrist blades are rapid fire melee weapons with fair range,
// but without the useful, spread out swipe of other melee weapons.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class KnucklesWeapon extends BallisticMeleeWeapon;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
simulated function bool HasAmmo()	{	return true;	}
simulated function bool ConsumeAmmo(int Mode, float Load, optional bool bAmountNeededIsMax)	{ return true;	}

simulated function Notify_A909HackRight()
{
	KnucklesPrimaryFire(FireMode[0]).bFireNotified=true;
	FireMode[0].ModeDoFire();
}
simulated function Notify_A909HackLeft()
{
	KnucklesPrimaryFire(FireMode[0]).bFireNotified=true;
	FireMode[0].ModeDoFire();
}
// On the server, this adjusts anims, ammo and such. On clients it only adjusts anims.
simulated event AnimEnd (int Channel)
{
    local name anim;
    local float frame, rate;

    GetAnimParams(0, anim, frame, rate);
    if (Anim == FireMode[0].FireAnim && FireMode[0].bIsFiring)
    	FireMode[0].PlayFiring();
	else
    	super.AnimEnd(Channel);
}

exec simulated function WeaponSpecial(optional byte i)
{
}

// AI Interface =====
function bool CanAttack(Actor Other)
{
	return true;
}

// choose between regular or alt-fire
function byte BestMode()
{
	local Bot B;
	local float Result;

	B = Bot(Instigator.Controller);
	if ( (B == None) || (B.Enemy == None) )
		return 0;

	if (VSize(B.Enemy.Location - Instigator.Location) > FireMode[0].MaxRange()*1.5)
		return 1;
	Result = FRand();
	if (vector(B.Enemy.Rotation) dot Normal(Instigator.Location - B.Enemy.Location) < 0.0)
		Result += 0.3;
	else
		Result -= 0.3;

	if (Result > 0.5)
		return 1;
	return 0;
}

function float GetAIRating()
{
	local Bot B;
	local float Result, Dist;
	local vector Dir;

	B = Bot(Instigator.Controller);
	if ( (B == None) || (B.Enemy == None) )
		return AIRating;

	Dir = B.Enemy.Location - Instigator.Location;
	Dist = VSize(Dir);

	Result = AIRating;
	// Enemy too far away
	if (Dist > 1500)
		return 0.1;			// Enemy too far away
	// Better if we can get him in the back
	if (vector(B.Enemy.Rotation) dot Normal(Dir) < 0.0)
		Result += 0.08 * B.Skill;
	// If the enemy has a knife too, a gun looks better
	if (B.Enemy.Weapon != None && B.Enemy.Weapon.bMeleeWeapon)
		Result = FMax(0.0, Result *= 0.7 - (Dist/1000));
	// The further we are, the worse it is
	else
		Result = FMax(0.0, Result *= 1 - (Dist/1000));

	return Result;
}

// tells bot whether to charge or back off while using this weapon
function float SuggestAttackStyle()
{
	if (AIController(Instigator.Controller) == None)
		return 0.5;
	return AIController(Instigator.Controller).Skill / 4;
}

// tells bot whether to charge or back off while defending against this weapon
function float SuggestDefenseStyle()
{
	local Bot B;
	local float Result, Dist;

	B = Bot(Instigator.Controller);
	if ( (B == None) || (B.Enemy == None) )
		return -0.5;

	Dist = VSize(B.Enemy.Location - Instigator.Location);

	Result = -1 * (B.Skill / 6);
	Result *= (1 - (Dist/1500));
    return FClamp(Result, -1.0, -0.3);
}
// End AI Stuff =====
defaultproperties
{
	PlayerSpeedFactor=1.250000
	TeamSkins(0)=(RedTex=Shader'BW_Core_WeaponTex.Hands.RedHand-Shiny',BlueTex=Shader'BW_Core_WeaponTex.Hands.BlueHand-Shiny')
	BigIconMaterial=Texture'BWBP_SkrithInv_Tex.Knucks.BigIcon_Knucks'
	SpecialInfo(0)=(Info="120.0;2.0;-999.0;-1.0;-999.0;-999.0;-999.0")
	MagAmmo=1
	bNoMag=True
	GunLength=0.000000
	bAimDisabled=True
	FireModeClass(0)=Class'BWBP_SWC_Pro.KnucklesPrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.KnucklesSecondaryFire'
	PutDownTime=0.500000
	BringUpTime=0.500000
	SelectForce="SwitchToAssaultRifle"
	AIRating=0.300000
	CurrentRating=0.300000
	bMeleeWeapon=True
	bCanThrow=False
	AmmoClass(0)=Class'BallisticProV55.Ammo_Knife'
	AmmoClass(1)=Class'BallisticProV55.Ammo_Knife'
	Description="Knuckles||Manufacturer: UTC Defense Tech|Primary: Consecutive Normal Punches|Secondary: Prepared Punch||An attachment that hooks to the gloves of most UTC soldiers perfectly, the knuckles are cheap to produce, easy to carry, and fairly effective close-range weapons. They're light enough that a skilled soldier can unleash a flurry of punches without breaking a sweat."
	DisplayFOV=70.000000
	Priority=243
	CenteredOffsetY=7.000000
	CenteredRoll=0
	CustomCrossHairTextureName="Crosshairs.HUD.Crosshair_Cross1"
	GroupOffset=2
	PickupClass=Class'BWBP_SWC_Pro.KnucklesPickup'
	PlayerViewOffset=(X=63.000000,Y=-4.000000,Z=-6.000000)
	BobDamping=1.000000
	AttachmentClass=Class'BWBP_SWC_Pro.KnucklesAttachment'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.Knucks.SmallIcon_Knucks'
	IconCoords=(X2=127,Y2=31)
	ItemName="Knuckles"
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.Knucks'
	DrawScale=0.370000
	ParamsClasses(0)=Class'KnucklesWeaponWeaponParamsClassic'
	ParamsClasses(1)=Class'KnucklesWeaponWeaponParamsClassic'
	ParamsClasses(2)=Class'KnucklesWeaponWeaponParamsClassic'
	ParamsClasses(3)=Class'KnucklesWeaponWeaponParamsClassic'
}
