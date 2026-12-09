// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=c0a70dca7e0b
//=============================================================================
// A512Attachment.
//
// 3rd person weapon attachment for the Fifty 9
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class A512Attachment extends HandgunAttachment;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Anims.ukx
var Actor GlowFX;


simulated event PostBeginPlay()
{
	super.PostBeginPlay();

    if (level.DetailMode == DM_SuperHigh && class'BallisticMod'.default.EffectsDetailMode >= 2 && (GlowFX == None || GlowFX.bDeleteMe))
		class'BUtil'.static.InitMuzzleFlash (GlowFX, class'A512AmbientFX', DrawScale, self, 'tip');
}


simulated event Destroyed()
{
	if (GlowFX != None)
		GlowFX.Destroy();
	super.Destroyed();
}

// Do trace to find impact info and then spawn the effect

simulated function GenerateModeInfo()
{
	super.GenerateModeInfo();
	ModeInfos[1].ImpactManager = class'IM_A73Knife';
	ModeInfos[1].bTracer = false;
}

defaultproperties
{
	MuzzleFlashClass=Class'BallisticProV55.A500FlashEmitter'
	ImpactManager=Class'BallisticProV55.IM_Bullet'
	FlashScale=0.400000
	BrassMode=MU_None
	TrackAnimMode=MU_Secondary
	WaterTracerMode=MU_None
	bRapidFire=True
	Mesh=SkeletalMesh'BWBP_SkrithWar_Anims.A512-3rd'
	DrawScale=0.080000
	InstantMode=MU_Both
}
