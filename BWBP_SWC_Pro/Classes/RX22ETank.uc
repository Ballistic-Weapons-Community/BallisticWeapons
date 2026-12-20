// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=37edcbca6610
//=============================================================================
// RX22ATank.
//
// A vulnerable gas tank carried on the backs on RX22A operators. This can be
// made to leak and ignite sending the user flying before it explodes. A big
// disadvantage to using the flamer...
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class RX22ETank extends RX22ATank;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithWar_Tex.utx
var Emitter TankFlame;
var bool bDisableJetpackSpecial;

replication
{
	reliable if (Role == ROLE_Authority && bNetDirty)
		TankFlame, KillFlame, StartFlame, TankGoneOff, bDisableJetpackSpecial;
}

function GoRogue()
{
    local RX22ERogueTank Tank;
	if (DeathStage < 12)
		Tank = Spawn(class'RX22ERogueTank',,, Location);
		//log(Tank);
	if (Tank != None)
	{
		Tank.Instigator = Instigator;
		Tank.InitRogue(DeathStage);
	}
	GotoState('');
	Destroy();
}


simulated function bool TankGoneOff() { return IsInState('JetPack') || IsInState('RocketPack'); }

simulated state JetPack
{
	simulated event Tick (float DT)
	{
		Global.Tick(DT);

		if (TankFlame != None && level.NetMode == NM_Client && Owner == None)
		{
			TankFlame.SetLocation(Location-vect(0,0,16));
			TankFlame.SetRotation( rotator(LeakDir >> Rotation) );
		}
	}
	event Timer()
	{
		Weapon.ConsumeAmmo(0,10);
		if (!Weapon.HasAmmo())
		{
			Weapon.PickupClass = None;
			Weapon.DropFrom(Weapon.Location);
			SetTimer(0,false);
			GotoState('');
			Destroy();
		}
	}
Begin:
	bDisableJetpackSpecial = true;
	AmbientSound = Sound'BW_Core_WeaponSound.RX22A.RX22A-FuelLoop';
	if (level.NetMode != NM_DedicatedServer)
	{
		class'IM_Bullet'.static.StartSpawn(LeakLoc, LeakDir, 3, Instigator);
		TankFlame = spawn(class'RX22A_TankLeak',self,, LeakLoc, rotator(LeakDir));
		if (Owner != None)
			TankFlame.SetBase(Owner);
	}
	SetTimer(0.1, true);
	DeathStage = 1;
	if (Owner != None)
		AddVelocity(vect(0,0,400) + (LeakDir >> Owner.Rotation) * 300);
	Sleep(0.5);
	DeathStage = 2;
	if (Owner != None)
		AddVelocity((LeakDir >> Owner.Rotation) * 400 + VRand() * 400);
	Sleep(0.5);
	DeathStage = 3;
	if (Owner != None)
		AddVelocity(vect(0,0,400) + (LeakDir >> Owner.Rotation) * 400 + VRand() * 400);
	Sleep(0.5);
	DeathStage = 4;
	if (Owner != None)
		AddVelocity((LeakDir >> Owner.Rotation) * 400 + VRand() * 400);
	Sleep(0.5);
	DeathStage = 5;
	if (TankFlame != None)
		TankFlame.Destroy();
	GotoState('RocketPack');
}

