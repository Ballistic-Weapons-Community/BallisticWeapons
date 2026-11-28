// ====================================================================
//  GunGameConfig
//
// Holds specific shared configuration settings for GunGame,
// in GunGameBW.ini. The weapon list is made in the game options' Weapon List menu (GunGameWeaponMenu).
// ====================================================================
class GunGameConfig extends Object
	abstract
	DependsOn(BC_GameStyle)
	config(GunGameBW);

var config array<string>			WeaponList;			// The level order (GunGameBW.ini) as class names, written in full by the Weapon List menu; can be copied to a server or edited by hand. Empty: the stock list
var array< class<Weapon> >			StockWeaponList;	// The level order GunGame comes with. The first weapon is the standard weapon

const MIN_WEAPONS = 2;
const MAX_WEAPONS = 255;	// GunGameGRI.HighestLevel is a byte

// A list entry as written by the menu (Pkg.Class) or by the engine for a class (Class'Pkg.Class')
static function class<Weapon> LoadWeaponClass(string Name)
{
	if (Left(Name, 6) ~= "Class'" && Right(Name, 1) == "'")
		Name = Mid(Name, 6, Len(Name) - 7);
	if (Name == "")
		return None;
	return class<Weapon>(DynamicLoadObject(Name, class'Class', true));
}

// The level order a game plays: the host's own list when it has enough weapons that load, else the stock list
static function GetWeaponList(out array< class<Weapon> > List)
{
	local int i;
	local class<Weapon> W;

	List.Length = 0;

	// Kept as names and loaded here: as a config list of classes, a weapon whose package was not already in memory came in
	// as None, so a fresh server left out every level that was not a stock GunGame weapon (hand grenades, knives...)
	for (i = 0; i < default.WeaponList.Length && List.Length < MAX_WEAPONS; i++)
	{
		W = LoadWeaponClass(default.WeaponList[i]);
		if (W != None)
			List[List.Length] = W;
		else if (default.WeaponList[i] != "")
			Log("GunGameConfig: weapon "$default.WeaponList[i]$" does not load, left out of the list");
	}

	if (List.Length >= MIN_WEAPONS)
		return;

	if (default.WeaponList.Length > 0)
		Log("GunGameConfig: the custom weapon list has "$List.Length$" weapons that load, using the stock list");

	List.Length = 0;
	for (i = 0; i < default.StockWeaponList.Length; i++)
		if (default.StockWeaponList[i] != None && List.Length < MAX_WEAPONS)
			List[List.Length] = default.StockWeaponList[i];
}

// GunGame's Game Style option. GunGame does not allow the style mutators, so the style is set the way they set it:
// before the Ballistic mutator spawns, which reads it to fill the BallisticReplicationInfo. Not saved to System.ini
static function ApplyGameStyle(byte Style)
{
	switch (Style)
	{
		case 1:		class'BallisticGameStyles'.default.CurrentStyle = GS_Classic;	break;
		case 2:		class'BallisticGameStyles'.default.CurrentStyle = GS_Realism;	break;
		case 3:		class'BallisticGameStyles'.default.CurrentStyle = GS_Tactical;	break;
		default:	class'BallisticGameStyles'.default.CurrentStyle = GS_Pro;		break;
	}
}

// Health and shield are the game style's: players spawn with its Starting Health and Starting Shield, set by the
// Ballistic mutator like in every Ballistic game. Cure Award and the health regeneration heal back up to that
// Starting Health (never past the style's Max Health), Cure Award's leftover goes to shield up to the Starting
// Shield. Read once the Ballistic mutator has spawned: it fills these from the style.
static function int StyleHealthCap()
{
	return Min(class'BallisticReplicationInfo'.default.StartingHealth, class'BallisticReplicationInfo'.default.PlayerHealthMax);
}

static function int StyleShieldCap()
{
	return class'BallisticReplicationInfo'.default.StartingShield;
}

