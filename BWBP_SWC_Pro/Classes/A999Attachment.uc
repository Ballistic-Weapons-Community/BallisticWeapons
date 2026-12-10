// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=63f3b9aabb72
//=============================================================================
// A909Attachment.
//
// 3rd person weapon attachment for A909 Skrith Blades
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A999Attachment extends BallisticMeleeAttachment;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
var Actor LeftOne;
var Emitter		TazerEffect;

var   byte					TazerHitCount;
var   vector				TazerHitLocation;
var bool		bTazerOn, bTazerOnOld;


replication
{
	reliable if ( Role==ROLE_Authority )
		bTazerOn;
	unreliable if (bNetDirty && Role==Role_Authority)
		TazerHitLocation, TazerHitCount;
}


simulated function PostNetBeginPlay()
{
	Super.PostNetBeginPlay();

	if (Instigator != None)
	{
		LeftOne = Spawn(class'A999LeftBlades');
		Instigator.AttachToBone(LeftOne,'lfarm');
	}
}

simulated function Destroyed()
{
	if (LeftOne != None)
		LeftOne.Destroy();

	super.Destroyed();
}

simulated event PostNetReceive()
{
	super.PostNetReceive();
	if (level.NetMode != NM_Client)
		return;
	if (TazerHitCount != default.TazerHitCount)		
	{	
		default.TazerHitCount = TazerHitCount;
		TazerHitEffects();
	}
}


function TazerHitActor(vector HitLocation)
{
	TazerHitLocation = HitLocation;
	TazerHitCount++;

	NetUpdateTime = Level.TimeSeconds - 1;
	if (level.NetMode != NM_DedicatedServer)
		TazerHitEffects();
//		class'IM_JunkTazerHit'.static.StartSpawn(HitLocation, HitNormal, 0, instigator);
}

simulated function TazerHitEffects()
{
	class'IM_MRS138TazerHit'.static.StartSpawn(TazerHitLocation, Normal(TazerHitLocation - Instigator.Location+Instigator.EyePosition()), 0, instigator);
}


// Do trace to find impact info and then spawn the effect

simulated function GenerateModeInfo()
{
	super.GenerateModeInfo();
	ModeInfos[1].ImpactManager = class'IM_MRS138TazerHit';
	ModeInfos[1].bTracer = false;
}

defaultproperties
{
	ImpactManager=Class'BallisticProV55.IM_A909Blade'
	BrassMode=MU_None
	InstantMode=MU_Both
	FlashMode=MU_None
	LightMode=MU_None
	bHeavy=True
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.A999-3rd'
	DrawScale=0.150000
	WeaponClass=Class'A999SkrithBlades'
}
