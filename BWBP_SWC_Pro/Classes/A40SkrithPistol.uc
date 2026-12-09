// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=d62a3e5e309d
//=============================================================================
// A40SkrithPistol
// Based on the older version of the A42, but with the overheating system from the lightning gun
//
// Alien energy sidearm with recharging ammo, a rapid fire projectile fire for
// primary.
//=============================================================================
class A40SkrithPistol extends A42SkrithPistol;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
var bool		bIsVenting;			// Busy venting
var() Sound		VentingSound;		// Sound to loop when venting
var float		NextChangeMindTime;	// For AI
var Actor GlowFXAmb;

replication
{
	reliable if (ROLE==ROLE_Authority)
		ClientOverCharge, Notify_GlowFXOff, Notify_GlowFXOn, InitGlowFx;
}


// -----------------------------------------------
// Events and target related stuff called from firemodes

simulated function ClientOverCharge()
{
	if (Firemode[0].bIsFiring)
		StopFire(1);
}



// -----------------------------------------------
// Heat stuff

simulated function float ChargeBar()
{
	return HeatLevel / 10;
}
// BW Pro's A42 cools off fast once its HeatDeclineTime passes; the A40 vents at its own rate, so its Tick skips the
// A42's and keeps only the charge coming back (as the BW 2.5 A42 did)
// BW Pro's A42 cools off fast once its HeatDeclineTime passes; the A40 vents at its own rate, so its Tick skips the
// A42's and keeps only the charge coming back (as the BW 2.5 A42 did)
// BW Pro's A42 cools off fast once its HeatDeclineTime passes; the A40 vents at its own rate, so its Tick skips the
// A42's and keeps only the charge coming back (as the BW 2.5 A42 did)
// BW Pro's A42 cools off fast once its HeatDeclineTime passes; the A40 vents at its own rate, so its Tick skips the
// A42's and keeps only the charge coming back (as the BW 2.5 A42 did)
// BW Pro's A42 cools off fast once its HeatDeclineTime passes; the A40 vents at its own rate, so its Tick skips the
// A42's and keeps only the charge coming back (as the BW 2.5 A42 did)
// BW Pro's A42 cools off fast once its HeatDeclineTime passes; the A40 vents at its own rate, so its Tick skips the
// A42's and keeps only the charge coming back (as the BW 2.5 A42 did)
// BW Pro's A42 cools off fast once its HeatDeclineTime passes; the A40 vents at its own rate, so its Tick skips the
// A42's and keeps only the charge coming back (as the BW 2.5 A42 did)
// BW Pro's A42 cools off fast once its HeatDeclineTime passes; the A40 vents at its own rate, so its Tick skips the
// A42's and keeps only the charge coming back (as the BW 2.5 A42 did)
simulated event Tick (float DT)
{
	if (HeatLevel > 0)
	{
		if (bIsVenting)
			Heatlevel = FMax(HeatLevel - 1.25 * DT, 0);
		else
			Heatlevel = FMax(HeatLevel - 0.25 * DT, 0);
	}
	if (Role == ROLE_Authority && NextAmmoTickTime < level.TimeSeconds)
	{
		if (MagAmmo < default.MagAmmo)
			MagAmmo=Min(default.MagAmmo, MagAmmo+1);
		NextAmmoTickTime = Level.TimeSeconds + 0.35;
	}
	super(BallisticHandgun).Tick(DT);
}

simulated function AddHeat(float Amount, float DeclineTime)
{
	HeatLevel += Amount;
	if (HeatLevel >= 10 && HeatLevel < 12)
		Heatlevel = 12;
}

simulated function ClientSetHeat(float NewHeat)
{
	HeatLevel = NewHeat;
}

// A dropped A40 keeps its heat, less what it lost while on the ground
// A dropped A40 keeps its heat, less what it lost while on the ground
// A dropped A40 keeps its heat, less what it lost while on the ground
// A dropped A40 keeps its heat, less what it lost while on the ground
// A dropped A40 keeps its heat, less what it lost while on the ground
// A dropped A40 keeps its heat, less what it lost while on the ground
// A dropped A40 keeps its heat, less what it lost while on the ground
// A dropped A40 keeps its heat, less what it lost while on the ground
function GiveTo(Pawn Other, optional Pickup Pickup)
{
	super.GiveTo(Other, Pickup);
	if (bDeleteMe)
		return;
	if (A40Pickup(Pickup) != None)
		HeatLevel = FMax( 0.0, A40Pickup(Pickup).HeatLevel - (level.TimeSeconds - A40Pickup(Pickup).HeatTime) * 0.25 );
	if (level.NetMode == NM_ListenServer || level.NetMode == NM_DedicatedServer)
		ClientSetHeat(HeatLevel);
}

