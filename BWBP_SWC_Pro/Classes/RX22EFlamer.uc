// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=b029b3ea002e
//=============================================================================
// RX22AFlamer.
//
// A Powerful Flame thrower which uses many unique features to act unlike
// other weapons and better simulate a real flamer.
// The hit detection is done using the combination of a trace for geometry and
// a projectile for detecting other actors. The projectiles have a large
// collision cylinder, but do not collide with geometry. Instead, Their
// lifespan is timed so they die when they have travelled the correct distance.
// The projectiles exist only on the server, are invisible and used only for
// collision. A carefully controlled emitter is used for the fire spray effect.
//
// Secondary sprays unignited fuel. It forms patches on surfaces, clouds in the
// air and soaks actors. This fuel can be ignited by many types of damage,
// expecially primary fire from the flamer.
//
// A central FireControl actor is used to list and control interactions among
// all fires and fuel deposits in the level.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class RX22EFlamer extends RX22AFlamer;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
//BallisticWeapon;


var bool bJetpack;
var float NextAmmoLossTickTime;
var   RX22ETank		AGasTank;

var Emitter 	TankFlame;
var   RX22EFireControl	FireControlE;

replication
{
	reliable if (Role==ROLE_Authority && bNetDirty)
		AGasTank, bJetpack, FireControlE;
}

simulated function PostNetBeginPlay()
{
	local RX22EFireControl FC;

	super(BallisticWeapon).PostNetBeginPlay();
	if (Role == ROLE_Authority && FireControlE == None)
	{
		foreach DynamicActors (class'RX22EFireControl', FC)
		{
			FireControlE = FC;
			return;
		}
		FireControlE = Spawn(class'RX22EFireControl', None);
	}
}


function RX22EFireControl GetFireControlE()
{
	return FireControlE;
}

function AttachToPawn(Pawn P)
{
	local name BoneName;

	Instigator = P;
	if ( ThirdPersonActor == None )
	{
		ThirdPersonActor = Spawn(AttachmentClass,Owner);
		InventoryAttachment(ThirdPersonActor).InitFor(self);
		AGasTank = RX22EAttachment(ThirdPersonActor).GasTankE;
		//AGasTank.Skins[0]=Texture'BWBP_SkrithWar_Tex.Main.RX22ETank';
	}
	else
		ThirdPersonActor.NetUpdateTime = Level.TimeSeconds - 1;
	BoneName = P.GetWeaponBoneFor(self);
	if ( BoneName == '' )
	{
		ThirdPersonActor.SetLocation(P.Location);
		ThirdPersonActor.SetBase(P);
	}
	else
		P.AttachToBone(ThirdPersonActor,BoneName);

	//log("at end of attach");
	//log(AGasTank);
}
simulated event AnimEnd (int Channel)
{
    local name anim;
    local float frame, rate;

	if (ClientState==WS_BringUp)
	{
	    GetAnimParams(Channel, anim, frame, rate);
 		if (Anim == SelectAnim)
 		{
			SafePlayAnim(ValveAnim, 1.0, 0.1);
 			return;
 		}
 	}
	super.AnimEnd(Channel);
}

exec simulated function WeaponSpecial(optional byte i)
{
	if (ReloadState != RS_None)
		return;
	if (Clientstate != WS_ReadyToFire)
		return;

	AGasTank.bHidden = False;

	ServerWeaponSpecial(i);
}

function ServerWeaponSpecial(optional byte i)
{
	if (!AGasTank.TankGoneOff() && !AGasTank.bDisableJetpackSpecial && !bJetpack)
	{
		//log("Special: using jetpack");
		bJetpack = true;
		AGasTank.LeakLoc = vect(0,0,1);
		AGasTank.LeakDir = Normal(AGasTank.Location-AGasTank.LeakLoc)<<AGasTank.Owner.Rotation;
		AGasTank.bNetGoRocket = true;
		AGasTank.bAlwaysRelevant = True;
		AGasTank.bHidden = False;
		AGasTank.GotoState('RocketPackSpecial');//was rocketpack
		//Instigator = InstigatedBy;
		/*log("LeakLoc: "$AGasTank.LeakLoc);
		log("LeakDir: "$AGasTank.LeakDir);
		log("bNetGoRocket "$AGasTank.bNetGoRocket);
		log("bAlwaysrelevant "$AGasTank.bAlwaysRelevant);

		log("Gastank owner is: "$AGasTank.Owner);*/
		//log("GoneOff :"$AGasTank.GoneOff());

	}
	else if ( !AGasTank.TankGoneOff() && !AGasTank.bDisableJetpackSpecial && bJetpack)
	{
		//log("Special: disabling jetpack");
		bJetpack = false;
		AGasTank.bHidden = False;
		AGasTank.bNetGoRocket = false;
		AGasTank.bAlwaysRelevant = false;
		if (AGasTank.TankFlame != None)
			AGasTank.TankFlame.Kill();
		AGasTank.AmbientSound = None;
		AGasTank.KillFlame();
		//AGasTank.DeathStage = 5;
		AGasTank.GotoState('');
	}
	//else if (AGasTank.TankGoneOff() || AGasTank.bDisableJetpackSpecial)
	//	log("tank is hit; won't do anything");
}



