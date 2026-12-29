// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=cccbc4e8e8be
//=============================================================================
// M46AssaultRifle.
//
// M46 Assault Rifle, a powerful full auto assault rifle with a limited scope.
// Also has proximity grenade launcher secondary. It can be used to plant descrete devices to blow players to hell when they pass.
// Grenades also stick to players and vehicles, automatically triggering the mine!.
//
// by Logan "BlackEagle" Richert.
// uses code by Nolan "Dark Carnivour" Richert.
// Copyright© 2011 RuneStorm. All Rights Reserved.
//=============================================================================
class M46CAssaultRifle extends M46AssaultRifle;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Anims.ukx
var   float				DetAllStartTime;	// Time when started holding down the DetonateAll key.
var() float				DetAllDelayTime;	// DetonateAll key must be held fown for this long. Safety Device...
var   Array<M46CProximityMine>	CMines;		
var() Sound				DetonateSound;		// Sound when detoanter is used

/*replication
{
	reliable if (Role==ROLE_Authority)
		CMines;
}*/

// A grenade has just been picked up. Loads one in if we're empty
function GrenadePickedUp ()
{
	if (Ammo[1].AmmoAmount < Ammo[1].MaxAmmo)
	{
		if (Instigator.Weapon == self)
			LoadGrenade();
		else
			M46CSecondaryFire(FireMode[1]).bLoaded=true;
	}
	if (!Instigator.IsLocallyControlled())
		ClientGrenadePickedUp();
}

simulated function ClientGrenadePickedUp()
{
	if (Ammo[1].AmmoAmount < Ammo[1].MaxAmmo)
	{
		if (ClientState == WS_ReadyToFire)
			LoadGrenade();
		else
			M46CSecondaryFire(FireMode[1]).bLoaded=true;
	}
}

simulated function bool IsGrenadeLoaded()
{
	return M46CSecondaryFire(FireMode[1]).bLoaded;
}



simulated event AnimEnd (int Channel)
{
    local name anim;
    local float frame, rate;

    GetAnimParams(0, anim, frame, rate);
	if (anim == GrenadeLoadAnim)
	{
		IdleTweenTime=0.0;
		PlayIdle();
	}
	else
		IdleTweenTime=default.IdleTweenTime;
	if (Anim == FireMode[1].FireAnim && !M46CSecondaryFire(FireMode[1]).bLoaded)
		LoadGrenade();
	else
		Super.AnimEnd(Channel);
}

// Load in a grenade
simulated function LoadGrenade()
{
	TemporaryScopeDown(0.5, 0.9);
	if (Ammo[1].AmmoAmount < 1 || M46CSecondaryFire(FireMode[1]).bLoaded)
	{
		if(!M46CSecondaryFire(FireMode[1]).bLoaded)
			PlayIdle();
		return;
	}
	if (ReloadState == RS_None)
		PlayAnim(GrenadeLoadAnim, 1.1, , 0);
}

simulated function Notify_OAARGrenadeIn()		{	PlaySound(GrenLoadSound, SLOT_Misc, 0.5, ,64);	M46CSecondaryFire(FireMode[1]).bLoaded = true;	}

//=============================== Mine stuff ==============================
// Add old bombs to list
function GiveTo( pawn Other, optional Pickup Pickup )
{
	local M46CProximityMine E;
	local Actor A;

	super(BallisticWeapon).GiveTo(Other, Pickup);

	ForEach DynamicActors(class'Actor',A)
	{
		if (M46CProximityMine(A) == None)
			continue;
		E = M46CProximityMine(A);
		if (E.InstigatorController != None && E.InstigatorController == Instigator.Controller)
		{
			CMines[CMines.length] = E;
			E.Instigator = Instigator;
		}
	}
	//bHasDetonator = true;
}


exec simulated function WeaponSpecial(optional byte i)
{
	//if (!bHasDetonator)
	//	return;
	//ServerStartReload(i);
	ServerWeaponSpecial(i);
	if (level.NetMode == NM_Client)
		DetAllStartTime = Level.TimeSeconds;
	//log("1. WeaponSpecial");
}

function ServerWeaponSpecial(optional byte i)
{
	//if (!bHasDetonator)
	//	return;
	DetAllStartTime = Level.TimeSeconds;
	//log("2. ServerWeaponSpecial");
}