simulated event WeaponTick(float DT)
{
	super.WeaponTick(DT);

	if (AIController(Instigator.Controller) != None)
	{
		if (HeatLevel > 0)
		{
			if (  BotShouldReload() && !Instigator.Controller.LineOfSightTo(AIController(Instigator.Controller).Enemy) && !IsGoingToVent())
				BotReload();
		}
		else if (bIsVenting)
			ReloadRelease();
	}



	if (!Instigator.IsLocallyControlled())
		return;


}


simulated function BringUp(optional Weapon PrevWeapon)
{
	bIsVenting = false;
	if (GlowFX != None) Notify_GlowFXOff();
	if (GlowFXAmb != None)
		GlowFXAmb.Destroy();

	if (Instigator.IsLocallyControlled() && level.DetailMode == DM_SuperHigh && class'BallisticMod'.default.EffectsDetailMode >= 2)
	{
    		GlowFXAmb = None;
		class'BUtil'.static.InitMuzzleFlash (GlowFXAmb, class'A40AmbientFX', DrawScale, self, 'tip');
		if (GlowFXAmb != None)
		{
			if ((IsSlave() && Othergun.Hand >= 0) || (!IsSlave() && Hand < 0))
				GlowFXAmb.SetRelativeRotation(rot(0,0,32768));
		}
	}
	super(ballistichandgun).BringUp(PrevWeapon);

	AmbientSound = None;
	Instigator.AmbientSound = UsedAmbientSound;
	Instigator.SoundVolume = default.SoundVolume;
	Instigator.SoundPitch = default.SoundPitch;
	Instigator.SoundRadius = default.SoundRadius;
	Instigator.bFullVolume = true;

}
simulated function bool PutDown()
{
	if (super.PutDown())
	{
		if (bIsVenting)
		{
			if (level.NetMode == NM_Client)
				bIsVenting = false;
			ServerReloadRelease();
		}

		Instigator.AmbientSound = None;
		Instigator.SoundVolume = Instigator.default.SoundVolume;
		Instigator.SoundPitch = Instigator.default.SoundPitch;
		Instigator.SoundRadius = Instigator.default.SoundRadius;
		Instigator.bFullVolume = Instigator.default.bFullVolume;
		return true;
	}
	return false;
}

simulated function InitGlowFX()
{
	if (GlowFXAmb == None)
		class'BUtil'.static.InitMuzzleFlash (GlowFXAmb, class'A40AmbientFX', DrawScale, self, 'tip');

	if (GlowFX == None)
	{
    		if (Instigator.IsLocallyControlled() && level.DetailMode == DM_SuperHigh && class'BallisticMod'.default.EffectsDetailMode >= 2)
    		{
    			GlowFX = None;
			class'BUtil'.static.InitMuzzleFlash (GlowFX, class'A40VentFX', DrawScale, self, 'tip');
			if (GlowFX != None)
			{
				if ((IsSlave() && Othergun.Hand >= 0) || (!IsSlave() && Hand < 0))
					GlowFX.SetRelativeRotation(rot(0,0,32768));
			}
		}
	}
}


// -----------------------------------------------
// Reload / Venting stuff
simulated function bool IsGoingToVent()
{
    local name anim;
    local float frame, rate;
    GetAnimParams(0, anim, frame, rate);
	if (Anim == 'SecIdle')
 		return true;
	return false;
}

exec simulated function Reload(optional byte i)
{
	if (!IsFiring())
		SafePlayAnim('SecIdle', 1.0, 0.1);
	if (A40SkrithPistol(OtherGun) != None)
		OtherGun.SafePlayAnim('SecIdle', 1.0, 0.1);
}