simulated state RocketPack
{
	simulated event Tick (float DT)
	{
		Global.Tick(DT);
		if (Owner != None && Pawn(Owner) != None)
			Pawn(Owner).AddVelocity(vect(0,0,1400) * DT);
		if (TankFlame != None)
		{
			if (level.NetMode == NM_Client && Owner != None)
				TankFlame.SetLocation(owner.location-vect(0,0,16)-vector(owner.rotation)*20);
			else
				TankFlame.SetLocation(Location-vect(0,0,16));
			TankFlame.SetRotation( TankFlame.Rotation + (rotator( -(ThrustDir + vect(0,0,1400)) ) - TankFlame.Rotation) * DT*2 );
		}
	}
	event Timer()
	{
		if (Weapon != None)
		{
			Weapon.ConsumeAmmo(0,12);
			if (!Weapon.HasAmmo())
			{
				Weapon.PickupClass = None;
				Weapon.DropFrom(Weapon.Location);
				SetTimer(0,false);
				GotoState('');
				Destroy();
			}
		}
	}
Begin:
	bDisableJetpackSpecial = true;
	if (Owner != None)
		owner.PlaySound(sound'BW_Core_WeaponSound.RX22A.RX22A-PackIgnite', Slot_Interact, 0.8, , 128);
	else
		PlaySound(sound'BW_Core_WeaponSound.RX22A.RX22A-PackIgnite', Slot_Interact, 0.8, , 128);
//	AmbientSound = Sound'BW_Core_WeaponSound.RX22A.RX22A-FireLoop';
	AmbientSound = Sound'BW_Core_WeaponSound.RX22A.RX22A-PackBurn';
	SoundVolume = 255;
	SoundRadius = 64;

	if (TankFlame != None)
		KillFlame();//TankFlame.Destroy();
	if (level.NetMode != NM_DedicatedServer)
	{
		TankFlame = spawn(class'RX22APackTrail',None,, location-vect(0,0,26), rot(-16384,0,0));
		class'BallisticEmitter'.static.ScaleEmitter(TankFlame, 0.5);
	}
	SetTimer(0.1, true);

	DeathStage = 6;
	ThrustDir = vect(0,0,1200);
	AddVelocity(ThrustDir);
	Sleep(0.5); //0.5

	DeathStage = 7;
	ThrustDir = VRand() * 400;
	AddVelocity(ThrustDir);
	Sleep(0.5);	//1.0

	DeathStage = 8;
	ThrustDir = VRand() * 400;
	AddVelocity(ThrustDir);
	Sleep(0.5);	//1.5

	DeathStage = 9;
	ThrustDir = VRand() * 400;
	AddVelocity(ThrustDir);
	Sleep(0.5);	//2.0

	DeathStage = 10;
	ThrustDir = VRand() * 400;
	AddVelocity(ThrustDir);
	Sleep(0.5);	//2.5

	DeathStage = 11;
	ThrustDir = VRand() * 400;
	AddVelocity(ThrustDir);
	Sleep(0.5);	//3.0

	DeathStage = 12;
	if (level.NetMode != NM_DedicatedServer)
	{
		if (Owner != None)
			class'IM_GasTankExplode'.static.StartSpawn(owner.Location-vector(owner.rotation)*20, vect(0,0,1), 0, level.GetLocalPlayerController());
		else
			class'IM_GasTankExplode'.static.StartSpawn(Location, vect(0,0,1), 0, level.GetLocalPlayerController());
	}
	if (TankFlame != None)
		TankFlame.Kill();
	Sleep(0.1);

	if (Role == ROLE_Authority)
	{
		if (Owner!=None)
			HurtRadius(300, 512, class'DTRX22ETankExplode', 5000, Owner.location);
		else
			HurtRadius(300, 512, class'DTRX22ETankExplode', 5000, location);
		if (Weapon != None)
		{
			Weapon.PickupClass = None;
			Weapon.DropFrom(Weapon.Location);
		}
	}
	bHidden=true;
	Sleep(0.3);	//3.3

	Destroy();
	GotoState('');
}

