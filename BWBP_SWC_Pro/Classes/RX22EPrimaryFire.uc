// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=0027aaac6195
//=============================================================================
// RX22APrimaryFire.
//
// A fairly ranged stream of fire that easly sears players and goes into small
// spaces. Uses trace / projectile combo for hit detection.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class RX22EPrimaryFire extends BallisticProInstantFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
//RX22APrimaryFire;//

var   Actor		Ignition;
var   Actor		MuzzleFlame;
var   Actor		Heater;
var   bool		bIgnited;
var() sound		FireSoundLoop;

function float MaxRange()	{	return 1800;	}

function RX22EFireControl GetFireControlE()
{
	return RX22EFlamer(Weapon).GetFireControlE();
}

function DoFireEffect()
{
    local Vector Start, Dir, End, HitLocation, HitNormal;
    local Rotator Aim;
	local actor Other;
	local float Dist, NodeDist, DR;
	local int i;

    // the to-hit trace always starts right in front of the eye
    Start = Instigator.Location + Instigator.EyePosition();
	Aim = GetFireAim(Start);
	Aim = Rotator(GetFireSpread() >> Aim);
	//log("1");
    Dir = Vector(Aim);
	End = Start + (Dir*MaxRange());
//	Other = Trace(HitLocation, HitNormal, End, Start, true);
	Weapon.bTraceWater=true;
	for (i=0;i<20;i++)
	{
		Other = Trace(HitLocation, HitNormal, End, Start, true);
		if (Other == None || Other.bWorldGeometry || Mover(Other) != none || Vehicle(Other)!=None || FluidSurfaceInfo(Other) != None || (PhysicsVolume(Other) != None && PhysicsVolume(Other).bWaterVolume))
			break;
		Start = HitLocation + Dir * FMax(32, (Other.CollisionRadius*2 + 4));
	}
	//log("2");
//	Other = Trace(HitLocation, HitNormal, End, Start, false);
	Weapon.bTraceWater=false;

/*	if (Other != None)
		Aim = Rotator(HitLocation-Start);
	else
		HitLocation = End;
*/
	if (Other == None)
		HitLocation = End;
	if ( (FluidSurfaceInfo(Other) != None) || ((PhysicsVolume(Other) != None) && PhysicsVolume(Other).bWaterVolume) )
		Other = None;
	//log("3");
	Dist = VSize(HitLocation-Start);
	for (i=0;i<GetFireControlE().GasNodes.Length;i++)
	{
		if (GetFireControlE().GasNodes[i] == None || (RX22AGasCloud(GetFireControlE().GasNodes[i]) == None && RX22AGasPatch(GetFireControlE().GasNodes[i]) == None && RX22AGasSoak(GetFireControlE().GasNodes[i]) == None))
			continue;
		NodeDist = VSize(GetFireControlE().GasNodes[i].Location-Start);
		if (NodeDist > Dist)
			continue;
		DR = Dir Dot Normal(GetFireControlE().GasNodes[i].Location-Start);
		if (DR < 0.75)
			continue;
		NodeDist = VSize(GetFireControlE().GasNodes[i].Location - (Start + Dir * (DR * NodeDist)));
//		if (Dir Dot Normal(GetFireControlE().GasNodes[i].Location-Start) > 0.75 + (NodeDist/MaxRange())*0.2)
		if (NodeDist < 128)
			GetFireControlE().GasNodes[i].TakeDamage(5, Instigator, GetFireControlE().GasNodes[i].Location, vect(0,0,0), class'DTRX22EBurned');
	}
	//log("4");

//	GetFireControlE().ServerFireShot(Start, HitLocation, Dist, Other != None, HitNormal);

	if (Other != None && (Other.bWorldGeometry || Mover(Other) != none))
		GetFireControlE().FireShot(Start, HitLocation, Dist, Other != None, HitNormal, Instigator, Other);
	else
		GetFireControlE().FireShot(Start, HitLocation, Dist, Other != None, HitNormal, Instigator, None);

	SendFireEffect(Other, HitLocation, HitNormal, 0);

//	SendFireEffect(none, vect(0,0,0), StartTrace, 0);
	Super(BallisticFire).DoFireEffect();
}


