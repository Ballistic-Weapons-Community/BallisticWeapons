// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=f9bea355fe83
//=============================================================================
// A909Attachment.
//
// 3rd person weapon attachment for A909 Skrith Blades
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A906Attachment extends BallisticMeleeAttachment;

#exec OBJ LOAD FILE=BW_Core_WeaponAnim.ukx
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
var Actor LeftOne;

simulated function PostNetBeginPlay()
{
	Super.PostNetBeginPlay();

	if (Instigator != None)
	{
		LeftOne = Spawn(class'A906LeftBlades');
		Instigator.AttachToBone(LeftOne,'lfarm');
	}
}

simulated function Destroyed()
{
	if (LeftOne != None)
		LeftOne.Destroy();

	super.Destroyed();
}
defaultproperties
{
	ImpactManager=Class'BallisticProV55.IM_A909Blade'
	BrassMode=MU_None
	InstantMode=MU_Both
	FlashMode=MU_None
	LightMode=MU_None
	bHeavy=True
	Mesh=SkeletalMesh'BW_Core_WeaponAnim.A909Right_TPm'
	DrawScale=0.150000
	Skins(0)=Shader'BWBP_SkrithWar_Tex.Main.PoisonWristBladeShiny'
	Skins(1)=Shader'BWBP_SkrithWar_Tex.Main.PoisonWristBladeShiny'
}
