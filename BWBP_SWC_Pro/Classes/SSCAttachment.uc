// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=b8fc79a027fa
//=============================================================================
// LightningAttachment.
//
// 3rd person weapon attachment for HVC-Mk9 Lightning Gun
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class SSCAttachment extends BallisticAttachment;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Anims.ukx
var SSCForceRing ForceRing3rd;


simulated function Destroyed()
{
    if (ForceRing3rd != None)
        ForceRing3rd.Destroy();

    Super.Destroyed();
}


simulated event ThirdPersonEffects()
{
    if ( Level.NetMode != NM_DedicatedServer /*&& FlashCount > 0*/ )
	{

            if (ForceRing3rd == None)
            {
                ForceRing3rd = Spawn(class'SSCForceRing');
                AttachToBone(ForceRing3rd, 'tip');
            }
	//log("In third person effects");
            ForceRing3rd.Fire();

    }	

    Super.ThirdPersonEffects();
}


simulated function SpawnTracer(byte Mode, Vector V)
{
	local TraceEmitter_SSCShockWave Tracer;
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
		Tracer = Spawn(class'TraceEmitter_SSCShockWave', self, , GetTipLocation(), Rotator(V - GetTipLocation()));
		Tracer.Initialize(Dist);
	}
}

simulated function UpdateFreeZap()
{
}
defaultproperties
{
	ImpactManager=Class'BallisticProV55.IM_Shell'
	FlashScale=2.000000
	TracerMode=MU_Both
	InstantMode=MU_Both
	FlashMode=MU_Both
	TracerClass=Class'BWBP_SWC_Pro.TraceEmitter_SSCShockwave'
	bHeavy=True
	Mesh=SkeletalMesh'BWBP_SkrithWar_Anims.SoundCannon3rd'
	DrawScale=0.150000
}