//Do the spread on the client side
function PlayFiring()
{
//	BW.SafePlayAnim(FireAnim, FireAnimRate, TweenTime, ,"FIRE");
    ClientPlayForceFeedback(FireForce);  // jdf
    FireCount++;

	if (FireSoundLoop != None)
		Weapon.AmbientSound = FireSoundLoop;

	if (Ignition != None && !bIgnited)
	{
		BW.SafeLoopAnim(FireLoopAnim, FireAnimRate, TweenTime, ,"FIRE");
		Ignition.Trigger(Weapon, Instigator);
		bIgnited = true;
		Weapon.PlayOwnedSound(BallisticFireSound.Sound,BallisticFireSound.Slot,BallisticFireSound.Volume,BallisticFireSound.bNoOverride,BallisticFireSound.Radius,BallisticFireSound.Pitch,BallisticFireSound.bAtten);
	}
//	RX22AFlamer(Weapon).StartSprayFire();
	if (MuzzleFlame == None)
		class'BUtil'.static.InitMuzzleFlash (MuzzleFlame, class'RX22AMuzzleFlame', Weapon.DrawScale*FlashScaleFactor, weapon, 'tip');
}

function ServerPlayFiring()
{
	if (!bIgnited)
	{
		bIgnited = true;
		Weapon.PlayOwnedSound(BallisticFireSound.Sound,BallisticFireSound.Slot,BallisticFireSound.Volume,BallisticFireSound.bNoOverride,BallisticFireSound.Radius,BallisticFireSound.Pitch,BallisticFireSound.bAtten);
	}
}

simulated function bool AllowFire()
{
	if (!super.AllowFire() || Instigator.HeadVolume.bWaterVolume)
	{
		if (bIgnited)
			StopFiring();
		return false;
	}
	return true;
}

function StopFiring()
{
//	RX22AFlamer(Weapon).StopSprayFire();

	bIgnited = false;
	RX22EFlamer(Weapon).AmbientSound = None;
	if (MuzzleFlame != None)
	{
		Emitter(MuzzleFlame).Kill();
		MuzzleFlame = None;
	}
}

simulated function DestroyEffects()
{
	Super.DestroyEffects();
	if (Ignition != None)
		Ignition.Destroy();
	if (Heater != None)
		Heater.Destroy();
	if (MuzzleFlame != None)
		MuzzleFlame.Destroy();
}
simulated function InitEffects()
{
	if (AIController(Instigator.Controller) != None)
		return;
	if (Heater == None || Heater.bDeleteMe )
		class'BUtil'.static.InitMuzzleFlash (Heater, class'RX22AHeater', Weapon.DrawScale*FlashScaleFactor, weapon, 'tip');
	RX22AHeater(Heater).SetHeat(0.0);
	RX22EFlamer(Weapon).Heater = RX22AHeater(Heater);
	if (Ignition == None || Ignition.bDeleteMe )
		class'BUtil'.static.InitMuzzleFlash (Ignition, class'RX22AIgniter', Weapon.DrawScale*FlashScaleFactor, weapon, 'tip2');
}
defaultproperties
{
	FireSoundLoop=Sound'BW_Core_WeaponSound.RX22A.RX22A-FireLoop'
	TraceRange=(Min=1800.000000,Max=1800.000000)
	Damage=(Min=17.500000,Max=17.500000)
	KickForce=1000
	PenetrateForce=50
	FireChaos=0.050000
	XInaccuracy=32.000000
	YInaccuracy=32.000000
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.RX22A.RX22A-Ignite',Volume=0.600000,Slot=SLOT_Interact,bNoOverride=False)
	bPawnRapidFireAnim=True
	FireAnim="FireLoop"
	FireEndAnim=
	TweenTime=0.000000
	FireRate=0.080000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_RX22EFlamerGas'
	ShakeRotMag=(X=64.000000,Y=64.000000,Z=64.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=2.000000
	ShakeOffsetMag=(X=-10.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=1.500000
	WarnTargetPct=0.200000
}