simulated event Tick (float DT)
{
	super(BallisticWeapon).Tick(DT);
	if (HeatLevel > 0 && LastFireTime < level.TimeSeconds - 4)
		HeatLevel = FMax(0, HeatLevel - DT/10);


	if ( bJetpack && NextAmmoLossTickTime < (level.TimeSeconds) )
	{
		if (HasMagAmmo(0))
			ConsumeMagAmmo(0,1);
		if (Ammo[0].AmmoAmount >= 2)
			ConsumeAmmo(0,1);
		NextAmmoLossTickTime = level.TimeSeconds + 1.5 * 0.1; //+ 1.0 * 0.1
	}
}

simulated function WeaponTick (float DT)
{
	super(BallisticWeapon).WeaponTick(DT);
	if ( (FireMode[0].IsFiring() && RX22EPrimaryFire(FireMode[0]).bIgnited) )
		HeatLevel = FMin(1, HeatLevel + DT/6);
	else if (FireMode[1].IsFiring())
		HeatLevel = FMin(1, HeatLevel + DT/2);

	if (Heater != None)
		Heater.SetHeat(HeatLevel);

	if (ThirdPersonActor == None) return;

	if (ThirdPersonActor != None && !Instigator.IsFirstPerson() && AIController(Instigator.Controller) == None)
	{
		if (Flame != None)
		{
			Flame.SetLocation(RX22EAttachment(ThirdPersonActor).GetTipLocation());
			Flame.SetRotation(rotator(Vector(GetAimPivot() + GetRecoilPivot()) >> GetPlayerAim()));
		}
	}
	if (AGasTank != None && AGasTank.bHidden)
		AGasTank.bHidden = false;
}

simulated event Destroyed()
{
	if (Flame != None)
		Flame.bHidden=false;
	if (Heater != None)
		Heater.Destroy();
	super.Destroyed();
}

exec simulated function CockGun(optional byte Type);
function ServerCockGun(optional byte Type);

function DropFrom(vector StartLocation)
{
    local int m;

	if (!RX22EAttachment(ThirdPersonActor).GasTankE.TankGoneOff())
	{
		super(BallisticWeapon).DropFrom(StartLocation);
		return;
	}

	if (AmbientSound != None)
		AmbientSound = None;

    ClientWeaponThrown();

    for (m = 0; m < NUM_FIRE_MODES; m++)
    {
        if (FireMode[m] != None && FireMode[m].bIsFiring)
            StopFire(m);
    }

	//if (Role == ROLE_AUTHORITY)
	//{
	if (RX22EAttachment(ThirdPersonActor).GasTankE.DeathStage < 12)
		RX22EAttachment(ThirdPersonActor).GasTankE.GoRogue();
	//}

	if ( Instigator != None )
		DetachFromPawn(Instigator);

    Destroy();
}

// AI Interface =====
// choose between regular or alt-fire

