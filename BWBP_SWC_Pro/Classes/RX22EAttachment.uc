// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=769981a0eb98
//=============================================================================
// RX22AAttachment.
//
// Thrid person attachment for RX22AFlamer. Bit more than your average attachment here...
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class RX22EAttachment extends RX22AAttachment;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
//BallisticAttachment;
/*

//var   RX22ETank			GasTank;

struct FlameHit			// Info about a flame hit event
{
	var vector			HitLoc;	// Where it hit
	var vector			HitNorm;// Normal for hit
	var float			HitTime;// When to make it happen
};

*/

var   RX22ETank			GasTankE;

replication//new
{
	reliable if (Role==ROLE_Authority)
		GasTankE;
}

simulated function SetOverlayMaterial( Material mat, float time, bool bOverride )
{
	Super.SetOverlayMaterial(mat, time, bOverride);
	if ( GasTankE != None )
		GasTankE.SetOverlayMaterial(mat, time, bOverride);
}

simulated function Hide(bool NewbHidden)
{
	super.Hide(NewbHidden);
	if (GasTankE!= None)
		GasTankE.bHidden = NewbHidden;
}

simulated function DoFlameHit(vector Loc, vector Norm)
{
//	local int i;

/*	if (i>=FireMarkers.length)
	{
		i = FireMarkers.length;
		FireMarkers.length = i + 1;
		FireMarkers[i].FireSpot = Loc;
		FireMarkers[i].Hits = 1;
		class'IM_RX22AScorch'.static.StartSpawn(Loc, Norm, 0, self);
	}
*/
	if (FlameHitFX == None)
		FlameHitFX = Spawn(class'RX22AFireHit',,,Loc, rotator(Norm));
	else
	{
		FlameHitFX.SetLocation(Loc);
		FlameHitFX.SetRotation(rotator(Norm));
	}
	KillFlameTime = level.TimeSeconds + 0.12;
}

simulated function EndFlameHit()
{
	if (FlameHitFX != None)
	{
		FlameHitFX.Kill();
		FlameHitFX = None;
	}
}

simulated event PostBeginPlay()
{
	super(BallisticAttachment).PostBeginPlay();

	if (Role == ROLE_Authority)
	{
		GasTankE = Spawn(class'RX22ETank',Instigator,,Instigator.Location - vector(Instigator.Rotation+rot(0,5000,0) )*14 + vect(0,0,24));
		GasTankE.Instigator = Instigator;
		GasTankE.Weapon = RX22EFlamer(Instigator.Weapon);
		if (level.NetMode == NM_DedicatedServer)
			GasTankE.SetBase(Instigator);
//		else
//			Instigator.AttachToBone(GasTankE,'Spine');
	}
}

simulated function FlashMuzzleFlash(byte Mode)
{
	if (Mode != 0)
		return;

	super.FlashMuzzleFlash(Mode);
	if (Ignition == None || Ignition.bDeleteMe )
		class'BUtil'.static.InitMuzzleFlash (Ignition, class'RX22AIgniter', DrawScale*FlashScale, self, 'tip2');
	if (Ignition != None && !bIgnited)
	{
		Ignition.Trigger(self, Instigator);
		bIgnited = true;
	}
}

simulated event Timer()
{
	super.Timer();
	StopSpray();
	bIgnited = false;
}

simulated event Tick(float DT)
{
	local int i;

	super.Tick(DT);

	for (i=0;i<FlameHits.length;i++)
		if (level.TimeSeconds >= FlameHits[i].HitTime)
		{
			DoFlameHit(FlameHits[i].HitLoc, FlameHits[i].HitNorm);
			FlameHits.Remove(i,1);
			i--;
		}
	if (FlameHitFX != None && level.TimeSeconds >= KillFlameTime)
		EndFlameHit();
}

simulated function InstantFireEffects(byte Mode)
{
	local vector Dir, End;
	local int i;

	if (level.NetMode == NM_DedicatedServer)
		return;

	if (Mode == 0)
	{
		/*if (GasSpray != None)
		{
			GasSpray.Kill();
			GasSpray.bHidden = false;
			GasSpray = None;
		}*/
		if (Flame == None)
			Flame = Spawn(class'RX22ASpray',Instigator,,GetTipLocation(), rotator(mHitLocation - GetTipLocation()));
		if (Instigator.IsFirstPerson())
			Flame.bHidden = true;
		else
		{
			Flame.bHidden = false;
			Flame.SetLocation(GetTipLocation());
			Flame.SetRotation(Rotator(mHitLocation - Flame.Location));
		}
		Flame.SetFlameRange(VSize(mHitLocation - Flame.Location));
		if (RX22EFlamer(Instigator.Weapon) != None)
			RX22EFlamer(Instigator.Weapon).Flame = Flame;
		FlyByEffects(Mode, mHitLocation);

		if (level.NetMode == NM_Client)
		{
			Dir = Normal(mHitLocation - (Instigator.Location + Instigator.EyePosition()));
			End = mHitLocation + Dir*20;
			mHitActor = Trace(mHitLocation, mHitNormal, End, End - Dir*40, false);
		}
		if (mHitActor != None)
		{
			i = FlameHits.length;
			FlameHits.length = i + 1;
			FlameHits[i].HitLoc = mHitLocation;
			FlameHits[i].HitNorm = mHitNormal;
			FlameHits[i].HitTime = level.TimeSeconds + VSize(Instigator.Location - mHitLocation) / 3600;
		}
	}
	else if (Mode == 1)
	{
		if (Flame != None)
		{
			Flame.Kill();
			Flame.bHidden = false;
			Flame = None;
		}

		/*
		if (GasSpray == None)
			GasSpray = Spawn(class'RX22AGasSpray',Instigator,,GetTipLocation(), rotator(mHitLocation - GetTipLocation()));
		if (Instigator.IsFirstPerson())
			GasSpray.bHidden = true;
		else
		{
			GasSpray.bHidden = false;
			GasSpray.SetLocation(GetTipLocation());
			GasSpray.SetRotation(Rotator(mHitLocation - GasSpray.Location));
		}
		GasSpray.SetFlameRange(VSize(mHitLocation - GasSpray.Location));
		if (RX22EFlamer(Instigator.Weapon) != None)
			RX22EFlamer(Instigator.Weapon).GasSpray = GasSpray;
		*/
	}
}

simulated function Vector GetTipLocation()
{
    local Coords C;
    C = GetBoneCoords('Muzzle');
    return C.Origin;
}

simulated function StopSpray()
{
	if (Flame != None)
	{
		Flame.Kill();
		Flame.bHidden = false;
		Flame = None;
	}
	if (Instigator != None && RX22EFlamer(Instigator.Weapon) != None)
		Instigator.Weapon.AmbientSound = None;

	if (GasSpray != None)
	{
		GasSpray.Kill();
		GasSpray.bHidden = false;
		GasSpray = None;
	}
	if (MuzzleFlash != None)
	{
		Emitter(MuzzleFlash).Kill();
		MuzzleFlash = None;
	}
	if (AltMuzzleFlash != None)
	{
		Emitter(AltMuzzleFlash).Kill();
		AltMuzzleFlash = None;
	}
}

simulated event Destroyed()
{
	EndFlameHit();
	if (GasTankE != None)
		GasTankE.AttachmentDestroyed();
	if (Ignition != None)
		Ignition.Destroy();
	if (Flame != None)
		Flame.Kill();
	if (GasSpray != None)
		GasSpray.Kill();
	super.Destroyed();
}
defaultproperties
{
	bAltRapidFire=False
	Skins(0)=Texture'BWBP_SkrithWar_Tex.Main.RX22ESkin'
}
