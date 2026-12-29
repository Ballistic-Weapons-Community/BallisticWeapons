// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=35898236665a
//=============================================================================
// A909SkrithBlades.
//
// The A909 Skrith Wrist blades are rapid fire melee weapons with fair range,
// but without the useful, spread out swipe of other melee weapons.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A906PoisonSkrithBlades extends A909SkrithBlades;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
simulated function bool HasAmmo()	{	return true;	}
simulated function bool ConsumeAmmo(int Mode, float Load, optional bool bAmountNeededIsMax)	{ return true;	}

simulated function Notify_A909HackRight()
{
	A909PrimaryFire(FireMode[0]).bFireNotified=true;
	FireMode[0].ModeDoFire();
}
simulated function Notify_A909HackLeft()
{
	A909PrimaryFire(FireMode[0]).bFireNotified=true;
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
	BigIconMaterial=Texture'BWBP_SkrithWar_Tex.Main.BigIcon_A906'
	FireModeClass(0)=Class'BWBP_SWC_Pro.A906PrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.A906SecondaryFire'
	Description="A906 Poisoned Skrith Wrist Blades||Manufacturer: Unknown Skrith Engineers|Primary: Fast hacking|Secondary: Prepared Hack|Special: Block||The A906 blades are preferred by Skrith assassins who like to disorient and confuse their enemies rather than quickly tearing their foes apart. They are permanently coated with a deadly poison at the cost of direct damage. As such, they have seen little use on the battlefield - but those few humans who have had the misfortune to see these weapons firsthand will never forget the agonized screams of their comrades."
	Priority=243
	PickupClass=Class'BWBP_SWC_Pro.A906Pickup'
	AttachmentClass=Class'BWBP_SWC_Pro.A906Attachment'
	IconMaterial=Texture'BWBP_SkrithWar_Tex.Main.SmallIcon_A906'
	ItemName="A906 Poison Blades"
	Skins(0)=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny'
	Skins(1)=Shader'BWBP_SkrithWar_Tex.Main.PoisonWristBladeShiny'
	ParamsClasses(0)=Class'A906PoisonSkrithBladesWeaponParamsClassic'
	ParamsClasses(1)=Class'A906PoisonSkrithBladesWeaponParamsClassic'
	ParamsClasses(2)=Class'A906PoisonSkrithBladesWeaponParamsClassic'
	ParamsClasses(3)=Class'A906PoisonSkrithBladesWeaponParamsClassic'
}
