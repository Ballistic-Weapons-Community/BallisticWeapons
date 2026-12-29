//=============================================================================
// StatBlock.
//
// Parent of every block in a gun's stats: layout, fire, shot, recoil, aim and
// camo. The block holds the Pro numbers. Under them come the lines that say
// what another game mode changes, everything else stays like Pro:
//
//	Damage=23
//	Recoil=150
//	Realism(0)="Damage=45 Recoil=600"
//
// - Put a space between two stats and no spaces around the =.
// - Text goes in single quotes: WeaponName='M50A1 Assault Rifle'
// - Classes, sounds and textures need their package:
//   MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter_C'
// - In a stat with brackets you only write the parts that change, but a list
//   (curve points, weapon modes, gun augments) has to be written in full.
//
// Tools/CompileCheck.ps1 finds typos in these lines, the compiler doesn't.
//=============================================================================
class StatBlock extends Object
    abstract
    DependsOn(BC_GameStyle);

var() array<string>		Classic;		// What this block changes in Classic
var() array<string>		Realism;		// What this block changes in Realism
var() array<string>		Tactical;		// What this block changes in Tactical
var() bool				bDisabled;		// This mode doesn't have the block. For a Classic only layout: bDisabled=True, Classic(0)="bDisabled=False"

var transient array<string>	ProStats;	// What the lines wrote over, to go back to Pro
var transient int		LiveMode;		// 1 + the mode the block has the numbers of. 0: not used yet
var transient bool		bChecking;		// Set on the class by CheckStatsCommandlet
var transient int		NumBad;

// Puts in the numbers of a game mode (BC_GameStyle.EGameStyle)
function UseMode(int Mode, bool bModeRules)
{
	local int i;
	local string Rules;

	if (LiveMode == Mode + 1)
		return;

	for (i = ProStats.Length - 1; i >= 0; i--)
		SetPropertyText(Left(ProStats[i], InStr(ProStats[i], "=")), Mid(ProStats[i], InStr(ProStats[i], "=") + 1));
	ProStats.Length = 0;
	RestoreLists();

	LiveMode = Mode + 1;

	// the gun's own lines come after the rules and win
	if (bModeRules)
	{
		Rules = GetModeRules(class'BallisticGameStyles'.static.Get(EGameStyle(Mode)));
		if (Rules != "")
			UseLine(Rules);
	}

	switch (Mode)
	{
		case 1:
			for (i = 0; i < Classic.Length; i++)
				UseLine(Classic[i]);
			break;
		case 2:
			for (i = 0; i < Realism.Length; i++)
				UseLine(Realism[i]);
			break;
		case 3:
			for (i = 0; i < Tactical.Length; i++)
				UseLine(Tactical[i]);
			break;
	}
}

// Which of the mode's rules are for this kind of block
static function string GetModeRules(class<BC_GameStyle> Style)
{
	return "";
}

// The engine can only give a list back as text up to 1024 characters, a longer one crashes 3369.
// Blocks with lists that can get that long keep a real copy of them and return true here.
function bool KeepList(string Stat)
{
	return false;
}

function RestoreLists();

final function UseLine(string Line)
{
	local array<string> Parts;
	local string Item;
	local int i;

	Split(Line, " ", Parts);

	for (i = 0; i < Parts.Length; i++)
	{
		if (Item == "")
			Item = Parts[i];
		else
			Item $= " " $ Parts[i];

		// a space inside brackets or quotes doesn't end the stat
		if (Item == "" || Count(Item, "(") != Count(Item, ")") || Count(Item, "'") % 2 != 0)
			continue;

		SetStat(Item);
		Item = "";
	}

	if (Item != "")
		Bad(Item, "is missing a bracket or a quote");
}

static final function int Count(string S, string Mark)
{
	return Len(S) - Len(Repl(S, Mark, ""));
}

final function SetStat(string Item)
{
	local string Stat, Value, Old;
	local int i, j;
	local bool bTimes;

	i = InStr(Item, "=");
	if (i < 1)
	{
		Bad(Item, "has no =");
		return;
	}

	Stat = Left(Item, i);
	Value = Mid(Item, i + 1);

	if (Right(Stat, 1) == "*")
	{
		bTimes = true;
		Stat = Left(Stat, Len(Stat) - 1);
	}

	if (Left(Value, 1) == "'")
		Value = Mid(Value, 1, Len(Value) - 2);

	// text inside brackets has to be in double quotes for the engine
	i = InStr(Value, "='");
	while (i != -1)
	{
		j = InStr(Mid(Value, i + 2), "'");
		Value = Left(Value, i + 1) $ Chr(34) $ Mid(Value, i + 2, j) $ Chr(34) $ Mid(Value, i + 3 + j);
		i = InStr(Value, "='");
	}

	if (!KeepList(Stat))
	{
		Old = GetPropertyText(Stat);
		ProStats[ProStats.Length] = Stat $ "=" $ Old;

		if (bTimes)
			Value = FloatText(float(Old) * float(Value));
	}

	if (!SetPropertyText(Stat, Value))
		Bad(Item, "isn't a stat of this block");
	else if (class'StatBlock'.default.bChecking && !bTimes)
		class'CheckStatsCommandlet'.static.CheckValue(self, Item, Stat, Value);
}

// string() only keeps two decimals
static final function string FloatText(float F)
{
	local string Sign;

	if (F < 0)
	{
		Sign = "-";
		F = -F;
	}
	return Sign $ int(F) $ "." $ Right("00000" $ int((F - int(F)) * 1000000), 6);
}

final function Bad(string Item, string Why)
{
	class'StatBlock'.default.NumBad++;
	Log("BAD STAT:" @ self $ "," @ class'BallisticGameStyles'.static.Get(EGameStyle(LiveMode - 1)).default.StyleName $ ":" @ Item @ Why);
}

defaultproperties
{
}
