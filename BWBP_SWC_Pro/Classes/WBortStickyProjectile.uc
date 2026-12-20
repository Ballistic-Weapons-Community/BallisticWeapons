// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=ebd65f9c77a9
class WBortStickyProjectile extends BallisticGrenade;

#exec OBJ LOAD FILE=WeaponSounds.uax
#exec OBJ LOAD FILE=MenuSounds.uax
#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithInv_Static.usx
//var bool bCanHitOwner;
//var xEmitter Trail;
//var() float DampenFactor, DampenFactorParallel;
var class<xEmitter> HitEffectClass;
var float LastSparkTime;
var Actor IgnoreActor; //don't stick to this actor
var byte Team;
var Emitter Beacon;
var() float SlugSize;
var   Emitter PATrail;

replication
{
	reliable if (bNetDirty && Role == ROLE_Authority)
		IgnoreActor, Team, SlugSize;
}

simulated function InitEffects ()
{
	super.InitEffects();

	if (Level.NetMode != NM_DedicatedServer && Speed > 400 && PATrail==None && level.DetailMode == DM_SuperHigh)
	{
		PATrail = Spawn(class'PineappleTrail', self,, Location);
		if (PATrail != None)
			class'BallisticEmitter'.static.ScaleEmitter(PATrail, DrawScale);
		if (PATrail != None)
			PATrail.SetBase (self);
	}
}

simulated function DestroyEffects()
{
	super.DestroyEffects();
	if (PATrail != None)
		PATrail.Kill();
}


simulated function Destroyed()
{
    //if ( Trail != None )
    //    Trail.mRegen = false; // stop the emitter from regenerating
    //explosion
    if ( !bNoFX )
    {
		if ( EffectIsRelevant(Location,false) )
		{
			Spawn(class'WBOGPGrenadeExplosionEffect',,, Location, rotator(vect(0,0,1)));
			Spawn(ExplosionDecal,self,, Location, rotator(vect(0,0,-1)));
		}
		PlaySound(sound'WeaponSounds.BExplosion3',,1.0*TransientSoundVolume);
	}
    //if ( ONSGrenadeLauncher(Owner) != None)
    	//ONSGrenadeLauncher(Owner).CurrentGrenades--;

	if ( Beacon != None )
		Beacon.Destroy();

    Super.Destroyed();
}

simulated function PostBeginPlay()
{
	local PlayerController PC;

    Super.PostBeginPlay();

    if ( Level.NetMode != NM_DedicatedServer)
    {
		PC = Level.GetLocalPlayerController();
		if ( (PC.ViewTarget != None) && VSize(PC.ViewTarget.Location - Location) < 5500 )
	        //Trail = Spawn(class'GrenadeSmokeTrail', self,, Location, Rotation);
		Trail = Spawn(TrailClass, self,, Location, Rotation);
    }

    Velocity = Speed * Vector(Rotation);
    RandSpin(25000);
    if (PhysicsVolume.bWaterVolume)
        Velocity = 0.6*Velocity;

    if (Role == ROLE_Authority && Instigator != None)
    	Team = Instigator.GetTeamNum();
}

simulated function PostNetBeginPlay()
{
	if ( Level.NetMode != NM_DedicatedServer )
	{
		if (Team == 1)
			Beacon = spawn(class'ONSGrenadeBeaconBlue', self);
		else
			Beacon = spawn(class'ONSGrenadeBeaconRed', self);

		if (Beacon != None)
			Beacon.SetBase(self);
	}
	Super.PostNetBeginPlay();
}

simulated function Landed( vector HitNormal )
{
    HitWall( HitNormal, None );
}

simulated function ProcessTouch( actor Other, vector HitLocation )
{
    if (!bPendingDelete && Base == None && Other != IgnoreActor && (!Other.bWorldGeometry && Other.Class != Class && (Other != Instigator || bCanHitOwner)))
	Stick(Other, HitLocation);

    else
        Super.ProcessTouch(Other,HitLocation);
}


simulated function HitWall( vector HitNormal, actor Wall )
{
    local Vector VNorm;
	//local PlayerController PC;

    if (Vehicle(Wall) != None || Pawn(Wall) != None)
    {
        Touch(Wall);
        return;
    }

    // Reflect off Wall w/damping
    VNorm = (Velocity dot HitNormal) * HitNormal;
    Velocity = -VNorm * DampenFactor + (Velocity - VNorm) * DampenFactorParallel;

    RandSpin(100000);
    Speed = VSize(Velocity);

	if (Speed < 40)
	{
		bBounce = False;
		SetPhysics(PHYS_None);
		if (Trail != None && !TrailWhenStill)
		{
			DestroyEffects();
		}
	}
	else if (Pawn(Wall) == None && (Level.NetMode != NM_DedicatedServer) && (Speed > 100) && (!Level.bDropDetail) && (Level.DetailMode != DM_Low) && EffectIsRelevant(Location,false))
	{
		if (ImpactSound != None)
			PlaySound(ImpactSound, SLOT_Misc );
		if (ImpactManager != None)
			ImpactManager.static.StartSpawn(Location, HitNormal, Wall.SurfaceType, Owner);
    }
}