exec simulated function WeaponSpecialRelease (optional byte i)
{
	ServerWeaponSpecialRelease(i);
	if (level.NetMode == NM_Client)
		CommonWeaponSpecialRelease(i);
	//log("3. WeaponSpecialRelease");

}
function ServerWeaponSpecialRelease(optional byte i)
{
	//if (!bHasDetonator)
	//	return;
	//log("4. ServerWeaponSpecialRelease");
	Detonate(true); //new
	CommonWeaponSpecialRelease(i);
}
simulated function CommonWeaponSpecialRelease(optional byte i)
{
 	if (AIController(Instigator.Controller) == None && Level.TimeSeconds - DetAllStartTime > DetAllDelayTime)
		Detonate(true);
	//log("5. CommonWeaponSpecialrelease");
	DetAllStartTime = 0;
	//log(DetAllStartTime);
}


// Detonate chosen Mine, or all of them if none
simulated function Detonate(optional bool bAll)
{
	local int i;
	local array<int> DetonatedMines;

    if (Instigator.IsLocallyControlled())
		PlaySound(DetonateSound,,0.5);
	//log("Detonate start");
	if (Role < ROLE_Authority)
		return;
	if (bAll)
	{
		//log("In Detonate - bAll if");
		//log("Mine is "$CMines[i]);
		for (i=0;i<CMines.length;i++)
		{
			if (CMines[i] != None/* && Level.TimeSeconds >= CMines[i].DetonateTime*/)
			{
				//log("In Detonate mine check - Mine is: "$CMines[i]);
				//CMines[i].BlowUp(vect(0,0,0));
				//CMines[i].Explode(CMines[i].Location,vect(0,0,1));
				//CMines[i].bDetonate = true;
				CMines[i].Detonate();
				DetonatedMines[DetonatedMines.length]=i;
			}
		}
		for(i=DetonatedMines.length-1; i > -1; i--)
			CMines.Remove(DetonatedMines[i],1);
	}

}

// Charging bar shows throw strength
simulated function float ChargeBar()
{
	if (DetAllStartTime > 0)
		return FMin(level.TimeSeconds-DetAllStartTime, 1) / DetAllDelayTime;
	else
		return 0;

}


function AddMine (M46CProximityMine Mine)
{
//	log("In AddMine");
	CMines[CMines.length] = Mine;
//	log("Mine is "$Mine);
//	log("CMines.length is "$[CMines.Length]);
//	log("CMines[i] is: "$CMines[i]);
//	if (Bomb.bDeployed)
//		SelectedBomb = Bomb;
}
defaultproperties
{
	DetAllDelayTime=0.300000
	DetonateSound=Sound'BW_Core_WeaponSound.FP9A5.FP9-Detonate'
	BigIconMaterial=Texture'BWBP_SkrithWar_Tex.Main.BigIcon_M46C'
	ScopeViewTex=None
	FullZoomFOV=80.000000
	bNoCrosshairInScope=False
	SightOffset=(X=-8.000000,Z=18.000000)
	SightDisplayFOV=80.000000
	FireModeClass(0)=Class'BWBP_SWC_Pro.M46CPrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.M46CSecondaryFire'
	bSniping=False
	bShowChargingBar=True
	Description="M46C Scopeless Combat Rifle||Manufacturer: Black & Wood|Primary: Variable, High power bullets|Secondary: Launch Sticky Grenade|Special: Detonate Sticky Grenades||In poverty-stricken colonies situated near Skrith space, cleanup crews and medical personnel were often injured or killed as a result of the proximity grenades utilized by the M46. The M46C was designed to be a safer, more affordable alternative to Black & Wood's first high-powered assault weapon. The M46C lacks the short-range optical scope of the M46 and has a compliment of sticky grenades that can only be detonated manually by the user. The colonies that replaced the M46 with the M46C have already reported an 85% drop in accidental deaths or injuries."
	Priority=67
	PickupClass=Class'BWBP_SWC_Pro.M46CPickup'
	AttachmentClass=Class'BWBP_SWC_Pro.M46CAttachment'
	IconMaterial=Texture'BWBP_SkrithWar_Tex.Main.SmallIcon_M46C'
	ItemName="M46C Combat Rifle"
	Mesh=SkeletalMesh'BWBP_SkrithWar_Anims.M46C-AR'
	ParamsClasses(0)=Class'M46CAssaultRifleWeaponParamsClassic'
	ParamsClasses(1)=Class'M46CAssaultRifleWeaponParamsClassic'
	ParamsClasses(2)=Class'M46CAssaultRifleWeaponParamsClassic'
	ParamsClasses(3)=Class'M46CAssaultRifleWeaponParamsClassic'
}