simulated event AnimEnd (int Channel)
{
    local name anim;
    local float frame, rate;

    GetAnimParams(0, anim, frame, rate);

	if (Anim == 'SecIdle')
	{
		if (level.NetMode == NM_Client)
			bIsVenting = true;
		ServerStartReload();
		if (A40SkrithPistol(OtherGun) != None)
		{
			if (level.NetMode == NM_Client)
				A40SkrithPistol(OtherGun).bIsVenting = true;
			OtherGun.ServerStartReload();
		}
	}

	super.AnimEnd(Channel);
}
function ServerStartReload (optional byte i)
{
	if (!Instigator.IsLocallyControlled())
	{	Instigator.AmbientSound = VentingSound;
		Instigator.SoundVolume = 128;	}
	bIsVenting = true;
	Notify_GlowFXOn();
	if (A40SkrithPistol(OtherGun) != None) 
	{
		A40SkrithPistol(OtherGun).bIsVenting = true;
		A40SkrithPistol(OtherGun).Notify_GlowFXOn();
	}	

}
simulated function PlayIdle()
{
    if (bIsVenting)
		SafeLoopAnim('SecIdle', 0.5, IdleTweenTime, ,"IDLE");
	else
		super.PlayIdle();
}

simulated event Destroyed()
{
	if (GlowFXAmb != None)
		GlowFXAmb.Destroy();
	if (GlowFX != None)
		GlowFX.Destroy();
	super(BallisticHandgun).Destroyed();
}

exec simulated  function ReloadRelease(optional byte i)
{
    local name anim;
    local float frame, rate;

	Instigator.AmbientSound = UsedAmbientSound;
	Instigator.SoundVolume = default.SoundVolume;
	if (!bIsVenting)
	{
		GetAnimParams(0, anim, frame, rate);
		if (Anim != 'SecIdle')
			return;
		SafePlayAnim('Idle', 1.0, 0.2);
		if (A40SkrithPistol(OtherGun) != None) A40SkrithPistol(OtherGun).SafePlayAnim('Idle', 1.0, 0.2);
		if (frame < 0.5)
			SetAnimFrame(1-frame);
	}
	else
	{
		SafePlayAnim('Idle', 1.0, 0.2);
		if (A40SkrithPistol(OtherGun) != None) A40SkrithPistol(OtherGun).SafePlayAnim('Idle', 1.0, 0.2);
	}

	if (level.NetMode == NM_Client)
	{
		//log("reload release");
		bIsVenting = false;
		if (A40SkrithPistol(OtherGun) != None) A40SkrithPistol(OtherGun).bIsVenting = false;
	}
	 
	Notify_GlowFXOff();
	if (A40SkrithPistol(OtherGun) != None) A40SkrithPistol(OtherGun).Notify_GlowFXOff();
	ServerReloadRelease();
}

function ServerReloadRelase()
{
	//log("In serverreloadrelease");
	Super.ServerReloadRelease();
	if (A40SkrithPistol(OtherGun) != None) A40SkrithPistol(OtherGun).ServerReloadRelease();
	Notify_GlowFXOff();
	if (A40SkrithPistol(OtherGun) != None) A40SkrithPistol(OtherGun).Notify_GlowFXOff();
}


simulated function Notify_GlowFXOn()
{
	//if (AmmoAmount(0) > 0 && level.DetailMode>DM_Low)
	Instigator.AmbientSound = VentingSound;
	Instigator.SoundVolume = 128;
	if (level.DetailMode>DM_Low)
		InitGlowFX();
}

simulated function Notify_GlowFXOff()
{
	Instigator.AmbientSound = Instigator.Default.AmbientSound;
	Instigator.SoundVolume = Instigator.Default.SoundVolume;
	if (GlowFX != None)
	{	Emitter(GlowFX).Kill();	GlowFX=None;	}

}

function ServerReloadRelease(optional byte i)
{
	if (!Instigator.IsLocallyControlled())
	{	Instigator.AmbientSound = UsedAmbientSound;
		Instigator.SoundVolume = default.SoundVolume;	}
	bIsVenting = false;
	if (A40SkrithPistol(OtherGun) != None) A40SkrithPistol(OtherGun).bIsVenting = false;
}


// Scope up anim has ended. Now view through the scope or sights
// Changed to prevent bot errors
//Stop viewing through the scope or sights and play scope down anim
//Changed to prevent bot errors
// AI Interface =====
// Is reloading a good idea???
function bool BotShouldReload ()
{
	if ( (!bIsVenting) && (HeatLevel > 2) && (Level.TimeSeconds - AIController(Instigator.Controller).LastSeenTime > AIReloadTime) &&
		 (Level.TimeSeconds - Instigator.LastPainTime > AIReloadTime) )
		return true;
	return false;
}
// Makes a bot reload if they have the skill or its forced
// Allows clever bots to reload when they get the chance and dumb ones only when they have to
function bool BotReload(optional bool bForced)
{
	if (bForced || AIController(Instigator.Controller).Skill >= Rand(4))
	{
		Reload();
		return true;
	}
	return false;
}


