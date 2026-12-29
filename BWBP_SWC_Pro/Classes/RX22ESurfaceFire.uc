// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=1fb31a6bb092
//=============================================================================
// RX22ASurfaceFire.
//
// A fire on a surface. Intensity varies depending on fuel.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class RX22ESurfaceFire extends BW_FuelPatch
	placeable;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
var() float				Damage;			// Damage per 0.5 seconds
var() class<DamageType>	DamageType;		// Damage type for touching damage
//var   AvoidMarker		Fear;			// Da phear spauwt...
var Controller	InstigatorController;
var   float				LastTriggerTime;
var() Sound				IgniteSound;

var   RX22EFireControl	GasControl;
var   Pawn				Ignitioneer;	// Pawn responsible for igniting the fire

var   bool				bPlayIgnite;
var   actor				MyAmbientSoundActor;

replication
{
	unreliable if (Role == ROLE_Authority && bNetInitial)
		bPlayIgnite;
}

simulated event PostNetBeginPlay()
{
	super.PostNetBeginPlay();
	if (bPlayIgnite && Role < ROLE_Authority)
		PlayIgnite();
}

simulated function PlayIgnite()
{
	if (level.NetMode != NM_DedicatedServer)
		Spawn(class'RX22ATrailIgnite',,,Location);
	if (Role == ROLE_Authority)
		bPlayIgnite=true;
}

// Scales a RangeVector
simulated function RangeVector MultiplyRV (RangeVector RV, float Scale)
{
	RV.X.Max*=Scale;	RV.Y.Max*=Scale;	RV.Z.Max*=Scale;
	RV.X.Min*=Scale;	RV.Y.Min*=Scale;	RV.Z.Min*=Scale;
	return RV;
}

simulated function FuelChanged()
{
	if (level.NetMode == NM_DedicatedServer)
		return;
	Emitters[0].StartSizeRange = MultiplyRV(default.Emitters[0].StartSizeRange, lerp(Fuel/MaxFuel, 1, 2.5));
	Emitters[1].StartSizeRange = MultiplyRV(default.Emitters[1].StartSizeRange, lerp(Fuel/MaxFuel, 1, 2.25));
	if (Fuel/MaxFuel > 0.4)
	{
		Emitters[2].Disabled = false;
		Emitters[2].StartSizeRange = MultiplyRV(default.Emitters[2].StartSizeRange, lerp((Fuel-40)/(MaxFuel-40), 1, 1.5));
	}
	else
		Emitters[2].Disabled = true;
}

simulated function Timer()
{
	local int i;

	if (PhysicsVolume.bWaterVolume)
		return;

	super.Timer();

	if (Role < ROLE_Authority)
		return;

	for (i=0;i<Touching.length;i++)
	{
		if (Touching[i] == None)
			continue;
		if ( (Instigator == None || Instigator.Controller == None) && InstigatorController != None)
			Touching[i].SetDelayedDamageInstigatorController( InstigatorController );
		if (Ignitioneer != None && (Touching[i] == Instigator || BW_FuelPatch(Touching[i])!=None) || (Instigator==None && InstigatorController==None))
			class'BallisticDamageType'.static.GenericHurt (Touching[i], Damage+(Fuel/30)*Damage, Ignitioneer, Touching[i].Location, vect(0,0,0), DamageType);
		else
			class'BallisticDamageType'.static.GenericHurt (Touching[i], Damage+(Fuel/30)*Damage, Instigator, Touching[i].Location, vect(0,0,0), DamageType);
	}
}

simulated function PostBeginPlay()
{
	Super.PostBeginPlay();

	if (Role == ROLE_Authority)
	{
		if (Instigator == None)
			Instigator = Pawn(Owner);
		if (InstigatorController == None && Instigator != None)
			InstigatorController = Instigator.Controller;
	}

	if (PhysicsVolume.bWaterVolume)
	{	Destroy();	return;		}
	AddFuel(0);
	if (level.netMode != NM_DedicatedServer)
	{
		PlaySound(IgniteSound, , 0.4, , 96);
		MyAmbientSoundActor=Spawn(class'RX22AFlameSound',,,location);
	}
/*	if (level.NetMode != NM_Client)
	{
		Fear = Spawn(class'AvoidMarker');
		Fear.SetCollisionSize(120, 120);
    	Fear.StartleBots();
	}
*/
}