/*simulated function HitWallOLD( vector HitNormal, actor Wall )
{
    local Vector VNorm;
	local PlayerController PC;

    if (Vehicle(Wall) != None)
    {
        Touch(Wall);
        return;
    }

    // Reflect off Wall w/damping
    VNorm = (Velocity dot HitNormal) * HitNormal;
    Velocity = -VNorm * DampenFactor + (Velocity - VNorm) * DampenFactorParallel;

    RandSpin(100000);
    Speed = VSize(Velocity);

    if ( Speed < 40 )
    {
        bBounce = False;
        SetPhysics(PHYS_None);
        //if ( Trail != None )
        //    Trail.mRegen = false; // stop the emitter from regenerating
	if (Trail != None && !TrailWhenStill)
	{
		DestroyEffects();
	}
    }
    else
    {
		if ( (Level.NetMode != NM_DedicatedServer) && (Speed > 250) )
			PlaySound(ImpactSound, SLOT_Misc );
        if ( !Level.bDropDetail && (Level.DetailMode != DM_Low) && (Level.TimeSeconds - LastSparkTime > 0.5) && EffectIsRelevant(Location,false) )
        {
			PC = Level.GetLocalPlayerController();
			if ( (PC.ViewTarget != None) && VSize(PC.ViewTarget.Location - Location) < 2000 )
				Spawn(HitEffectClass,,, Location, Rotator(HitNormal));
            LastSparkTime = Level.TimeSeconds;
        }
    }
}*/

simulated function Explode(vector HitLocation, vector HitNormal)
{
    LastTouched = Base;
   // BlowUp(HitLocation);
    Destroy();
}

simulated function TakeDamage(int Damage, Pawn EventInstigator, vector HitLocation, vector Momentum, class<DamageType> DamageType)
{
	//local Actor A;

	/*if (Damage > 0)
	{
		if (Base != None && DamageType != MyDamageType)
		{
			if (EventInstigator == None || EventInstigator != Instigator)
			{
				UnStick();
				return;
			}
		}
		else if (IgnoreActor != None) //just got knocked off something I was stuck to, so don't explode
			foreach VisibleCollidingActors(IgnoreActor.Class, A, DamageRadius)
				return;

		Explode(Location, vect(0,0,1));
	}*/
}

simulated function Stick(actor HitActor, vector HitLocation)
{
    //if ( Trail != None )
    //    Trail.mRegen = false; // stop the emitter from regenerating

    bBounce = False;
    LastTouched = HitActor;
    SetPhysics(PHYS_None);
    if (HitActor != None)
    {
	//log("LifeSpan: "$LifeSpan);
	if (LifeSpan != 18) LifeSpan = 18;//10
    	SetBase(HitActor);
        class'BallisticDamageType'.static.GenericHurt (HitActor, Damage, Instigator, Location, MomentumTransfer * (HitActor.Location - Location), MyDamageType);
	HitActor.TakeDamage(Damage,Instigator,vect(0,0,0),vect(0,0,0),MyDamageType);

    }
   log("HitActor is: "$HitActor);

    if (Base == None)
    {
    	UnStick();
    	return;
    }
    bCollideWorld = False;
    bProjTarget = true;

	PlaySound(Sound'MenuSounds.Select3',,2.5*TransientSoundVolume);
	SetTimer(0.1,True);
}

simulated event Timer()
{
	if (SlugSize < 2)//10
	{
		SetDrawScale(DrawScale * 1.025);//1.01
		SlugSize *= 1.025;//+= 0.055;//0.05 //0.035
		//log("Slugsize is: "$SlugSize);
	}
	super(Projectile).Timer();
}

simulated function UnStick()
{
	Velocity = vect(0,0,0);
	IgnoreActor = Base;
	SetBase(None);
	SetPhysics(PHYS_Falling);
	bCollideWorld = true;
	bProjTarget = false;
	LastTouched = None;
}

simulated function BaseChange()
{
	if (!bPendingDelete && Physics == PHYS_None && Base == None)
		UnStick();
}

simulated function PawnBaseDied()
{
	Explode(Location, vect(0,0,1));
}

//     ImpactSound=ProceduralSound'WeaponSounds.PGrenFloor1.P1GrenFloor1'
defaultproperties
{
	HitEffectClass=Class'XEffects.WallSparks'
	SlugSize=0.300000
	TrailWhenStill=False
	ImpactDamageType=Class'BWBP_SWC_Pro.DTWBOGPRubber'
	ImpactManager=Class'BallisticProV55.IM_NRP57Grenade'
	TrailClass=Class'BallisticProV55.NRP57Trail'
	Speed=1500.000000
	MaxSpeed=2000.000000
	TossZ=0.000000
	bSwitchToZeroCollision=True
	Damage=5.000000
	DamageRadius=0.000000
	MomentumTransfer=500.000000
	MyDamageType=Class'BWBP_SWC_Pro.DTWBOGPRubber'
	ImpactSound=SoundGroup'BW_Core_WeaponSound.NRP57.NRP57-Concrete'
	ExplosionDecal=Class'Onslaught.ONSRocketScorch'
	StaticMesh=StaticMesh'BWBP_SkrithInv_Static.WBOGP.WBortSlug'
	CullDistance=5000.000000
	bNetTemporary=False
	bOnlyDirtyReplication=True
	LifeSpan=100.000000
	DrawScale=0.300000
	AmbientGlow=100
	CollisionRadius=1.000000
	CollisionHeight=1.000000
	bProjTarget=True
	bUseCollisionStaticMesh=True
	DesiredRotation=(Pitch=12000,Yaw=5666,Roll=2334)
}