//For the special function of the RX22E
simulated state RocketPackSpecial
{
	simulated event Tick (float DT)
	{
		Global.Tick(DT);
		if (Owner != None && Pawn(Owner) != None)
			Pawn(Owner).AddVelocity(vect(0,0,1400) * DT);
		if (TankFlame != None)
		{
			if (level.NetMode == NM_Client && Owner != None)
				TankFlame.SetLocation(owner.location-vect(0,0,16)-vector(owner.rotation)*20);
			else
				TankFlame.SetLocation(Location-vect(0,0,16));
			TankFlame.SetRotation( TankFlame.Rotation + (rotator( -(ThrustDir + vect(0,0,1400)) ) - TankFlame.Rotation) * DT*2 );
		}
	}
	event Timer()
	{
		if (Weapon != None)
		{
			Weapon.ConsumeAmmo(0,1);//0,12
			if (!Weapon.HasAmmo())
			{
				Weapon.PickupClass = None;
				Weapon.DropFrom(Weapon.Location);
				SetTimer(0,false);
				GotoState('');
				Destroy();
			}
		}
	}
Begin:
	//log("At start of rocketpackspecial");
	if (Owner != None)
		owner.PlaySound(sound'BW_Core_WeaponSound.RX22A.RX22A-PackIgnite', Slot_Interact, 0.8, , 128);
	else
		PlaySound(sound'BW_Core_WeaponSound.RX22A.RX22A-PackIgnite', Slot_Interact, 0.8, , 128);
//	AmbientSound = Sound'BW_Core_WeaponSound.RX22A.RX22A-FireLoop';
	AmbientSound = Sound'BW_Core_WeaponSound.RX22A.RX22A-PackBurn';
	SoundVolume = 255;
	SoundRadius = 64;

	if (TankFlame != None)
		KillFlame();//TankFlame.Destroy();
	if (level.NetMode != NM_DedicatedServer)
	{
		//TankFlame = spawn(class'RX22APackTrail',None,, location-vect(0,0,26), rot(-16384,0,0));
		//class'BallisticEmitter'.static.ScaleEmitter(TankFlame, 0.5);
		StartFlame();
	}
	SetTimer(0.1, true);

	DeathStage = 6;
	ThrustDir = vect(0,0,1200);
	AddVelocity(ThrustDir);
	Sleep(0.5); //0.5

	DeathStage = 7;
	ThrustDir = VRand() * 400;
	AddVelocity(ThrustDir);
	Sleep(0.5);	//1.0

	DeathStage = 8;
	ThrustDir = VRand() * 400;
	AddVelocity(ThrustDir);
	Sleep(0.5);	//1.5

	DeathStage = 9;
	ThrustDir = VRand() * 400;
	AddVelocity(ThrustDir);
	Sleep(0.5);	//2.0

	DeathStage = 10;
	ThrustDir = VRand() * 400;
	AddVelocity(ThrustDir);
	Sleep(0.5);	//2.5

	DeathStage = 11;
	ThrustDir = VRand() * 400;
	AddVelocity(ThrustDir);
	Sleep(0.5);	//3.0

	DeathStage = 12;
	if (level.NetMode != NM_DedicatedServer)
	{
		if (Owner != None)
			class'IM_GasTankExplode'.static.StartSpawn(owner.Location-vector(owner.rotation)*20, vect(0,0,1), 0, level.GetLocalPlayerController());
		else
			class'IM_GasTankExplode'.static.StartSpawn(Location, vect(0,0,1), 0, level.GetLocalPlayerController());
	}
	if (TankFlame != None)
		KillFlame(); //TankFlame.Kill();
	Sleep(0.1);
	if (Role == ROLE_Authority)
	{
		if (Owner!=None)
		{
			HurtRadius(300, 512, class'DTRX22ETankExplode', 5000, Owner.location);
			//class'IM_GasTankExplode'.static.StartSpawn(owner.Location-vector(owner.rotation)*20, vect(0,0,1), 0, level.GetLocalPlayerController());
		}
		else
		{
			HurtRadius(300, 512, class'DTRX22ETankExplode', 5000, location);
			//class'IM_GasTankExplode'.static.StartSpawn(Location, vect(0,0,1), 0, level.GetLocalPlayerController());
		}
		if (Weapon != None)
		{
			Weapon.PickupClass = None;
			Weapon.DropFrom(Weapon.Location);
		}
	}
	//bHidden=true;
	Sleep(0.3);	//3.3

	Destroy();
	GotoState('');
}

simulated function KillFlame()
{
	//log("In killflame");
	if (TankFlame != None)
		TankFlame.Kill();

}

simulated function StartFlame()
{
	TankFlame = spawn(class'RX22APackTrail',None,, location-vect(0,0,26), rot(-16384,0,0));
	class'BallisticEmitter'.static.ScaleEmitter(TankFlame, 0.5);
}

simulated event Destroyed()
{
	if (TankFlame != None)
		KillFlame();//TankFlame.Kill();
	if (Owner != None && Owner.bForceSkelUpdate)
		Owner.bForceSkelUpdate = false;
	super(Actor).Destroyed();
}
defaultproperties
{
	Health=55
	Skins(0)=Texture'BWBP_SkrithWar_Tex.Main.RX22ETank'
}
