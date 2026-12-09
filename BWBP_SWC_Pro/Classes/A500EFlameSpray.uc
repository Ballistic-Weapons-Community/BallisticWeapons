// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=080cba5d15c5
//=============================================================================
// RSDarkFlameSpray.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class A500EFlameSpray extends DGVEmitter;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
state Terminated
{
	simulated function BeginState()
	{
		SetTimer(0.15, false);
	}
	event Timer()
	{
		Kill();
	}
}

simulated function SetFlameRange(float Range)
{
	local int i;
	if (Range > 600 && Emitters[0].UseCollision)
	{
		for (i=0;i<Emitters.length;i++)
			Emitters[i].UseCollision = false;
	}
	else if (!Emitters[0].UseCollision)
	{
		for (i=0;i<Emitters.length;i++)
			Emitters[i].UseCollision = true;
	}

}

event Tick(float DT)
{
	local int i;
//	local RangeVector OV;
	super.Tick(DT);

	Emitters[0].StartSpinRange.X.Max = float(Rotation.Yaw)/65536;
	Emitters[0].StartSpinRange.X.Min = Emitters[0].StartSpinRange.X.Max;
	Emitters[0].StartSpinRange.Y.Max = float(Rotation.Pitch)/65536 + 0.5;
	Emitters[0].StartSpinRange.Y.Min = Emitters[0].StartSpinRange.Y.Max;
	if (Owner == None)
		return;

//	if (Rotation != OldRotation)
//	{
//		OldRotation = Rotation;
		AlignVelocity();
//	}
	for(i=0;i<Emitters.length;i++)
	{
		if (i == 4)
			continue;
		Emitters[i].StartVelocityRange.X.Max += Owner.Velocity.X;
		Emitters[i].StartVelocityRange.X.Min += Owner.Velocity.X;
		Emitters[i].StartVelocityRange.Y.Max += Owner.Velocity.Y;
		Emitters[i].StartVelocityRange.Y.Min += Owner.Velocity.Y;
		Emitters[i].StartVelocityRange.Z.Max += Owner.Velocity.Z;
		Emitters[i].StartVelocityRange.Z.Min += Owner.Velocity.Z;
	}

}