// return false if out of range, can't see target, etc.
function bool CanAttack(Actor Other)
{
    local float Dist;
    local vector HitLocation, HitNormal, projStart;
    local actor HitActor;
    local int EC;
    local AIController B;
    local actor Victims;

    if ( (Instigator == None) || (Instigator.Controller == None) )
        return false;

    // check that target is within range
    Dist = VSize(Instigator.Location - Other.Location);
    if (Dist > FireMode[1].MaxRange())
	{
		BotReload();
        return false;
	}
    // check that can see target
    if (BotShouldReload() && !Instigator.Controller.LineOfSightTo(Other) && !IsGoingToVent())
	{
		BotReload();
        return false;
	}

	if (HeatLevel >= 10 && !IsGoingToVent())
	{
		BotReload();
        return false;
	}

	if (Instigator.PhysicsVolume.bWaterVolume)
	{
		B = AIController(Instigator.Controller);
		if (B != None && B.Skill >= Rand(4))
		{
			ForEach Instigator.PhysicsVolume.TouchingActors(class'Actor', Victims)
			{
				if (Pawn(Victims) != None)
				{
					Dist = VSize(Victims.location - Instigator.location);
					if (Dist > 1900)
						continue;
					if (level.Game.bTeamGame && Instigator.Controller.SameTeamAs(Pawn(HitActor).Controller))
					{
						if (B.Skill >= Rand(4) && TeamGame(level.Game) != None && TeamGame(level.Game).FriendlyFireScale > 0.1)
							return false;
					}
					else
						EC += Min(1500, 2000 - Dist);
				}
			}
			if (EC < 1990)
				return false;
		}
	}
	if (bIsVenting && HeatLevel < 10 && AIController(Instigator.Controller).Skill >= Rand(5) && (Level.TimeSeconds - Instigator.LastPainTime < 0.5))
		ReloadRelease();
	if (bIsVenting && AIController(Instigator.Controller).Skill + Rand(2) >= HeatLevel)
		ReloadRelease();

    // check that would hit target, and not a friendly
	if (level.Game.bTeamGame)
	{
    	projStart = Instigator.Location + Instigator.EyePosition();
		HitActor = Trace(HitLocation, HitNormal, Other.Location + Other.CollisionHeight * vect(0,0,0.8), projStart, true);
    	if ( (HitActor == None) || (HitActor == Other) || (Pawn(HitActor) == None)
			|| (Pawn(HitActor).Controller == None) || !Instigator.Controller.SameTeamAs(Pawn(HitActor).Controller) )
        	return true;
	    return false;
    }
   	return true;
}
defaultproperties
{
	VentingSound=Sound'BW_Core_WeaponSound.LightningGun.LG-Coolant'
	OverHeatSound=Sound'BW_Core_WeaponSound.LightningGun.LG-OverHeat'
	BigIconMaterial=Texture'BWBP_SkrithWar_Tex.Main.BigIcon_A40'
	FireModeClass(0)=Class'BWBP_SWC_Pro.A40PrimaryFire'
	FireModeClass(1)=Class'BCoreProV55.BallisticScopeFire'
	Description="A40 Skrith Sidearm||Manufacturer: Unknown Skrith Engineers|Primary: Slower moving, Energy Fire|Secondary: Iron Sights||The A40 Skrith Sidearm is an older model of the infamous A42 'Whip.' It fires energy projectiles that are on par with those fired by the A73, but it consumes ammo at a rapid rate and lacks the focused energy beam of the A42. It is also prone to overheating and must be cooled frequently. Because and its high upkeep, the A40 is a generally uncommon sight on the battlefield, as it was eventually phased out by the Skrith military."
	Priority=7
	PickupClass=Class'BWBP_SWC_Pro.A40Pickup'
	AttachmentClass=Class'BWBP_SWC_Pro.A40Attachment'
	IconMaterial=Texture'BWBP_SkrithWar_Tex.Main.SmallIcon_A40'
	ItemName="A40 Skrith Sidearm"
	Skins(1)=Shader'BWBP_SkrithWar_Tex.Main.A40Skin_SD'
	ParamsClasses(0)=Class'A40SkrithPistolWeaponParamsClassic'
	ParamsClasses(1)=Class'A40SkrithPistolWeaponParamsClassic'
	ParamsClasses(2)=Class'A40SkrithPistolWeaponParamsClassic'
	ParamsClasses(3)=Class'A40SkrithPistolWeaponParamsClassic'
}
