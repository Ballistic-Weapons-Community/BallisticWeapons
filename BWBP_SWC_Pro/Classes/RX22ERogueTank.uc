// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=9e23b543799e
//=============================================================================
// RX22ARogueTank.
//
// A damaged flamer tank that has become detached from its user.
// Flies around like a rocket until it explodes.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class RX22ERogueTank extends RX22ARogueTank;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
simulated state RocketPack
{
	simulated event Tick (float DT)
	{
		AddVelocity(vect(0,0,1400) * DT);
		if (Flame != None)
		{
			Flame.SetLocation(location-vect(0,0,16));
			Flame.SetRotation( Flame.Rotation + (rotator( -(ThrustDir + vect(0,0,1400)*DT) ) - Flame.Rotation) * DT*2 );
		}
	}
/*	event Timer()
	{
		Weapon.ConsumeAmmo(0,12);
		if (!Weapon.HasAmmo())
		{
			Item.PickupClass = None;
			Item.DropFrom(Item.Location);
			Destroy();
		}
	}
*/
Begin:
	AmbientSound = Sound'BW_Core_WeaponSound.RX22A.RX22A-PackBurn';
	SoundVolume = 255;
	SoundRadius = 64;

	if (level.NetMode != NM_DedicatedServer)
	{
		Flame = spawn(class'RX22APackTrail',self,, location-vect(0,0,32), rot(-16384,0,0));
		class'BallisticEmitter'.static.ScaleEmitter(Flame, 0.5);
	}
	SetTimer(0.1, true);

	if (DeathStage < 7){
		PlaySound(sound'BW_Core_WeaponSound.RX22A.RX22A-PackIgnite', Slot_Interact, 0.8, , 128);
		ThrustDir = vect(0,0,1200);
		AddVelocity(ThrustDir);
		Sleep(0.5); //0.5
	}
	if (DeathStage < 8){
		ThrustDir = VRand() * 400;
		AddVelocity(ThrustDir);
		Sleep(0.5);	//1.0
	}
	if (DeathStage < 9){
		ThrustDir = VRand() * 400;
		AddVelocity(ThrustDir);
		Sleep(0.5);	//1.5
	}
	if (DeathStage < 10){
		ThrustDir = VRand() * 400;
		AddVelocity(ThrustDir);
		Sleep(0.5);	//2.0
	}
	if (DeathStage < 11){
		ThrustDir = VRand() * 400;
		AddVelocity(ThrustDir);
		Sleep(0.5);	//2.5
	}
	if (DeathStage < 12){
		ThrustDir = VRand() * 400;
		AddVelocity(ThrustDir);
		Sleep(0.5);	//3.0
	}
	class'IM_GasTankExplode'.static.StartSpawn(Location, vect(0,0,1), 0, self);
	if (Flame != None)
		Flame.Kill();
	HurtRadius(300, 512, class'DTRX22ETankExplode', 5000, location);
	bHidden=true;
	Velocity=vect(0,0,0);
	if (Role == ROLE_Authority)
	{
		Sleep(1.0);
		Destroy();
	}
}
defaultproperties
{
	Skins(0)=Texture'BWBP_SkrithWar_Tex.Main.RX22ETank'
}