simulated function InitDGV()
{
	OldRotation = Rotation;
	super.InitDGV();
}
defaultproperties
{
	DisableDGV(4)=1
	bVerticalZ=False
	bYIsSpread=False
	Begin Object Class=SpriteEmitter Name=SpriteEmitter7
		UseMaxCollisions=True
		FadeOut=True
		FadeIn=True
		RespawnDeadParticles=False
		SpinParticles=True
		UseSizeScale=True
		UseRegularSizeScale=False
		UniformSize=True
		AutomaticInitialSpawning=False
		ExtentMultiplier=(X=0.000000,Y=0.000000,Z=0.000000)
		MaxCollisions=(Min=1.000000,Max=1.000000)
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(X=(Min=0.500000),Y=(Min=0.250000,Max=0.300000),Z=(Min=0.000000,Max=0.000000))
		FadeOutStartTime=0.270000
		FadeInEndTime=0.240000
		MaxParticles=2000
		AlphaRef=128
		SpinsPerSecondRange=(X=(Max=0.100000))
		StartSpinRange=(X=(Max=1.000000))
		SizeScale(0)=(RelativeSize=0.100000)
		SizeScale(1)=(RelativeTime=0.550000,RelativeSize=0.500000)
		SizeScale(2)=(RelativeTime=1.000000,RelativeSize=1.000000)
		StartSizeRange=(X=(Min=60.000000,Max=60.000000),Y=(Min=60.000000,Max=60.000000),Z=(Min=60.000000,Max=60.000000))
		InitialParticlesPerSecond=40.000000
		DrawStyle=PTDS_Brighten
		Texture=Texture'BW_Core_WeaponTex.DarkStar.Plasma-A'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.500000,Max=0.500000)
		StartVelocityRange=(X=(Min=1200.000000,Max=1200.000000))
	End Object
	Emitters(0)=SpriteEmitter'BWBP_SWC_Pro.A500EFlameSpray.SpriteEmitter7'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter10
		UseDirectionAs=PTDU_Up
		UseMaxCollisions=True
		FadeOut=True
		FadeIn=True
		RespawnDeadParticles=False
		UseSizeScale=True
		UseRegularSizeScale=False
		AutomaticInitialSpawning=False
		ExtentMultiplier=(X=0.000000,Y=0.000000,Z=0.000000)
		MaxCollisions=(Min=1.000000,Max=1.000000)
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=1.000000,Color=(B=255,G=255,R=255,A=255))
		ColorMultiplierRange=(Y=(Min=0.200000,Max=0.600000),Z=(Min=0.000000,Max=0.000000))
		FadeOutStartTime=0.168000
		FadeInEndTime=0.056000
		MaxParticles=4000
		AddLocationFromOtherEmitter=3
		SizeScale(0)=(RelativeSize=0.300000)
		SizeScale(1)=(RelativeTime=0.170000,RelativeSize=0.800000)
		SizeScale(2)=(RelativeTime=1.000000,RelativeSize=1.000000)
		StartSizeRange=(X=(Min=1.000000,Max=1.500000),Y=(Min=50.000000,Max=50.000000),Z=(Min=50.000000,Max=50.000000))
		InitialParticlesPerSecond=80.000000
		Texture=Texture'BW_Core_WeaponTex.Particles.Smoke4'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.400000,Max=0.400000)
		AddVelocityFromOtherEmitter=3
		AddVelocityMultiplierRange=(X=(Min=0.100000,Max=0.100000),Y=(Min=0.100000,Max=0.100000),Z=(Min=0.100000,Max=0.100000))
	End Object
	Emitters(1)=SpriteEmitter'BWBP_SWC_Pro.A500EFlameSpray.SpriteEmitter10'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter0
		UseDirectionAs=PTDU_Up
		UseMaxCollisions=True
		UseColorScale=True
		FadeIn=True
		RespawnDeadParticles=False
		UseSizeScale=True
		UseRegularSizeScale=False
		AutomaticInitialSpawning=False
		ExtentMultiplier=(X=0.000000,Y=0.000000,Z=0.000000)
		MaxCollisions=(Min=1.000000,Max=1.000000)
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=0.121429,Color=(R=255,A=255))
		ColorScale(2)=(RelativeTime=0.257143,Color=(R=255,A=255))
		ColorScale(3)=(RelativeTime=1.000000,Color=(A=255))
		Opacity=0.540000
		FadeOutStartTime=0.500000
		FadeInEndTime=0.300000
		MaxParticles=1400
		SizeScale(0)=(RelativeSize=0.200000)
		SizeScale(1)=(RelativeTime=0.500000,RelativeSize=0.110000)
		SizeScale(2)=(RelativeTime=1.000000,RelativeSize=1.000000)
		StartSizeRange=(X=(Min=15.000000,Max=40.000000),Y=(Min=120.000000,Max=150.000000),Z=(Min=120.000000,Max=150.000000))
		InitialParticlesPerSecond=28.000000
		Texture=Texture'BW_Core_WeaponTex.DarkStar.Plasma-A'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.500000,Max=0.500000)
		StartVelocityRange=(X=(Min=1120.000000,Max=1250.000000))
	End Object
	Emitters(2)=SpriteEmitter'BWBP_SWC_Pro.A500EFlameSpray.SpriteEmitter0'
	Begin Object Class=SpriteEmitter Name=SpriteEmitter1
		UseDirectionAs=PTDU_Up
		UseMaxCollisions=True
		UseColorScale=True
		FadeIn=True
		RespawnDeadParticles=False
		UseSizeScale=True
		UseRegularSizeScale=False
		AutomaticInitialSpawning=False
		ExtentMultiplier=(X=0.000000,Y=0.000000,Z=0.000000)
		MaxCollisions=(Min=1.000000,Max=1.000000)
		ColorScale(0)=(Color=(B=255,G=255,R=255,A=255))
		ColorScale(1)=(RelativeTime=0.121429,Color=(G=176,R=255,A=255))
		ColorScale(2)=(RelativeTime=0.275000,Color=(G=160,R=192,A=255))
		ColorScale(3)=(RelativeTime=1.000000,Color=(A=255))
		FadeOutStartTime=0.500000
		FadeInEndTime=0.180000
		MaxParticles=600
		AlphaRef=96
		SizeScale(0)=(RelativeSize=0.200000)
		SizeScale(1)=(RelativeTime=0.500000,RelativeSize=0.800000)
		SizeScale(2)=(RelativeTime=1.000000,RelativeSize=1.000000)
		StartSizeRange=(X=(Min=15.000000,Max=40.000000),Y=(Min=200.000000,Max=200.000000),Z=(Min=200.000000,Max=200.000000))
		InitialParticlesPerSecond=12.000000
		Texture=Texture'BW_Core_WeaponTex.DarkStar.Plasma-A-AlphaAdd'
		SecondsBeforeInactive=0.000000
		LifetimeRange=(Min=0.500000,Max=0.500000)
		StartVelocityRange=(X=(Min=1120.000000,Max=1250.000000))
	End Object
	Emitters(3)=SpriteEmitter'BWBP_SWC_Pro.A500EFlameSpray.SpriteEmitter1'
	AutoDestroy=True
	bHardAttach=True
}