function byte BestMode()
{
	local Bot B;
	local float Dist;
	local int i;

	B = Bot(Instigator.Controller);
	if (B == None)
		return Rand(2);

	if (B.Target == None)
		return 1;

	Dist = VSize(B.Target.Location - Instigator.Location);

	if (Dist > FireMode[0].MaxRange())
		return Rand(2);

	if (Dist > FireMode[1].MaxRange() && level.TimeSeconds - Instigator.LastPainTime < 2.0)
		return 0;

	//Smart Bot: Try drench enemy, then ignite them when fuel high enough or almost out of ammo or almost dead
	if (B.Skill > Rand(7))
	{
		if (FireControlE == None) return 1;
		for (i=0;i<FireControlE.GasNodes.length;i++)
			if (FireControlE.GasNodes[i]!= None && FireControlE.GasNodes[i].Base == B.Target)
			{
				if (!FireControlE.GasNodes[i].bCanFeed)
					return 0;
				if (FireControlE.GasNodes[i].bCanIgnite && (Dist > FireMode[1].MaxRange() || FireControlE.GasNodes[i].Fuel >= FireControlE.GasNodes[i].MaxFuel * 0.9 || MagAmmo < 20 || Instigator.Health < 20))
			 		return 0;	// Ignition!
			 	if (Instigator.Health + (level.TimeSeconds - Instigator.LastPainTime) * 5 < 30)
			 		return 0;	// PANIC and try to survive!!!
			 	return 1;		// Just add more fuel to existing fire or increase soaking
			}
		if (MagAmmo < 20)
			return 0;
	 	if (Instigator.Health + (level.TimeSeconds - Instigator.LastPainTime) * 5 < 30)
	 		return 0;	// PANIC and try to survive!!!
	 	return 1;
	}
	else
	{
		if (level.TimeSeconds - Instigator.LastPainTime < 1.5)
			return 0;
		else if (Dist > FireMode[1].MaxRange())
			return 0;
		else if (FRand() > 1.0 - B.Aggression)
			return 0;
		return 1;
	}
}
/*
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
	// Enemy too far away
	if (Dist > 1800)
		Result *= 1400/Dist;
	else if (Dist < 500)
		Result -= 0.15 * (1-(Dist/1000)) * B.Skill;
	else
		Result += 0.04 * B.Skill;
	// If the enemy has a knife, this gun is handy
	if (B.Enemy.Weapon != None && B.Enemy.Weapon.bMeleeWeapon)
		Result += 0.04 * B.Skill;
	// Sniper bad, very bad
	else if (B.Enemy.Weapon != None && B.Enemy.Weapon.bSniping && Dist > 2)
		Result -= 0.4;
	return Result;
}

// tells bot whether to charge or back off while using this weapon
function float SuggestAttackStyle()
{
	return 0.3;
}

// tells bot whether to charge or back off while defending against this weapon
function float SuggestDefenseStyle()
{
    return -0.8;
}
// End AI Stuff =====
*/
defaultproperties
{
	BigIconMaterial=Texture'BWBP_SkrithWar_Tex.Main.BigIcon_RX22E'
	FireModeClass(0)=Class'BWBP_SWC_Pro.RX22EPrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.RX22ESecondaryFire'
	Description="RX22E Flame Thrower||Manuacturer: UTC Defense Tech|Primary: Jet of fire|Secondary: Fireball|Special: Jetpack||The classic RX22A flamethrower, while deadly, has always suffered from a fatal flaw: puncturing the gas tank forces the weapon (and its user) to be launched upward, eventually exploding. During a cutthroat battle in which their comrades were surrounded by Krao, three surviving members of the 12th Eagle regiment ignored common sense and forcibly punctured the tanks of their RX22As. They launched skyward and quickly scaled a small mountain before raining fire upon the terrified Krao. Though the members of the Eagle squadron had to abandon their weapons to avoid exploding to death, the battle was already won. Hearing of the regiment's unconventional victory, the UTC quickly attempted to develop a way to make the technique more effective. Four weapon iterations and millions of credits later, they were finally successful. The RX22E is much like its predecessors, though its tank is made of a stronger materials, and the weapon itself forgoes the gas spray for a flaming projectile that allows the user to capitalize on the weapon's gift of flight. Now, you, too, can fly like an Eagle - just don't do it for too long, lest you fall like Icarus (or worse, explode)."
	Priority=77
	PickupClass=Class'BWBP_SWC_Pro.RX22EPickup'
	AttachmentClass=Class'BWBP_SWC_Pro.RX22EAttachment'
	IconMaterial=Texture'BWBP_SkrithWar_Tex.Main.SmallIcon_RX22E'
	ItemName="RX22E Flame Thrower"
	Skins(1)=Texture'BWBP_SkrithWar_Tex.Main.RX22ESkin'
	ParamsClasses(0)=Class'RX22EFlamerWeaponParamsClassic'
	ParamsClasses(1)=Class'RX22EFlamerWeaponParamsClassic'
	ParamsClasses(2)=Class'RX22EFlamerWeaponParamsClassic'
	ParamsClasses(3)=Class'RX22EFlamerWeaponParamsClassic'
}
