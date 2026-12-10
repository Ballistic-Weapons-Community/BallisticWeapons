//=============================================================================
// BC_WeaponTypeRules
//
// Which weapon types (BC_WeaponTypes masks) each weapon list and loadout slot
// takes: the check boxes over the lists in the Weapon Lists menu, used by
// FILL BY TYPE and when new guns join the lists by themselves. Server owners
// set them in the menu or in BallisticProV55.ini.
//
// Type bits: 1 Grenades, 2 Melee, 4 Sidearms, 8 SMGs, 16 Rifles, 32 Energy,
// 64 MGs, 128 Shotguns, 256 Ordnance, 512 Snipers, 1024 Super, 2048 Misc.
//
// The rules BW comes with are the Stock* functions, written to the ini the
// first time (bSet): ResetConfig can't bring back globalconfig values here.
//=============================================================================
class BC_WeaponTypeRules extends Object
	config(BallisticProV55)
	abstract;

var() globalconfig bool			bSet;				// the rules are in the ini
var() globalconfig int			LoadoutTypes[7];	// Loadout: Melee, Sidearm, Primary, Secondary, Grenade, Streak 1, Streak 2
var() globalconfig int			EvolutionTypes[5];	// Evolution: Melee, Sidearm, Primary, Secondary, Grenade
var() globalconfig int			ArenaTypes;
var() globalconfig int			ConflictTypes;
var() globalconfig int			GunGameTypes;
var() globalconfig array<int>	GunGameOrder;		// GunGame levels by type, first to last; types not here go last

//=============================================================================
// The rules BW comes with
//=============================================================================
// Melee: Melee. Sidearm: Sidearms, SMGs. Primary: Rifles to Snipers. Secondary: Primary's and Sidearms.
// Grenade: Grenades, Misc. Streaks: Super. A Super gun (G5, HVC...) is only Super.
static function int StockLoadout(int Slot)
{
	switch (Slot)
	{
		case 0:	return 2;
		case 1:	return 12;
		case 2:	return 1008;
		case 3:	return 1012;
		case 4:	return 2049;
		case 5:	return 1024;
		case 6:	return 1024;
	}
	return 0;
}

// Every type but Misc
static function int StockArena()		{ return 2047; }
static function int StockConflict()		{ return 2047; }
// Every type but Grenades and Misc
static function int StockGunGame()		{ return 2046; }

// Super, Ordnance, MGs, Rifles, Energy, Shotguns, Snipers, SMGs, Sidearms, Melee last
static function StockGunGameOrder(out array<int> Order)
{
	Order.Length = 10;
	Order[0] = 10;
	Order[1] = 8;
	Order[2] = 6;
	Order[3] = 4;
	Order[4] = 5;
	Order[5] = 7;
	Order[6] = 9;
	Order[7] = 3;
	Order[8] = 2;
	Order[9] = 1;
}

static function SetStock()
{
	local int i;
	local array<int> Order;

	for (i = 0; i < 7; i++)
		default.LoadoutTypes[i] = StockLoadout(i);
	for (i = 0; i < 5; i++)
		default.EvolutionTypes[i] = StockLoadout(i);
	default.ArenaTypes = StockArena();
	default.ConflictTypes = StockConflict();
	default.GunGameTypes = StockGunGame();
	StockGunGameOrder(Order);
	default.GunGameOrder = Order;
	default.bSet = true;
	StaticSaveConfig();
}

static function Check()
{
	if (!default.bSet)
		SetStock();
}

//=============================================================================
// The rules in use
//=============================================================================
static function int Loadout(int Slot)
{
	Check();
	if (Slot < 0 || Slot >= 7)
		return 0;
	return default.LoadoutTypes[Slot];
}

static function int Evolution(int Slot)
{
	Check();
	if (Slot < 0 || Slot >= 5)
		return 0;
	return default.EvolutionTypes[Slot];
}

static function int Arena()
{
	Check();
	return default.ArenaTypes;
}

static function int Conflict()
{
	Check();
	return default.ConflictTypes;
}

static function int GunGame(out array<int> Order)
{
	Check();
	Order = default.GunGameOrder;
	return default.GunGameTypes;
}
