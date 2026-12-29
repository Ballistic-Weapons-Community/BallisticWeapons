// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=df39f3a3ca3f
//=============================================================================
// A52ERolled.
//
// Rolled underhand A52E
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A52ERolled extends A52EThrown;

simulated event PostBeginPlay ()
{
	local Rotator R;

	Super.PostBeginPlay();

	R = Rotation;
	R.Roll = 16384;
	SetRotation(R);
}
defaultproperties
{

}
