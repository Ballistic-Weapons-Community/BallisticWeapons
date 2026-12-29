// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=33b77a7b8090
//=============================================================================
// Brass_Shotgun.
//
// A Shotgun shell casing
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class Brass_MiniThor extends BWBrass_Default;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
var Emitter Trail;

// Initialize velocity and spin
simulated function PostBeginPlay()
{
    Super.PostBeginPlay();

    if (level.DetailMode == DM_SuperHigh && class'BallisticMod'.default.EffectsDetailMode >= 2)
		Trail = Spawn(class'ShotgunBrassTrail',,, Location + vector(Rotation) * 19 * DrawScale);
	if (Trail != None)
	{
		class'BallisticEmitter'.static.ScaleEmitter(Trail, DrawScale);
		Trail.SetBase(self);
	}
}

simulated function Destroyed()
{
	if (Trail != None)
		Trail.Destroy();

	super.Destroyed();
}
defaultproperties
{
	HitSounds(0)=SoundGroup'BW_Core_WeaponSound.Brass.ShellConcrete'
	HitSounds(1)=SoundGroup'BW_Core_WeaponSound.Brass.ShellConcrete'
	HitSounds(2)=SoundGroup'BW_Core_WeaponSound.Brass.ShellConcrete'
	HitSounds(3)=SoundGroup'BW_Core_WeaponSound.Brass.ShellMetal'
	HitSounds(4)=SoundGroup'BW_Core_WeaponSound.Brass.ShellWood'
	HitSounds(5)=SoundGroup'BW_Core_WeaponSound.Brass.ShellWood'
	HitSounds(6)=SoundGroup'BW_Core_WeaponSound.Brass.ShellConcrete'
	HitSounds(7)=SoundGroup'BW_Core_WeaponSound.Brass.ShellConcrete'
	HitSounds(8)=SoundGroup'BW_Core_WeaponSound.Brass.ShellConcrete'
	HitSounds(9)=SoundGroup'BW_Core_WeaponSound.Brass.ShellConcrete'
	HitSounds(10)=SoundGroup'BW_Core_WeaponSound.Brass.ShellConcrete'
	StaticMesh=StaticMesh'BW_Core_WeaponStatic.Brass.EmptyPistolRound'
	DrawScale=0.250000
}