// GunGame's kill reward: Amount health up to the style's health cap, what is left over as shield up to its
// shield cap. A killer in a vehicle gets it as its driver, as with Ballistic's own kill rewards
static function GiveCureAward(Controller Killer, int Amount)
{
	local Pawn P;
	local int Cap, Overflow;

	if (Amount <= 0 || Killer == None)
		return;

	P = Killer.Pawn;
	if (Vehicle(P) != None)
		P = Vehicle(P).Driver;
	if (P == None || P.bDeleteMe || P.Health <= 0)
		return;

	Cap = StyleHealthCap();
	Overflow = Max(Amount - Max(Cap - P.Health, 0), 0);
	P.GiveHealth(Amount, Cap);

	Cap = StyleShieldCap();
	if (Overflow > 0 && P.ShieldStrength < Cap)
		P.AddShieldStrength(Min(Overflow, Cap - int(P.ShieldStrength)));
}

// Health comes back in GunGame whatever the style: Pro has no health regeneration of its own and heals on kills
// instead, a kill reward GunGame takes back (Cure Award is its only one). Called after the Ballistic mutator,
// which may have added the regeneration mutator for the style already. Regenerates up to the style's health cap,
// as far as Cure Award heals. Its kill bonus (Rules_Regen) is taken back like the other kill rewards.
static function StartHealthRegen(GameInfo Game)
{
	local Mutator M;
	local Mut_Regeneration Regen;

	for (M = Game.BaseMutator; M != None && Regen == None; M = M.NextMutator)
		Regen = Mut_Regeneration(M);

	if (Regen == None)
	{
		Game.AddMutator("BallisticProV55.Mut_Regeneration", false);
		for (M = Game.BaseMutator; M != None && Regen == None; M = M.NextMutator)
			Regen = Mut_Regeneration(M);
	}

	if (Regen == None)
	{
		Log("GunGameConfig: could not add the health regeneration");
		return;
	}

	// this mutator's own settings only: not the saved ones, not other game types
	Regen.HealthCap = StyleHealthCap();
	if (!Regen.bUseRegen)
	{
		Regen.bUseRegen = true;
		Regen.SetTimer(Regen.RegenRate, true);
	}
}

static function int MinWeapons()
{
	return MIN_WEAPONS;
}

static function int MaxWeapons()
{
	return MAX_WEAPONS;
}

static function string GameStyleOptions()
{
	return "0;Pro;1;Classic;2;Realism;3;Tactical";
}

