// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=27514e9ab986
//=============================================================================
// A73Attachment.
//
// 3rd person weapon attachment for A73 Skrith Rifle
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A600Attachment extends BallisticAttachment;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Anims.ukx
var Actor GlowFX;
var Vector		SpawnOffset;

simulated event PostBeginPlay()
{
	super.PostBeginPlay();
}


simulated event Destroyed()
{
	if (GlowFX != None)
		GlowFX.Destroy();
	super.Destroyed();
}



simulated function Vector GetTipLocation()
{
    local Vector X, Y, Z, Loc;

	if (Instigator.IsFirstPerson())
	{
		if (A600SkrithSniperRifle(Instigator.Weapon).bScopeView)
		{
			Instigator.Weapon.GetViewAxes(X,Y,Z);
			Loc = Instigator.Location + Instigator.EyePosition() + X*20 + Z*-10;
		}
		else
			Loc = Instigator.Weapon.GetBoneCoords('Muzzle').Origin + class'BUtil'.static.AlignedOffset(Instigator.GetViewRotation(), SpawnOffset);
	}
	else
		Loc = GetBoneCoords('tip').Origin;
	if (VSize(Loc - Instigator.Location) > 200)
		return Instigator.Location;
    return Loc;
}

simulated function SpawnTracer(byte Mode, Vector V)
{
	local TraceEmitter_A42Beam Tracer;
	local float Dist;
	if (Level.DetailMode < DM_High)
		return;
	if (TracerMode == MU_None || (TracerMode == MU_Secondary && Mode == 0) || (TracerMode == MU_Primary && Mode != 0))
		return;
	if (TracerClass == None)
		return;
	if (TracerChance < 1 && FRand() > TracerChance)
		return;
	if (VSize(V) < 2)
		V = Instigator.Location + Instigator.EyePosition() + V * 5000;
	Dist = VSize(V - GetTipLocation());
	if (Dist > 25)
	{
		Tracer = Spawn(class'TraceEmitter_A42Beam', self, , GetTipLocation(), Rotator(V - GetTipLocation()));
		Tracer.Initialize(Dist);
	}
}
//     TrackAnimMode=MU_Primary - used to play melee anims
defaultproperties
{
	MuzzleFlashClass=Class'BallisticProV55.A42FlashEmitter'
	ImpactManager=Class'BallisticProV55.IM_A42Projectile'
	FlashScale=0.100000
	BrassMode=MU_None
	FlashMode=MU_Both
	LightMode=MU_Both
	TracerClass=Class'BallisticProV55.TraceEmitter_A42Beam'
	Mesh=SkeletalMesh'BWBP_SkrithWar_Anims.A600-3rd'
	DrawScale=1.700000
}