simulated function Destroyed()
{
//	if (Fear!=None)
//		Fear.Destroy();
	if (MyAmbientSoundActor != None)
		MyAmbientSoundActor.Destroy();
	if (GasControl!=None)
		GasControl.PatchRemove(self);
	super.Destroyed();
}

simulated function PhysicsVolumeChange( PhysicsVolume NewVolume )
{
	if ( NewVolume.bWaterVolume )
		Kill();
}
defaultproperties
{
	Damage=6.000000
	DamageType=Class'BWBP_SWC_Pro.DTRX22EFireTrap'
	IgniteSound=Sound'BW_Core_WeaponSound.RX22A.RX22A-IgniteFire'
	Fuel=20.000000
	MaxFuel=150.000000
	DrainRate=1.500000
	Extent=64
	bCanIgnite=False
	Begin Object Class=SpriteEmitter Name=SpriteEmitter0
		FadeOut=True
		FadeIn=True
		SpinParticles=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		BlendBetweenSubdivisions=True
		Acceleration=(Z=80.000000)
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(Y=(Min=0.900000,Max=0.900000),Z=(Min=0.600000,Max=0.600000))
		FadeOutStartTime=0.490000
		FadeInEndTime=0.490000
		MaxParticles=2
		StartLocationRange=(X=(Min=-15.000000,Max=15.000000),Y=(Min=-15.000000,Max=15.000000))
		StartSpinRange=(X=(Min=0.450000,Max=0.550000))
		SizeScale(0)=(RelativeSize=0.700000)
		SizeScale(1)=(RelativeTime=1.000000,RelativeSize=1.000000)
		StartSizeRange=(X=(Min=50.000000,Max=60.000000),Y=(Min=40.000000,Max=50.000000),Z=(Min=40.000000,Max=50.000000))
		Texture=Texture'BW_Core_WeaponTex.Particles.BlazingSubdivide'
		TextureUSubdivisions=4
		TextureVSubdivisions=2
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=1.000000,Max=1.000000)
	End Object
	Emitters(0)=SpriteEmitter'BWBP_SWC_Pro.RX22ESurfaceFire.SpriteEmitter0'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter2
		UseDirectionAs=PTDU_Normal
		ProjectionNormal=(X=1.000000,Z=0.000000)
		FadeOut=True
		FadeIn=True
		SpinParticles=True
		UniformSize=True
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(Y=(Min=0.800000,Max=0.800000),Z=(Min=0.500000,Max=0.500000))
		FadeOutStartTime=0.500000
		FadeInEndTime=0.500000
		CoordinateSystem=PTCS_Relative
		MaxParticles=2
		DetailMode=DM_SuperHigh
		StartLocationOffset=(X=-31.000000)
		StartSpinRange=(X=(Max=1.000000))
		StartSizeRange=(X=(Min=40.000000,Max=60.000000),Y=(Min=40.000000,Max=60.000000),Z=(Min=40.000000,Max=60.000000))
		Texture=Texture'BW_Core_WeaponTex.Particles.Explode2'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=1.000000,Max=1.000000)
	End Object
	Emitters(1)=SpriteEmitter'BWBP_SWC_Pro.RX22ESurfaceFire.SpriteEmitter2'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter5
		FadeOut=True
		FadeIn=True
		Disabled=True
		Backup_Disabled=True
		UniformSize=True
		Acceleration=(Z=80.000000)
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=32,G=64,R=255,A=255))
		ColorMultiplierRange=(Y=(Min=0.800000,Max=0.800000),Z=(Min=0.500000,Max=0.500000))
		FadeOutStartTime=0.392000
		FadeInEndTime=0.392000
		MaxParticles=2
		DetailMode=DM_High
		StartLocationRange=(X=(Min=-10.000000,Max=10.000000),Y=(Min=-10.000000,Max=10.000000),Z=(Min=10.000000,Max=10.000000))
		StartSizeRange=(X=(Max=140.000000),Y=(Max=140.000000),Z=(Max=140.000000))
		InitialParticlesPerSecond=5000.000000
		Texture=Texture'BW_Core_WeaponTex.Particles.FlareB2'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.800000,Max=0.800000)
	End Object
	Emitters(2)=SpriteEmitter'BWBP_SWC_Pro.RX22ESurfaceFire.SpriteEmitter5'
	AutoDestroy=True
	bNoDelete=False
	bNetInitialRotation=True
	RemoteRole=ROLE_SimulatedProxy
	CollisionRadius=72.000000
	CollisionHeight=70.000000
	bCollideActors=True
}