defaultproperties
{
	StockWeaponList(0)=Class'BallisticProV55.EKS43Katana'	//standard weapon

	// ordnance
	StockWeaponList(1)=Class'BallisticProV55.MACWeapon'
	StockWeaponList(2)=Class'BWBP_SKC_Pro.FLASHLauncher'
	StockWeaponList(3)=Class'BWBP_SKC_Pro.PUMARepeater'	
	StockWeaponList(4)=Class'BWBP_SKC_Pro.MGLauncher'
	StockWeaponList(5)=Class'BallisticProV55.G5Bazooka'
	StockWeaponList(6)=Class'BWBP_SKC_Pro.PugAssaultCannon'	
	StockWeaponList(7)=Class'BallisticProV55.MRocketLauncher'
	StockWeaponList(8)=Class'BWBP_SKC_Pro.ThumperGrenadeLauncher'	
	StockWeaponList(9)=Class'BallisticProV55.RX22AFlamer'
	StockWeaponList(10)=Class'BWBP_SKC_Pro.BulldogAssaultCannon'
	StockWeaponList(11)=Class'BWBP_SKC_Pro.LAWlauncher'	
	StockWeaponList(12)=Class'BWBP_OP_Pro.AkeronLauncher'
	StockWeaponList(13)=Class'BWBP_SKC_Pro.SMATLauncher'	
	StockWeaponList(14)=Class'BWBP_SKC_Pro.LonghornLauncher'
	StockWeaponList(15)=Class'BWBP_JCF_Pro.RGPXBazooka'

	// machinegun
	StockWeaponList(16)=Class'BWBP_SKC_Pro.FG50MachineGun'
	StockWeaponList(17)=Class'BallisticProV55.XMV850Minigun'
	StockWeaponList(18)=Class'BallisticProV55.M925Machinegun'
	StockWeaponList(19)=Class'BWBP_OP_Pro.M575Machinegun'
	StockWeaponList(20)=Class'BWBP_OP_Pro.Z250Minigun'
	StockWeaponList(21)=Class'BWBP_SWC_Pro.BRINKAssaultRifle'	
	StockWeaponList(22)=Class'BWBP_SKC_Pro.MG36Machinegun'		
	StockWeaponList(23)=Class'BWBP_OP_Pro.CX85AssaultWeapon'
	StockWeaponList(24)=Class'BWBP_OP_Pro.MX32Weapon'
	StockWeaponList(25)=Class'BWBP_SWC_Pro.A800SkrithMinigun'	
	StockWeaponList(26)=Class'BallisticProV55.M353Machinegun'
	StockWeaponList(27)=Class'BWBP_SKC_Pro.AR23HeavyRifle'	

	// sniper
	StockWeaponList(28)=Class'BallisticProV55.M75Railgun'
	StockWeaponList(29)=Class'BWBP_SKC_Pro.M2020GaussDMR'
	StockWeaponList(30)=Class'BWBP_SKC_Pro.AS50Rifle'
	StockWeaponList(31)=Class'BWBP_SKC_Pro.X82Rifle'
	StockWeaponList(32)=Class'BWBP_SKC_Pro.VSKTranqRifle'	
	StockWeaponList(33)=Class'BallisticProV55.SRS900Rifle'
	StockWeaponList(34)=Class'BWBP_JCF_Pro.M99Rifle'	
	StockWeaponList(35)=Class'BWBP_OP_Pro.R9A1RangerRifle'
	StockWeaponList(36)=Class'BWBP_OP_Pro.LightningRifle'	
	StockWeaponList(37)=Class'BallisticProV55.MarlinRifle'
	StockWeaponList(38)=Class'BallisticProV55.R78Rifle'
	StockWeaponList(39)=Class'BWBP_OP_Pro.KF8XCrossbow'

	// rifle
	StockWeaponList(40)=Class'BWBP_SKC_Pro.MARSAssaultRifle'
	StockWeaponList(41)=Class'BWBP_SKC_Pro.G51Carbine'
	StockWeaponList(42)=Class'BWBP_JCF_Pro.M7A3AssaultRifle'	
	StockWeaponList(43)=Class'BallisticProV55.M50AssaultRifle'
	StockWeaponList(44)=Class'BWBP_SKC_Pro.SRXRifle'
	StockWeaponList(45)=Class'BallisticProV55.M46AssaultRifle'
	StockWeaponList(46)=Class'BWBP_SKC_Pro.LK05Carbine'
	StockWeaponList(47)=Class'BWBP_SKC_Pro.AK490BattleRifle'
	StockWeaponList(48)=Class'BWBP_OP_Pro.CX61AssaultRifle'
	StockWeaponList(49)=Class'BWBP_SKC_Pro.CYLOUAW'
	StockWeaponList(50)=Class'BWBP_SKC_Pro.AK91ChargeRifle'	
	StockWeaponList(51)=Class'BallisticProV55.SARAssaultRifle'

	// energy
	StockWeaponList(52)=Class'BallisticProV55.HVCMk9LightningGun'
	StockWeaponList(53)=Class'BallisticProV55.E23PlasmaRifle'
	StockWeaponList(54)=Class'BWBP_SKC_Pro.Supercharger_AssaultWeapon'
	StockWeaponList(55)=Class'BWBP_OP_Pro.ProtonStreamer'
	StockWeaponList(56)=Class'BallisticProV55.A73SkrithRifle'
	StockWeaponList(57)=Class'BWBP_SKC_Pro.HMCBeamCannon'
	StockWeaponList(58)=Class'BWBP_SKC_Pro.LS14Carbine'
	StockWeaponList(59)=Class'BWBP_SKC_Pro.XM20Carbine'
	StockWeaponList(60)=Class'BWBP_SKC_Pro.HVPCMk66PlasmaCannon'
	StockWeaponList(61)=Class'BWBP_SKC_Pro.AY90SkrithBoltcaster'	
	StockWeaponList(62)=Class'BallisticProV55.RSDarkStar'
	StockWeaponList(63)=Class'BallisticProV55.RSNovaStaff'
	StockWeaponList(64)=Class'BWBP_OP_Pro.XOXOStaff'
	StockWeaponList(65)=Class'BWBP_OP_Pro.Raygun'
	StockWeaponList(66)=Class'BWBP_SKC_Pro.A49SkrithBlaster'
	StockWeaponList(67)=Class'BWBP_SKC_Pro.HVPCMk5PlasmaCannon'

	// shotgun
	StockWeaponList(68)=Class'BallisticProV55.M290Shotgun'
	StockWeaponList(69)=Class'BWBP_SKC_Pro.SKASShotgun'
	StockWeaponList(70)=Class'BWBP_OP_Pro.RCS715Shotgun'
	StockWeaponList(71)=Class'BWBP_SKC_Pro.MK781Shotgun'
	StockWeaponList(72)=Class'BWBP_OP_Pro.FM13Shotgun'	
	StockWeaponList(73)=Class'BallisticProV55.M763Shotgun'
	StockWeaponList(74)=Class'BallisticProV55.MRS138Shotgun'
	StockWeaponList(75)=Class'BWBP_JCF_Pro.SPASShotgun'
	StockWeaponList(76)=Class'BWBP_SKC_Pro.CoachGun'
	StockWeaponList(77)=Class'BWBP_SKC_Pro.SK410Shotgun'
	StockWeaponList(78)=Class'BallisticProV55.A500Reptile'

	// smg
	StockWeaponList(79)=Class'BallisticProV55.XMK5SubMachinegun'
	StockWeaponList(80)=Class'BallisticProV55.XK2SubMachinegun'
	StockWeaponList(81)=Class'BWBP_SKC_Pro.MRDRMachinePistol'	
	StockWeaponList(82)=Class'BWBP_SKC_Pro.TyphonPDW'
	StockWeaponList(83)=Class'BallisticProV55.Fifty9MachinePistol'
	StockWeaponList(84)=Class'BWBP_OP_Pro.FC01SmartGun'	
	StockWeaponList(85)=Class'BWBP_SKC_Pro.PS9mPistol'	
	StockWeaponList(86)=Class'BallisticProV55.XRS10SubMachinegun'	
	StockWeaponList(87)=Class'BWBP_SWC_Pro.MDKSubMachinegun'
	StockWeaponList(88)=Class'BWBP_SKC_Pro.FMPMachinePistol'	
	StockWeaponList(89)=Class'BWBP_SKC_Pro.T9CNMachinePistol'		
	StockWeaponList(90)=Class'BallisticProV55.GRS9Pistol'
	StockWeaponList(91)=Class'BWBP_SKC_Pro.GRSXXPistol'	

	// handgun
	StockWeaponList(92)=Class'BallisticProV55.BOGPPistol'
	StockWeaponList(93)=Class'BallisticProV55.AM67Pistol'
	StockWeaponList(94)=Class'BallisticProV55.RS8Pistol'
	StockWeaponList(95)=Class'BWBP_OP_Pro.PD97Bloodhound'	
	StockWeaponList(96)=Class'BWBP_SKC_Pro.AH250Pistol'
	StockWeaponList(97)=Class'BWBP_SKC_Pro.SX45Pistol'
	StockWeaponList(98)=Class'BWBP_SKC_Pro.AH104Pistol'	
	StockWeaponList(99)=Class'BallisticProV55.D49Revolver'
	StockWeaponList(100)=Class'BallisticProV55.leMatRevolver'	
	StockWeaponList(101)=Class'BallisticProV55.M806Pistol'	
	StockWeaponList(102)=Class'BallisticProV55.MRT6Shotgun'
	StockWeaponList(103)=Class'BallisticProV55.A42SkrithPistol'
	StockWeaponList(104)=Class'BWBP_SKC_Pro.RS04Pistol'
	StockWeaponList(105)=Class'BallisticProV55.MD24Pistol'

	StockWeaponList(106)=Class'BWBP_OP_Pro.FlameSword' // the melee section just sucks
}