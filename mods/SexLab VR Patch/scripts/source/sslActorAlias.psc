scriptname sslActorAlias extends ReferenceAlias

;TODO: clean up some stat lookup stuff in sslActorAlias.
	; [10:49 PM] ak86: hi, there is an error in sslActorAlias, script calls 
	; float OwnLewd = Stats.GetSkillLevel(ActorRef, Stats.kLewd)
	; that always return 0, should be
	; float OwnLewd = Stats.GetSkillLevel(ActorRef, "Lewd")
	; [10:54 PM] Jeffl: should be float OwnLewd = Stats._GetSkill(ActorRef, Stats.kLewd) actually, I think(edited)
	; [10:55 PM] Jeffl: would have to double check, but yeah, it should be one or the other for sure. Thanks
	; [10:57 PM] Jeffl: no nvm, you're right
	; [10:58 PM] Jeffl: fixed in dev build now
	; [10:59 PM] Jeffl: what lead you to finding that out of curiosity? Seems like an obscure bug to have come across by normal means
	; [11:01 PM] ak86: was reported in my SexLab Separate Orgasm thread that Stats.GetSkillLevel﻿(ActorRef, Stats﻿.kLewd) is broken
	; [11:02 PM] ak86: probably would never be found otherwise
	; [11:03 PM] ak86: as its effects can only be seen in my mod
	; [11:03 PM] Jeffl: bleh, you've made me look at the stat code for the first time in awhile
	; [11:04 PM] Jeffl: seems like a mess, might be one of the major causes of start slowness happening right now. Going to add cleaning it up to the todo list x.x

;;; action
;;; 17 right left		(prev stage)		"previous step"
;;; 18 right right		(next stage			"next step"
;;; 24 right right-left	(next anim)			"fast forward"
;;; 23 right left-right	(prev anim)			"fast back"
;;; 14 right up			(end animation)		"stand up"
;;; 15 right down		(switch positions)	"get down"
;;; 21 right down-up	(move scene)		"pick up"
;;; 26 right forw-back	(disable animation)	"stab"
;;; 19 right back		(autoadvance off)	"stop advance"
;;; 20 right forward	(autoadvance on)	"move along"
;;; 25 right back-forw	(1st/3rd toggle)	"back-and-forth"
;;; 13 right tap		(open menu)			"menu button"

; Framework access
sslSystemConfig Config
sslActorLibrary ActorLib
sslActorStats Stats
Actor PlayerRef

; Actor Info
Actor property ActorRef auto hidden
ActorBase BaseRef
string ActorName
int BaseSex
int Gender
float AlignLock
bool IsMale
bool IsFemale
bool IsCreature
bool IsVictim
bool IsAggressor
bool IsPlayer
bool IsTracked
bool IsSkilled
bool blackout
bool whiteout
bool is3rdPerson
bool bIsReady
bool notScaled

Faction AnimatingFaction

; Current Thread state
sslThreadController Thread
int Position
bool LeadIn

float StartWait
string StartAnimEvent
string EndAnimEvent
string ActorKey
bool NoOrgasm

; Voice
sslBaseVoice Voice
VoiceType ActorVoice
float BaseDelay
float VoiceDelay
bool IsForcedSilent
bool UseLipSync

; Expression
sslBaseExpression Expression

; Positioning
ObjectReference MarkerRef
float[] Offsets
float[] Center
float[] Loc

; Storage
int[] Flags
Form[] Equipment
bool[] StripOverride
float[] Skills
float[] OwnSkills

bool UseScale
float StartedAt
float ActorScale
float AnimScale
float LastOrgasm
int BestRelation
int BaseEnjoyment
int Enjoyment
int Orgasms
int NthTranslation
Int SneakDisabled

Form Strapon
Form HadStrapon
Armor smpItem

Sound OrgasmFX

Spell HDTHeelSpell
Form HadBoots

;;	SLSO
Faction slaArousal
Faction slaExhibitionist
Bool bslaExhibitionist
Bool SLSOGetEnjoymentCheck1
Bool SLSOGetEnjoymentCheck2
Bool EstrusForcedEnjoymentMods
;Int AllowNonAggressorOrgasm
Int slaExhibitionistNPCCount
int BonusEnjoyment
int ActorFullEnjoyment
float sl_enjoymentrate
float MasturbationMod
float slaActorArousalMod
float ExhibitionistMod
float GenderMod
Keyword zadDeviousBelt
;;	!SLSO

; Animation Position/Stage flags
bool property OpenMouth hidden
	bool function get()
		return Flags[1] == 1
	endFunction
endProperty
bool property IsSilent hidden
	bool function get()
		return !Voice || IsForcedSilent || Flags[0] == 1 || Flags[1] == 1
	endFunction
endProperty
bool property UseStrapon hidden
	bool function get()
		return Flags[2] == 1 && Flags[4] == 0
	endFunction
endProperty
int property Schlong hidden
	int function get()
		return Flags[3]
	endFunction
endProperty
bool property MalePosition hidden
	bool function get()
		return Flags[4] == 0
	endFunction
endProperty

; ------------------------------------------------------- ;
; --- Load/Clear Alias For Use                        --- ;
; ------------------------------------------------------- ;

bool function SetActor(Actor ProspectRef)
	if !ProspectRef || ProspectRef != GetReference()
		return false ; Failed to set prospective actor into alias
	endIf
	; Init actor alias information
	ActorRef   = ProspectRef
	BaseRef    = ActorRef.GetLeveledActorBase()
	ActorName  = BaseRef.GetName()
	; ActorVoice = BaseRef.GetVoiceType()
	BaseSex    = BaseRef.GetSex()
	Gender     = ActorLib.GetGender(ActorRef)
	IsMale     = Gender == 0
	IsFemale   = Gender == 1
	IsCreature = Gender >= 2
	IsTracked  = Config.ThreadLib.IsActorTracked(ActorRef)
	IsPlayer   = ActorRef == PlayerRef
	blackout = false
	whiteout = false
	bIsReady = false
	notScaled = true
	AlignLock = 0.0
	
	; Player and creature specific
	if IsPlayer
		Thread.HasPlayer = true
		is3rdPerson = Config.VRIK3rdPerson
	endIf
	if IsCreature
		Thread.CreatureRef = BaseRef.GetRace()
	elseIf !IsPlayer
		Stats.SeedActor(ActorRef)
	endIf
	; Actor's Adjustment Key
	ActorKey = MiscUtil.GetRaceEditorID(BaseRef.GetRace())
	if IsCreature
		ActorKey += "C"
	elseIf BaseSex == 1
		ActorKey += "F"
	else
		ActorKey += "M"
	endIf
	; Set base voice/loop delay
	if IsCreature
		BaseDelay  = 3.0
	elseIf IsFemale
		BaseDelay  = Config.FemaleVoiceDelay
	else
		BaseDelay  = Config.MaleVoiceDelay
	endIf
	VoiceDelay = BaseDelay
	; Init some needed arrays
	Flags   = new int[5]
	Offsets = new float[4]
	Loc     = new float[6]
	; Ready
	RegisterEvents()
	TrackedEvent("Added")
	GoToState("Ready")
	Log(self, "SetActor("+ActorRef+")")
	return true
endFunction

function ClearAlias()
	; Maybe got here prematurely, give it 10 seconds before forcing the clear
	if GetState() == "Resetting"
		float Failsafe = Utility.GetCurrentRealTime() + 10.0
		while GetState() == "Resetting" && Utility.GetCurrentRealTime() < Failsafe
			Utility.WaitMenuMode(0.2)
		endWhile
	endIf
	; Make sure actor is reset
	if GetReference()
		; Init variables needed for reset
		ActorRef   = GetReference() as Actor
		BaseRef    = ActorRef.GetLeveledActorBase()
		ActorName  = BaseRef.GetName()
		BaseSex    = BaseRef.GetSex()
		Gender     = ActorLib.GetGender(ActorRef)
		IsMale     = Gender == 0
		IsFemale   = Gender == 1
		IsCreature = Gender >= 2
		IsPlayer   = ActorRef == PlayerRef	
		bIsReady = false
		notScaled = true
		Log("Actor present during alias clear! This is usually harmless as the alias and actor will correct itself, but is usually a sign that a thread did not close cleanly.", "ClearAlias("+ActorRef+" / "+self+")")
		; Reset actor back to default
		ClearEffects()
		RestoreActorDefaults()
		StopAnimating(true)
		UnlockActor()
		Unstrip()
	endIf
	Initialize()
	GoToState("")
endFunction

; Thread/alias shares
bool DebugMode
bool SeparateOrgasms
int[] BedStatus
float[] RealTime
float[] SkillBonus
string AdjustKey
bool[] IsType

int Stage
int StageCount
string[] AnimEvents
sslBaseAnimation Animation

function LoadShares()
	DebugMode  = Config.DebugMode
	UseLipSync = Config.UseLipSync && !IsCreature
	UseScale   = !Config.DisableScale

	Center     = Thread.CenterLocation
	BedStatus  = Thread.BedStatus
	RealTime   = Thread.RealTime
	SkillBonus = Thread.SkillBonus
	AdjustKey  = Thread.AdjustKey
	IsType     = Thread.IsType
	LeadIn     = Thread.LeadIn
	AnimEvents = Thread.AnimEvents

	SeparateOrgasms = Config.SeparateOrgasms
	AnimatingFaction = Config.AnimatingFaction ; TEMP
endFunction

; ------------------------------------------------------- ;
; --- Actor Prepartion                                --- ;
; ------------------------------------------------------- ;


state Ready

	bool function SetActor(Actor ProspectRef)
		return false
	endFunction

	function PrepareActor()
		; Remove any unwanted combat effects
		if bIsReady
		  return
		endIf

		if IsPlayer && Config.VRIKresetScales
			float vs = VRIK.VrikGetSetting("bodySize")
			VRIK.VrikSetSetting("armSize", vs)
			VRIK.VrikSetSetting("armLength", 1.0)
		endIf
		ClearEffects()
		if IsPlayer
			Game.DisablePlayerControls(false)
			Game.EnablePlayerControls()
			Game.SetPlayerAIDriven()
		endIf
		ActorRef.SetFactionRank(AnimatingFaction, 1)
		ActorRef.EvaluatePackage()
		; Starting Information
		LoadShares()
		GetPositionInfo()
		IsAggressor = Thread.VictimRef && Thread.Victims.Find(ActorRef) == -1
		string LogInfo
		; Calculate scales
		if UseScale && !IsPlayer
			smpItem = GetSmpItem()
			if smpItem
				VRIK.VrikLog(Utility.GetCurrentRealTime()+" ========== " + ActorName + " unequip " + smpItem.GetName())
				ActorRef.UnequipItem(smpItem, true, true)
			endIf
			float display = ActorRef.GetScale()
			ActorRef.SetScale(1.0)
			float base = ActorRef.GetScale()
			ActorScale = ( display / base )
			AnimScale  = ActorScale
			float pscale = Thread.GetPlayerScale()
			if Thread.ActorCount > 1 && Config.ScaleActors ; FIXME: || IsCreature?
				;AnimScale = (1.0 / base)
				AnimScale = pscale / base
			endIf
			ActorRef.SetScale(AnimScale)
			if smpItem
				VRIK.VrikLog(Utility.GetCurrentRealTime()+" ========== " + ActorName + " equip " + smpItem.GetName())
				ActorRef.EquipItem(smpItem)
			endIf
			VRIK.VrikLog(Utility.GetCurrentRealTime()+" ========== " + ActorName + " scales: display=" + display + "; base=" + base + "; anim=" + AnimScale + "; pscale=" + pscale)
		else
			ActorScale = 0.0
			AnimScale = 0.0
		endIf
		; Stop other movements
		if DoPathToCenter
			PathToCenter()
		endIf
		LockActor()
		; pre-move to starting position near other actors
		Offsets[0] = 0.0
		Offsets[1] = 0.0
		Offsets[2] = 5.0 ; hopefully prevents some users underground/teleport to giant camp problem?
		Offsets[3] = 0.0
		; Starting position
		if Position == 1
			Offsets[0] = 25.0
			Offsets[3] = 180.0

		elseif Position == 2
			Offsets[1] = -25.0
			Offsets[3] = 90.0

		elseif Position == 3
			Offsets[1] = 25.0
			Offsets[3] = -90.0

		elseif Position == 4
			Offsets[0] = -25.0

		endIf
		OffsetCoords(Loc, Center, Offsets)
		MoveMyself(Loc, Loc, true, true)
		; Pick a voice if needed
		if !Voice && !IsForcedSilent
			if IsCreature
				SetVoice(Config.VoiceSlots.PickByRaceKey(sslCreatureAnimationSlots.GetRaceKey(BaseRef.GetRace())), IsForcedSilent)
			else
				SetVoice(Config.VoiceSlots.PickVoice(ActorRef), IsForcedSilent)
			endIf
		endIf
		if Voice
			LogInfo += "Voice["+Voice.Name+"] "
		endIf
		; Player specific actions
		if IsPlayer
			FormList FrostExceptions = Config.FrostExceptions
			if FrostExceptions
				FrostExceptions.AddForm(Config.BaseMarker)
			endIf
		endIf
		; Extras for non creatures
		if !IsCreature
			; Decide on strapon for female, default to worn, otherwise pick random.
			if IsFemale && Config.UseStrapons
				HadStrapon = Config.WornStrapon(ActorRef)
				Strapon    = HadStrapon
				if !HadStrapon
					Strapon = Config.GetStrapon()
				endIf
			endIf
			; Strip actor
			Strip()
			ResolveStrapon()
			; Debug.SendAnimationEvent(ActorRef, "SOSFastErect")
			if Config.RemoveHeelEffect && ActorRef.GetWornForm(0x00000080)
				bool isRealFemale = IsFemale
				if IsFemale && BaseRef.GetSex() == 0
					isRealFemale = false 
				elseIf !IsFemale && BaseRef.GetSex() == 1
					isRealFemale = true
				endif
				; Remove NiOverride High Heels
				if Config.HasNiOverride && NiOverride.HasNodeTransformPosition(ActorRef, false, isRealFemale, "NPC", "internal")
					float[] pos = NiOverride.GetNodeTransformPosition(ActorRef, false, isRealFemale, "NPC", "internal")
					Log(pos, "RemoveHeelEffect (NiOverride)")
					pos[0] = -pos[0]
					pos[1] = -pos[1]
					pos[2] = -pos[2]
					NiOverride.AddNodeTransformPosition(ActorRef, false, isRealFemale, "NPC", "SexLab.esm", pos)
					NiOverride.UpdateNodeTransform(ActorRef, false, isRealFemale, "NPC")
				endIf
			endIf
			; Pick an expression if needed
			if !Expression && Config.UseExpressions
				Expression = Config.ExpressionSlots.PickByStatus(ActorRef, IsVictim, IsType[0] && !IsVictim)
			endIf
			if Expression
				LogInfo += "Expression["+Expression.Name+"] "
			endIf
		endIf
		IsSkilled = !IsCreature || sslActorStats.IsSkilled(ActorRef)
		if IsSkilled
			; Always use players stats for NPCS if present, so players stats mean something more
			Actor SkilledActor = ActorRef
			if !IsPlayer && Thread.HasPlayer 
				SkilledActor = PlayerRef
			; If a non-creature couple, base skills off partner
			elseIf Thread.ActorCount > 1 && !Thread.HasCreature
				SkilledActor = Thread.Positions[sslUtility.IndexTravel(Position, Thread.ActorCount)]
			endIf
			; Get sex skills of partner/player
			Skills       = Stats.GetSkillLevels(SkilledActor)
			OwnSkills    = Stats.GetSkillLevels(ActorRef)
			BestRelation = Thread.GetHighestPresentRelationshipRank(ActorRef)
			if IsVictim
				BestRelation = Thread.GetLowestPresentRelationshipRank(ActorRef)
				BaseEnjoyment = Utility.RandomFloat(BestRelation, BestRelation + ((OwnSkills[Stats.kLewd]*0.5) as int)) as int
			elseIf IsAggressor
				float OwnLewd = Stats.GetSkillLevel(ActorRef, "Lewd", 0.3)
				BaseEnjoyment = Utility.RandomFloat(OwnLewd, ((Skills[Stats.kLewd]*1.3) as int) + (OwnLewd*1.7)) as int
			else
				BaseEnjoyment = Utility.RandomFloat(BestRelation, ((Skills[Stats.kLewd]*1.5) as int) + (BestRelation*1.5)) as int
			endIf
			if BaseEnjoyment < 0
				BaseEnjoyment = 0
			elseIf BaseEnjoyment > 25
				BaseEnjoyment = 25
			endIf
		else
			BaseEnjoyment = Utility.RandomInt(0, 10)
		endIf
		VRIK.VrikLog(Utility.GetCurrentRealTime()+" ========== " + ActorName + " Base enjoyment = " + BaseEnjoyment + " ============")
		LogInfo += "BaseEnjoyment["+BaseEnjoyment+"]"
		Log(LogInfo)
		; Play custom starting animation event
		if StartAnimEvent != ""
			Debug.SendAnimationEvent(ActorRef, StartAnimEvent)
		endIf
		if StartWait < 0.1
			StartWait = 0.1
		endIf
		GoToState("Prepare")
		RegisterForSingleUpdate(StartWait)
		bIsReady = true
	endFunction

	function PathToCenter()
		ObjectReference CenterRef = Thread.CenterAlias.GetReference()
		if CenterRef && ActorRef && (Thread.ActorCount > 1 || CenterRef != ActorRef)
			ObjectReference WaitRef = CenterRef
			if CenterRef == ActorRef
				WaitRef = Thread.Positions[IntIfElse(Position != 0, 0, 1)]
			endIf
			float Distance = ActorRef.GetDistance(WaitRef)
			if WaitRef && Distance < 8000.0 && Distance > 135.0
				if CenterRef != ActorRef
					ActorRef.SetFactionRank(AnimatingFaction, 2)
					ActorRef.EvaluatePackage()
				endIf
				ActorRef.SetLookAt(WaitRef, true)

				; Start wait loop for actor pathing.
				int StuckCheck  = 0
				float Failsafe  = Utility.GetCurrentRealTime() + 15.0
				while Distance > 80.0 && Utility.GetCurrentRealTime() < Failsafe
					Utility.Wait(1.0)
					float Previous = Distance
					Distance = ActorRef.GetDistance(WaitRef)
					Log("Current Distance From WaitRef["+WaitRef+"]: "+Distance+" // Moved: "+(Previous - Distance))
					; Check if same distance as last time.
					if Math.Abs(Previous - Distance) < 1.0
						if StuckCheck > 2 ; Stuck for 2nd time, end loop.
							Distance = 0.0
						endIf
						StuckCheck += 1 ; End loop on next iteration if still stuck.
						Log("StuckCheck("+StuckCheck+") No progress while waiting for ["+WaitRef+"]")
					else
						StuckCheck -= 1 ; Reset stuckcheck if progress was made.
					endIf
				endWhile

				ActorRef.ClearLookAt()
				if CenterRef != ActorRef
					ActorRef.SetFactionRank(AnimatingFaction, 1)
					ActorRef.EvaluatePackage()
				endIf
			endIf
		endIf
	endFunction

endState

state Prepare
	event OnUpdate()
		; Utility.Wait(5.0) ; DEV TMP
		ClearEffects()
		GetPositionInfo()
		; Starting position
		OffsetCoords(Loc, Center, Offsets)
		MoveMyself(Loc, Loc, true, true, 5000.0, 0.0001, 0.01)
		Debug.SendAnimationEvent(ActorRef, "SOSFastErect")
		; Notify thread prep is done
		if Thread.GetState() == "Prepare"
			Thread.SyncEventDone(kPrepareActor)
		else
			StartAnimating()
		endIf
	endEvent

	function StartAnimating()
		TrackedEvent("Start")
		; Remove from bard audience if in one
		Config.CheckBardAudience(ActorRef, true)
		; Prepare for loop
		StopAnimating(true)
		StartedAt  = Utility.GetCurrentRealTime()
		LastOrgasm = StartedAt
		GoToState("Animating")
		SyncAll(true)
		PlayingSA = Animation.Registry
		CurrentSA = Animation.Registry
		; Debug.SendAnimationEvent(ActorRef, Animation.FetchPositionStage(Position, 1))
		Debug.SendAnimationEvent(ActorRef, "IdleForceDefaultState")
;; SLSO
		if Config.HasSLSO
			String File = "/SLSO/Config.json"
			BonusEnjoyment = 0
			if Game.GetModByName("SexLabAroused.esm") != 255
				slaArousal = Game.GetFormFromFile(0x3FC36, "SexLabAroused.esm") As Faction
			endIf
			if Game.GetModByName("Devious Devices - Assets.esm") != 255
				zadDeviousBelt = Game.GetFormFromFile(0x3330, "Devious Devices - Assets.esm") As Keyword
			endif
			
			bool SLSO_GAME_enabled = (JsonUtil.GetIntValue(File, "game_enabled") == 1 && Thread.HasPlayer) || (JsonUtil.GetIntValue(File, "game_npc_enabled", 0) == 1 && !Thread.HasPlayer)
		
		;GetEnjoyment() condi checks
		;to enable default sexlab enjoyment gains if true
			if JsonUtil.GetIntValue(File, "sl_passive_enjoyment") == 1 || !SLSO_GAME_enabled
				SLSOGetEnjoymentCheck1 = true
			else
				SLSOGetEnjoymentCheck1 = false
			endIf
			
			if JsonUtil.GetIntValue(File, "sl_stage_enjoyment") == 1 || !SLSO_GAME_enabled
				SLSOGetEnjoymentCheck2 = true
			else
				SLSOGetEnjoymentCheck2 = false
			endIf
		
		;CalculateFullEnjoyment() checks
			ExhibitionistMod = 1
			bslaExhibitionist = false
			slaExhibitionistNPCCount = 0
			if !IsCreature
			;Check if actor sla exhibitionist
				if Game.GetModByName("SexLabAroused.esm") != 255
					slaExhibitionist = Game.GetFormFromFile(0x713DA, "SexLabAroused.esm") As Faction
					if slaExhibitionist != none
						if ActorRef.GetFactionRank(slaExhibitionist) >= 0
							bslaExhibitionist = true
						endif
					endif
				endIf
			;check npcs nearby for exhibitionist modifier
				if JsonUtil.GetIntValue(File, "sl_exhibitionist") == 1
					Cell akTargetCell = ActorRef.GetParentCell()
					int iRef = 0
					while iRef <= akTargetCell.getNumRefs(43) && slaExhibitionistNPCCount < 6 ;GetType() 62-char,44-lvchar,43-npc
						Actor aNPC = akTargetCell.getNthRef(iRef, 43) as Actor
						If aNPC!= none && aNPC.GetDistance(ActorRef) < 1000 && aNPC != ActorRef && aNPC.HasLOS(ActorRef)
							slaExhibitionistNPCCount += 1
						EndIf
						iRef = iRef + 1
					endWhile
				endif
			;apply modifier 
				if JsonUtil.GetIntValue(File, "sl_exhibitionist") > 0
					if bslaExhibitionist || OwnSkills[Stats.kLewd] > 5
						slaExhibitionistNPCCount = PapyrusUtil.ClampInt(slaExhibitionistNPCCount, 0, 7)
						;Log("slaExhibitionistNPCCount ["+slaExhibitionistNPCCount+"] FullEnjoyment MOD["+(FullEnjoyment-FullEnjoyment / (3 - 0.4 * slaExhibitionistNPCCount)) as int+"]")
						;ExhibitionistMod = (3 - 0.4 * slaExhibitionistNPCCount)
						ExhibitionistMod =  (1.6 - 0.2 * slaExhibitionistNPCCount)
					elseif slaExhibitionistNPCCount > 1 && !IsAggressor
						;Log("slaExhibitionistNPCCount ["+slaExhibitionistNPCCount+"] FullEnjoyment MOD["+(FullEnjoyment-FullEnjoyment / (1 + 0.2 * slaExhibitionistNPCCount)) as int+"]")
						ExhibitionistMod = (1 + 0.2 * slaExhibitionistNPCCount)
					endif
				endif
			endif
			
		;Estrus, force enjoyment modifiers to 1+
			bool EstrusAnim = false
			if (Animation.HasTag("Estrus") || Animation.HasTag("Machine") || Animation.HasTag("Slime") || Animation.HasTag("Ooze"))
				EstrusAnim = true
			endif
			
			if EstrusAnim && JsonUtil.GetFloatValue(File, "sl_estrusforcedenjoyment") > 0
				EstrusForcedEnjoymentMods = true
			endif
			
		;apply masturbation modifier 
			MasturbationMod = 1
			if Thread.ActorCount == 1 && JsonUtil.GetIntValue(File, "sl_masturbation") == 1

				;Log("masturbation_penalty FullEnjoyment MOD["+(FullEnjoyment-FullEnjoyment * (1 - 1 * (OwnSkills[Stats.kLewd]) / 10)) as int+"]")
				;Estrus, increase enjoyment with lewdness
				if EstrusAnim == true
					MasturbationMod = 1 + 1 * (OwnSkills[Stats.kLewd]) / 10
				;normal, reduce enjoyment with lewdness
				else
					MasturbationMod = 1 - 1 * (OwnSkills[Stats.kLewd]) / 10
				endif
				MasturbationMod = PapyrusUtil.ClampFloat(MasturbationMod, 0.1, 2.0)
			endif

		;apply arousal modifier, 1=100%
			slaActorArousalMod = 1

		;apply gender modifier 
			GenderMod = 1
			if BaseSex == 0
				sl_enjoymentrate = JsonUtil.GetFloatValue(File, "sl_enjoymentrate_male", missing = 1)
				if JsonUtil.GetIntValue(File, "condition_male_orgasm_penalty") == 1
					;male wont be able to orgasm 2nd time if slso game() and sla disabled
					;Log("male FullEnjoyment MOD["+(FullEnjoyment-FullEnjoyment / (1 + GetOrgasmCount()*2)) as int+"]")
					
					;can probably be broken(not refreshed) by manually changing position/animation
					; probably no one will notice so w/e
					if (Position == 0 && !(Animation.HasTag("Anal") || Animation.HasTag("Fisting"))) || Position != 0
						GenderMod = (1 + GetOrgasmCount()*2)
					endif
				endif
			else
				sl_enjoymentrate = JsonUtil.GetFloatValue(File, "sl_enjoymentrate_female", missing = 1)
			endif
		endIF
;; !SLSO
		; Start update loop
		if Thread.GetState() == "Prepare"
			Thread.SyncEventDone(kStartup)
		else
			SendAnimation()
		endIf
		RegisterForSingleUpdate(Utility.RandomFloat(1.0, 3.0))
	endFunction
endState

; ------------------------------------------------------- ;
; --- Animation Loop                                  --- ;
; ------------------------------------------------------- ;


function SendAnimation()
endFunction

function GetPositionInfo()
	if ActorRef
		if !AdjustKey
			SetAdjustKey(Thread.AdjustKey)
		endIf
		LeadIn     = Thread.LeadIn
		Stage      = Thread.Stage
		Animation  = Thread.Animation
		StageCount = Animation.StageCount
		Flags      = Animation.PositionFlags(Flags, AdjustKey, Position, Stage)
		Offsets    = Animation.PositionOffsets(Offsets, AdjustKey, Position, Stage, BedStatus[1])
		CurrentSA  = Animation.Registry
		; AnimEvents[Position] = Animation.FetchPositionStage(Position, Stage)
	endIf
endFunction

string PlayingSA
string CurrentSA
float LoopDelay
state Animating

	function SendAnimation()
		if IsPlayer
			OffsetCoords(Loc, Center, Offsets)
			MoveMyself(Loc, Loc)
		endIf
		; Reenter SA - On stage 1 while animation hasn't changed since last call
		if Stage == 1 && PlayingSA == CurrentSA
			Debug.SendAnimationEvent(ActorRef, "IdleForceDefaultState")
			Utility.WaitMenuMode(0.2)
			Debug.SendAnimationEvent(ActorRef, Animation.FetchPositionStage(Position, 1))
			; Debug.SendAnimationEvent(ActorRef, Animation.FetchPositionStage(Position, 1)+"_REENTER")
		else
			; Enter a new SA - Not necessary on stage 1 since both events would be the same
			if Stage != 1 && PlayingSA != CurrentSA
				Debug.SendAnimationEvent(ActorRef, Animation.FetchPositionStage(Position, 1))
				Utility.WaitMenuMode(0.2)
				; Log("NEW SA - "+Animation.FetchPositionStage(Position, 1))
			endIf
			; Play the primary animation
		 	Debug.SendAnimationEvent(ActorRef, AnimEvents[Position])
		 	; Log(AnimEvents[Position])
		endIf
		; Save id of last SA played
		PlayingSA = Animation.Registry
		if blackout
			SexLabUtil.FadeIn(3.0)
			blackout = false
		endIf
	endFunction

	event OnUpdate()
		; Pause further updates if in menu
		while Utility.IsInMenuMode()
			Utility.WaitMenuMode(1.5)
			StartedAt += 1.4
		endWhile
		; Check if still among the living and able.
		if !ActorRef.Is3DLoaded() || ActorRef.IsDisabled() || (ActorRef.IsDead() && ActorRef.GetActorValue("Health") < 1.0)
			Log("Actor is out of cell, disabled, or has no health - Unable to continue animating")
			Thread.EndAnimation(true)
			return
		endIf
		; Trigger orgasm
		
		if !NoOrgasm && Stage < StageCount && SeparateOrgasms && (RealTime[0] - LastOrgasm) > 10.0
			if Config.HasSLSO
				if CalculateFullEnjoyment() >= 100
					OrgasmEffect()
				endIf
			else
				GetEnjoyment()
				if Enjoyment >= 100
					OrgasmEffect()
				endIf
			endIf
		endIf
		; Lip sync and refresh expression
		if LoopDelay >= VoiceDelay
			LoopDelay = 0.0
			if !IsSilent
				if Config.HasSLSO
					String File = "/SLSO/Config.json"
					if !IsFemale
						Voice.PlayMoan(ActorRef, ActorFullEnjoyment, IsVictim, UseLipSync)
						;Log("  !IsFemale " + ActorName)
					elseif ((JsonUtil.GetIntValue(File, "sl_voice_player") == 0 && IsPlayer) || (JsonUtil.GetIntValue(File, "sl_voice_npc") == 0 && !IsPlayer))
						Voice.PlayMoan(ActorRef, ActorFullEnjoyment, IsVictim, UseLipSync)
						;Log("  IsFemale " + ActorName)
					endIf
				else
					Voice.PlayMoan(ActorRef, Enjoyment, IsVictim, UseLipSync)
				endIf
			endIf
			RefreshExpression()
		endIf
		; Loop
		; float NextCall = VoiceDelay * 0.35 + Utility.RandomFloat()
		float NextCall = 0.8 + Utility.RandomFloat(0.0,0.2)
		LoopDelay += (NextCall)
		if AlignLock < 0.0
			AlignLock = 0.0
			VRIK.VrikSetSetting("lockHmdToBody", 2)
			VRIK.VrikSetSetting("lockPosition", 0)
			VRIK.VrikSetSetting("enableHead", Config.VRIKtrackHead as int)
			if Config.VRIKtrackHands > 0
				EnableHands(Config.VRIKtrackHands - 1, 1, 1)
			else
				EnableHands(0, 0, 0)
			endif 
		EndIf
		if AlignLock > 0.0
			AlignLock -= 1.0
			if AlignLock <= 1.0
				AlignLock = -1.0
			endIf
		EndIf
		RegisterForSingleUpdate(NextCall)
	endEvent

	function SyncThread()
		; Sync with thread info
		GetPositionInfo()
		VoiceDelay = BaseDelay
		if !IsSilent && Stage > 1
			VoiceDelay -= (Stage * 0.8) + Utility.RandomFloat(-0.2, 0.4)
		endIf
		if VoiceDelay < 0.8
			VoiceDelay = Utility.RandomFloat(0.8, 1.4) ; Can't have delay shorter than animation update loop
		endIf
		; Update alias info
		GetEnjoyment()
		; Sync status
		if !IsCreature
			ResolveStrapon()
			RefreshExpression()
		endIf
		Debug.SendAnimationEvent(ActorRef, "SOSBend"+Schlong)
		; SyncLocation(false)
	endFunction

	function SyncActor()
		SyncThread()
		SyncLocation(false)
		Thread.SyncEventDone(kSyncActor)
	endFunction

	function SyncAll(bool Force = false)
		SyncThread()
		SyncLocation(Force)
	endFunction

	function RefreshActor()
		UnregisterForUpdate()
		SyncThread()
		StopAnimating(true)
		SyncLocation(true)
		Debug.SendAnimationEvent(ActorRef, "SexLabSequenceExit1")
		Debug.SendAnimationEvent(ActorRef, "IdleForceDefaultState")
		Utility.WaitMenuMode(0.1)
		Debug.SendAnimationEvent(ActorRef, Animation.FetchPositionStage(Position, 1))
		PlayingSA = "SexLabSequenceExit1"
		Debug.SendAnimationEvent(ActorRef, "SexLabSequenceExit1")
		Debug.SendAnimationEvent(ActorRef, Animation.FetchPositionStage(Position, 1))
		PlayingSA = Animation.Registry
		CurrentSA = Animation.Registry
		SyncLocation(true)
		CalculateFullEnjoyment()
		SendAnimation()
		RegisterForSingleUpdate(1.0)
		Thread.SyncEventDone(kRefreshActor)
	endFunction

	function RefreshLoc()
		Offsets = Animation.PositionOffsets(Offsets, AdjustKey, Position, Stage, BedStatus[1])
		SyncLocation(true)
	endFunction
	
	function SyncLocation(bool Force = false)
		if !IsPlayer
			OffsetCoords(Loc, Center, Offsets)
			MoveMyself(Loc, Loc, false)
		endIf
		Snap()
	endFunction

	function Snap()
		if IsPlayer
			OffsetCoords(Loc, Center, Offsets)
			MoveMyself(Loc, Loc)
			return
		endIf
		; Quickly move into place and angle if actor is off by a lot
		float distance = MyDistance(ActorRef, MarkerRef)
		float angle = MyAngle(ActorRef, MarkerRef)
		if distance > 125.0 || angle > 0.1
			MoveMyself(Loc,Loc,true,false)
		elseIf distance > 2.0
			MoveMyself(Loc, Loc,true,false, 5000.0)
			return ; OnTranslationComplete() will take over when in place
		endIf
		; Begin very slowly rotating a small amount to hold position
		MoveMyself(Loc,Loc,true,false,500.0,0.0001,0.01)
	endFunction

	event OnTranslationComplete()
		if IsPlayer
			return
		endIf
		Snap()
	endEvent

	event OnTranslationFailed()
		Utility.WaitMenuMode(1.0)
		snap()
	endEvent

	function OrgasmEffect()
		DoOrgasm()
	endFunction
 
	function DoOrgasm(bool Forced = false)
		if !Forced && (NoOrgasm || Thread.DisableOrgasms)
			; Orgasm Disabled for actor or whole thread
			return 
		elseIf Math.Abs(Utility.GetCurrentRealTime() - LastOrgasm) < 5.0
			Log("Excessive OrgasmEffect Triggered")
			return
		elseIf Config.HasSLSO
			DoOrgasmSLSO(Forced=Forced)
			return
		endIf
		UnregisterForUpdate()
		LastOrgasm = StartedAt
		Orgasms   += 1
		; Reset enjoyment build up, if using multiple orgasms
		int FullEnjoyment = Enjoyment
		if Config.SeparateOrgasms
			BaseEnjoyment -= Enjoyment
			BaseEnjoyment += Utility.RandomInt((BestRelation + 10), PapyrusUtil.ClampInt(((Skills[Stats.kLewd]*1.5) as int) + (BestRelation + 10), 10, 35))
			FullEnjoyment  = GetEnjoyment()
		endIf
		; Send an orgasm event hook with actor and orgasm count
		int eid = ModEvent.Create("SexLabOrgasm")
		ModEvent.PushForm(eid, ActorRef)
		ModEvent.PushInt(eid, FullEnjoyment)
		ModEvent.PushInt(eid, Orgasms)
		ModEvent.Send(eid)
		TrackedEvent("Orgasm")
		Log("Orgasms["+Orgasms+"] Enjoyment ["+Enjoyment+"] BaseEnjoyment["+BaseEnjoyment+"] FullEnjoyment["+FullEnjoyment+"]")
		if Config.OrgasmEffects
			; Shake camera for player
			;if IsPlayer && Game.GetCameraState() >= 8
			;	Game.ShakeCamera(none, 1.00, 2.0)
			;endIf
			; Play SFX/Voice
			if !IsSilent
				PlayLouder(Voice.GetSound(100, false), ActorRef, Config.VoiceVolume)
			endIf
			; Apply cum to female positions from male position orgasm
			int i = Thread.ActorCount
			if i > 1 && Config.UseCum && (MalePosition || IsCreature) && (IsMale || IsCreature || (Config.AllowFFCum && IsFemale))
				if i == 2
					Thread.PositionAlias(IntIfElse(Position == 1, 0, 1)).ApplyCum()
				else
					while i > 0
						i -= 1
						if Position != i && Animation.IsCumSource(Position, i, Stage)
							Thread.PositionAlias(i).ApplyCum()
						endIf
					endWhile
				endIf
			endIf
		endIf
		if Config.VRIKwhiteout > 0.0 && IsPlayer
			float HoldTime = IntIfElse(Orgasms < 4, Orgasms, 3) + 1.0
			DoWhiteOut(2.0, HoldTime, Config.VRIKwhiteout)
		elseIf Config.OrgasmEffects
			PlayLouder(OrgasmFX, MarkerRef, Config.SFXVolume)
		endIf
		Utility.WaitMenuMode(0.2)
		; VoiceDelay = 0.8
		RegisterForSingleUpdate(0.8)
	endFunction
	function DoOrgasmSLSO(bool Forced = false)
		String File = "/SLSO/Config.json"
		If Forced != true && SeparateOrgasms
		;SLSO conditions to prevent orgasm
			if LeadIn && JsonUtil.GetIntValue(File, "condition_leadin_orgasm") == 0
				Log(ActorName + " Orgasm blocked, orgasms disabled at LeadIn/Foreplay Stage")
				return
			endIf
			if IsPlayer && (JsonUtil.GetIntValue(File, "condition_player_orgasm") == 0)
				Log("Orgasm blocked, player is forbidden to orgasm")
				return
			endIf
			if JsonUtil.GetIntValue(File, "condition_ddbelt_orgasm") == 0
				if zadDeviousBelt != none
					if ActorRef.WornHasKeyword(zadDeviousBelt)
						Log("Orgasm blocked, " + ActorName + " has DD belt prevent orgasming")
						return
					EndIf
				endIf
			endIf
			if !Animation.HasTag("Estrus")
				if IsVictim
					if JsonUtil.GetIntValue(File, "condition_victim_orgasm") == 0
						Log("Orgasm blocked, " + ActorName + " is victim, victim forbidden to orgasm")
						return
					elseif JsonUtil.GetIntValue(File, "condition_victim_orgasm") == 2
						if (OwnSkills[Stats.kLewd]*10) as int < Utility.RandomInt(0, 100)
							Log("Orgasm blocked, " + ActorName + " is victim, victim didn't pass lewd check to orgasm")
							return
						endIf
					endIf
				endIf
				if !IsAggressor
					if !(Animation.HasTag("69") || Animation.HasTag("Masturbation")) || Thread.Positions.Length == 2
						if  IsFemale && JsonUtil.GetIntValue(File, "condition_female_orgasm") == 1
							if Position == 0 && !(Animation.HasTag("Vaginal") || Animation.HasTag("Anal") || Animation.HasTag("Cunnilingus") || Animation.HasTag("Fisting") || Animation.HasTag("Lesbian"))
								Log(ActorName + " Orgasm blocked, female pos 0, conditions not met, no HasTag(Vaginal,Anal,Cunnilingus,Fisting)")
								return
							endIf
						elseif IsMale && JsonUtil.GetIntValue(File, "condition_male_orgasm") == 1
							if Position == 0 && !(Animation.HasTag("Anal") || Animation.HasTag("Fisting"))
								Log(ActorName + " Orgasm blocked, male pos 0, conditions not met, no HasTag(Anal,Fisting)")
								return
							elseif Position != 0 && !(Animation.HasTag("Vaginal") || Animation.HasTag("Anal") || Animation.HasTag("Boobjob") || Animation.HasTag("Blowjob") || Animation.HasTag("Handjob") || Animation.HasTag("Footjob"))
								Log(ActorName + " Orgasm blocked, male pos > 0, conditions not met, no HasTag(Vaginal,Anal,Boobjob,Blowjob,Handjob,Footjob)")
								return
							endIf
						endIf
					endIf
				endIf
				if StorageUtil.GetIntValue(ActorRef, "slso_forbid_orgasm") == 1
					Log("Orgasm blocked, " + ActorName + " is forbidden to orgasm (by other mod)")
					return
				endIf
			endIf
			if StorageUtil.GetIntValue(ActorRef, "slso_forbid_orgasm") == 1
				Log("Orgasm blocked, " + ActorName + " is forbidden to orgasm")
				int Seid = ModEvent.Create("SexLabOrgasmSeparateDenied")
				if Seid
					ModEvent.PushForm(Seid, ActorRef)
					ModEvent.PushInt(Seid, Thread.tid)
					ModEvent.Send(Seid)
				endif
				return
			endIf
		endIf
		
		UnregisterForUpdate()
		Orgasms   += 1
		
		if BaseSex == 0
			if JsonUtil.GetIntValue(File, "condition_male_orgasm_penalty") == 1
				;male wont be able to orgasm 2nd time if slso game() and sla disabled
				;Log("male FullEnjoyment MOD["+(FullEnjoyment-FullEnjoyment / (1 + GetOrgasmCount()*2)) as int+"]")
				if (Position == 0 && !(Animation.HasTag("Anal") || Animation.HasTag("Fisting"))) || Position != 0
					GenderMod = (1 + GetOrgasmCount()*2)
				endif
			endif
		endif
		;if (Utility.RandomInt(0, 100) > (JsonUtil.GetIntValue(File, "sl_multiorgasmchance") + ((OwnSkills[Stats.kLewd]*10) as int) - 10 * Orgasms)) || BaseSex != 1
		if (Utility.RandomInt(0, 100) > (JsonUtil.GetIntValue(File, "sl_multiorgasmchance") + ((OwnSkills[Stats.kLewd] * JsonUtil.GetIntValue(File, "sl_multiorgasmchance_curve")) as int) - 10 * Orgasms)) || BaseSex != 1
			;orgasm
			LastOrgasm = Math.Abs(Utility.GetCurrentRealTime())
			; Reset enjoyment build up, if using separate orgasms option
			if SeparateOrgasms
				BaseEnjoyment = BaseEnjoyment - Enjoyment
				BaseEnjoyment += Utility.RandomInt((BestRelation + 10), PapyrusUtil.ClampInt(((OwnSkills[Stats.kLewd]*1.5) as int) + (BestRelation + 10), 10, 35))
			endIf
			;reset slso enjoyment build up
			BonusEnjoyment = 0
		else
			;slso multiorgasm for females (rnd + lewdness), reset timer
			LastOrgasm = Math.Abs(Utility.GetCurrentRealTime() - 9)
		endIf
		
		; Send an orgasm event hook with actor and orgasm count
		int eid = ModEvent.Create("SexLabOrgasm")
		ModEvent.PushForm(eid, ActorRef)
		ModEvent.PushInt(eid, GetEnjoyment())
		ModEvent.PushInt(eid, Orgasms)
		ModEvent.Send(eid)
		
		; Send an slso separate orgasm event hook with actor and thread id
		if SeparateOrgasms
			int Seid = ModEvent.Create("SexLabOrgasmSeparate")
			if Seid
				ModEvent.PushForm(Seid, ActorRef)
				ModEvent.PushInt(Seid, Thread.tid)
				ModEvent.Send(Seid)
			endif
		endif

		TrackedEvent("Orgasm")
		Log(ActorName + "- Orgasms["+Orgasms+"] Enjoyment ["+Enjoyment+"] BaseEnjoyment["+BaseEnjoyment+"] FullEnjoyment["+ActorFullEnjoyment+"]")
		if Config.OrgasmEffects
			; Play SFX/Voice
			if !IsSilent
				if !IsFemale
					PlayLouder(Voice.GetSound(100, false), ActorRef, Config.VoiceVolume)
				;replace SL actor voice with SLSO, if voice options enabled in SLSO
				elseif ((JsonUtil.GetIntValue(File, "sl_voice_player") == 0 && IsPlayer) || (JsonUtil.GetIntValue(File, "sl_voice_npc") == 0 && !IsPlayer))
					PlayLouder(Voice.GetSound(100, false), ActorRef, Config.VoiceVolume)
				endIf
			endIf
			; PlayLouder(OrgasmFX, MarkerRef, Config.SFXVolume)
			; Apply cum to female positions from male position orgasm
			int i = Thread.ActorCount
			if i > 1 && Config.UseCum && (MalePosition || IsCreature) && (IsMale || IsCreature || (Config.AllowFFCum && IsFemale))
				if i == 2
					Thread.PositionAlias(IntIfElse(Position == 1, 0, 1)).ApplyCum()
				else
					while i > 0
						i -= 1
						if Position != i && Animation.IsCumSource(Position, i, Stage)
							Thread.PositionAlias(i).ApplyCum()
						endIf
					endWhile
				endIf
			endIf
		endIf
		if Config.VRIKwhiteout > 0.0 && IsPlayer
			float HoldTime = IntIfElse(Orgasms < 4, Orgasms, 3) + 1.0
			bool ko = false
			if PlayerRef.GetActorValuePercentage("Stamina") < 0.25
				ko = true
			endIf
			DoWhiteOut(2.0, HoldTime, Config.VRIKwhiteout, ko)
		elseIf Config.OrgasmEffects
			PlayLouder(OrgasmFX, MarkerRef, Config.SFXVolume)
		endIf
		Utility.WaitMenuMode(0.2)
		; VoiceDelay = 0.8
		RegisterForSingleUpdate(0.8)
	endFunction

	event ResetActor()
		ClearEvents()
		GoToState("Resetting")
		Log("Resetting!")
		; Update stats
		if IsSkilled
			Actor VictimRef = Thread.VictimRef
			if IsVictim
				VictimRef = ActorRef
			endIf
			
			sslActorStats.RecordThread(ActorRef, Gender, BestRelation, StartedAt, Utility.GetCurrentRealTime(), Utility.GetCurrentGameTime(), Thread.HasPlayer, VictimRef, Thread.Genders, Thread.SkillXP)
			Stats.AddPartners(ActorRef, Thread.Positions, Thread.Victims)
		endIf
		; Apply cum
		;/ int CumID = Animation.GetCum(Position)
		if CumID > 0 && !Thread.FastEnd && Config.UseCum && (Thread.Males > 0 || Config.AllowFFCum || Thread.HasCreature)
			ActorLib.ApplyCum(ActorRef, CumID)
		endIf /;
		; Tracked events
		TrackedEvent("End")
		StopAnimating(Thread.FastEnd, EndAnimEvent)
		RestoreActorDefaults()
		UnlockActor()
		; Unstrip items in storage, if any
		if !IsCreature && !ActorRef.IsDead()
			Unstrip()
			; Add back high heel effects
			if Config.RemoveHeelEffect
				; NiOverride High Heels
				if Config.HasNiOverride && NiOverride.RemoveNodeTransformPosition(ActorRef, false, IsFemale, "NPC", "SexLab.esm")
					NiOverride.UpdateNodeTransform(ActorRef, false, IsFemale, "NPC")
				endIf
			endIf
		endIf
		; Free alias slot
		Clear()
		GoToState("")
		Thread.SyncEventDone(kResetActor)
	endEvent
endState

state Resetting
	function ClearAlias()
	endFunction
	event OnUpdate()
	endEvent
	function Initialize()
	endFunction
endState

function SyncAll(bool Force = false)
endFunction

; ------------------------------------------------------- ;
; --- Actor Manipulation                              --- ;
; ------------------------------------------------------- ;

function StopAnimating(bool Quick = false, string ResetAnim = "IdleForceDefaultState")
	if !ActorRef
		return
	endIf
	; Disable free camera, if in it
	; if IsPlayer
	; 	MiscUtil.SetFreeCameraState(false)
	; endIf
	; Clear possibly troublesome effects
	ActorRef.StopTranslation()
	if !IsPlayer
		ActorRef.SetVehicle(none)
	endIf
	; Stop animevent
	if IsCreature
		; Reset creature idle
		Debug.SendAnimationEvent(ActorRef, "Reset")
		Debug.SendAnimationEvent(ActorRef, "ReturnToDefault")
		Debug.SendAnimationEvent(ActorRef, "FNISDefault")
		Debug.SendAnimationEvent(ActorRef, "IdleReturnToDefault")
		Debug.SendAnimationEvent(ActorRef, "ForceFurnExit")
		Debug.SendAnimationEvent(ActorRef, "ReturnDefaultState")
		if ResetAnim != "IdleForceDefaultState" && ResetAnim != ""
			ActorRef.Moveto(ActorRef)
			ActorRef.PushActorAway(ActorRef, 0.75)
		endIf
	else
		; Reset NPC/PC Idle Quickly
		Debug.SendAnimationEvent(ActorRef, ResetAnim)
		Utility.Wait(0.1)
		; Ragdoll NPC/PC if enabled and not in TFC
		if !Quick && ResetAnim != "" && DoRagdoll && (!IsPlayer || (IsPlayer && Game.GetCameraState() != 3))
			ActorRef.Moveto(ActorRef)
			ActorRef.PushActorAway(ActorRef, 0.1)
		endIf
	endIf
	PlayingSA = "SexLabSequenceExit1"
endFunction

function AttachMarker()
	if IsPlayer
		return
	endIf
	ActorRef.SetVehicle(MarkerRef)
	if AnimScale > 0.0
		ActorRef.SetScale(AnimScale)
	endIf
endFunction

function LockActor()
	if !ActorRef
		return
	endIf
	; Remove any unwanted combat effects
	ClearEffects()
	; Stop whatever they are doing
	; Debug.SendAnimationEvent(ActorRef, "IdleForceDefaultState")
	; Start DoNothing package
	ActorUtil.AddPackageOverride(ActorRef, Config.DoNothing, 100, 1)
	ActorRef.SetFactionRank(AnimatingFaction, 1)
	ActorRef.EvaluatePackage()
	; Disable movement
	if IsPlayer
		ActorRef.StopTranslation()
		if IsVictim && Config.DisablePlayer
			Thread.AutoAdvance = true
		else
			Thread.AutoAdvance = Config.AutoAdvance
			Thread.EnableHotkeys()
		endIf
		if !is3rdPerson
		; abMovement = true, abFighting = true, abCamSwitch = false, abLooking = false, abSneaking = false, abMenu = true, abActivate = true, abJournalTabs = false, aiDisablePOVType = 0
;	original SL	Game.DisablePlayerControls(true, true, false, false, false, false, false, false, 0)
			Game.EnablePlayerControls(true, false, false, true, false, true, false, true, 0)
			Game.DisablePlayerControls(false, true, true, false, true, false, true, false, 0)
			Game.SetPlayerAIDriven(true)
		; Enable hotkeys if needed, and disable autoadvance if not needed
			LockVRIK()
		else
			LockVRIK()
			Game.SetPlayerAIDriven(false)
			Game.EnablePlayerControls(true, false, false, true, false, true, false, true, 0)
			Game.DisablePlayerControls(false, true, true, false, true, false, true, false, 0)
			Utility.waitmenumode(2.0)
		endIf
	else
		ActorRef.SetRestrained(true)
		ActorRef.SetDontMove(true)
	endIf
	; Attach positioning marker
	if !MarkerRef
		MarkerRef = ActorRef.PlaceAtMe(Config.BaseMarker)
		int cycle
		while !MarkerRef.Is3DLoaded() && cycle < 50
			Utility.Wait(0.1)
			cycle += 1
		endWhile
		if cycle
			Log("Waited ["+cycle+"] cycles for MarkerRef["+MarkerRef+"]")
		endIf
	endIf
	MarkerRef.Enable()
	ActorRef.StopTranslation()
	MarkerRef.MoveTo(ActorRef)
	AttachMarker()
		
endFunction

function UnlockActor()
	if !ActorRef
		return
	endIf
	; Detach positioning marker
	ActorRef.StopTranslation()
	ActorRef.SetVehicle(none)
	; Remove from animation faction
	ActorRef.RemoveFromFaction(AnimatingFaction)
	ActorUtil.RemovePackageOverride(ActorRef, Config.DoNothing)
	ActorRef.SetFactionRank(AnimatingFaction, 0)
	ActorRef.EvaluatePackage()
	; Enable movement
	if IsPlayer
		Thread.DisableHotkeys()
		UnlockVRIK()
		; abMovement = true, abFighting = true, abCamSwitch = false, abLooking = false, abSneaking = false, abMenu = true, abActivate = true, abJournalTabs = false, aiDisablePOVType = 0
;		Game.EnablePlayerControls(true, true, false, false, false, false, false, false, 0)
		Game.EnablePlayerControls(true, true, true, false, true, false, true, false, 0)
		Game.SetPlayerAIDriven(false)
	else
		ActorRef.SetRestrained(false)
		ActorRef.SetDontMove(false)
	endIf
	bIsReady = false
endFunction

function LockVRIK()
	if Config.VRIKblackout
		SexLabUtil.FadeOut(45.0)
		blackout = true
	endIf
	if !is3rdPerson
		utility.SetIniBool("bDisablePlayerCollision:Havok",true)
		Config.NoCollision = true
		ActorLib.SetVrSettings(enabled=true, lockHeight=1, trackHands=Config.VRIKtrackHands, trackHead=Config.VRIKtrackHead as int, hideHead=Config.HideHeadDist, nearDistance=Config.NearDistance, lockHmdToBody=Config.lockHmdToBody as int,hmdTol=Config.HmdTol, hmdDis=Config.HmdDis, hmdSpd=Config.HmdSpd, thirdPerson=0)

		if !Config.lockHmdToBody
			AlignLock = 2.0
		endIf
	else
		if Config.AutoTFC
			utility.SetIniBool("bDisablePlayerCollision:Havok",true)
			Config.NoCollision = true
		else
			utility.SetIniBool("bDisablePlayerCollision:Havok",false)
			Config.NoCollision = false
		endIf
		ActorLib.SetVrSettings(enabled=true, lockHeight=Config.VRIKlockHeight as int, trackHands=0, trackHead=0, hideHead=2.0, nearDistance=Config.NearDistance, lockHmdToBody=0,hmdTol=500.0, hmdDis=500.0, hmdSpd=20.0, thirdPerson=1)
	endIf
endFunction

function UnlockVRIK()
	if is3rdPerson
		OffsetCoords(Loc, Center, Offsets)
		ActorRef.SetPosition(Loc[0], Loc[1], Loc[2]+10.0)
		Utility.WaitMenuMode(0.1)
	endIf
	utility.SetIniBool("bDisablePlayerCollision:Havok",false)
	Config.NoCollision = false
	ActorLib.SetVrSettings(enabled=false, lockHeight=-1, trackHands=-1, trackHead=-1, hideHead=-1, nearDistance=-1.0, lockHmdToBody=-1,hmdTol=-1.0, hmdDis=-1.0, hmdSpd=-1.0, thirdPerson=-1)
	AlignLock = 0.0
	if blackout
		SexLabUtil.FadeIn(3.0)
		blackout = false
	endIf
endFunction

event OnPlayerLoadGame()
	UnlockActor()
	RestoreActorDefaults()
	Initialize()
endEvent

function RestoreActorDefaults()
	; Make sure  have actor, can't afford to miss this block
	if !ActorRef
		ActorRef = GetReference() as Actor
		if !ActorRef
			return ; No actor, reset prematurely or bad call to alias
		endIf
	endIf	
	; Reset to starting scale
	if UseScale && ActorScale > 0.0
		ActorRef.SetScale(ActorScale)
	endIf
	if !IsCreature
		; Reset voicetype
		; if ActorVoice && ActorVoice != BaseRef.GetVoiceType()
		; 	BaseRef.SetVoiceType(ActorVoice)
		; endIf
		; Remove strapon
		if Strapon && !HadStrapon; && Strapon != HadStrapon
			ActorRef.RemoveItem(Strapon, 1, true)
		endIf
		; Reset expression
		ActorRef.ClearExpressionOverride()
		sslBaseExpression.ClearMFG(ActorRef)
	endIf
	; Player specific actions
	if IsPlayer
		; Remove player from frostfall exposure exception
		FormList FrostExceptions = Config.FrostExceptions
		if FrostExceptions
			FrostExceptions.RemoveAddedForm(Config.BaseMarker)
		endIf
	endIf
	; Clear from animating faction
	ActorRef.SetFactionRank(AnimatingFaction, -1)
	ActorRef.RemoveFromFaction(AnimatingFaction)
	ActorUtil.RemovePackageOverride(ActorRef, Config.DoNothing)
	ActorRef.EvaluatePackage()
	; Remove SOS erection
	Debug.SendAnimationEvent(ActorRef, "SOSFlaccid")
endFunction

function RefreshActor()
endFunction

; ------------------------------------------------------- ;
; --- Data Accessors                                  --- ;
; ------------------------------------------------------- ;

int function GetGender()
	return Gender
endFunction

function SetVictim(bool Victimize)
	Actor[] Victims = Thread.Victims
	; Make victim
	if Victimize && (!Victims || Victims.Find(ActorRef) == -1)
		Victims = PapyrusUtil.PushActor(Victims, ActorRef)
		Thread.Victims = Victims
		Thread.IsAggressive = true
	; Was victim but now isn't, update thread
	elseIf IsVictim && !Victimize
		Victims = PapyrusUtil.RemoveActor(Victims, ActorRef)
		Thread.Victims = Victims
		if !Victims || Victims.Length < 1
			Thread.IsAggressive = false
		endIf
	endIf
	IsVictim = Victimize
endFunction

bool function IsVictim()
	return IsVictim
endFunction

; SLSO
bool function IsCreature()
	return IsCreature
endFunction

bool function IsAggressor()
	return IsAggressor
endFunction

bool function IsSilent()
	return IsSilent
endFunction

string function GetActorName()
	return ActorName
endFunction

int function GetFullEnjoyment()
	return ActorFullEnjoyment
endFunction

float function GetFullEnjoymentMod()
	String File = "/SLSO/Config.json"
	; VRIK.VrikLog(Utility.GetCurrentRealTime()+" ========== " + ActorName + " GetFullEnjoyment() - Mas=" + MasturbationMod + "; Exh=" + ExhibitionistMod + "; Gen=" + GenderMod + "; Aro=" + slaActorArousalMod + "; ==========")
	return 	100*MasturbationMod/ExhibitionistMod/GenderMod*slaActorArousalMod
endFunction

int function CalculateFullEnjoyment()
	;this can be very script heavy, don't call it unless you absolutely have to, use GetFullEnjoyment()
	int slaActorArousal = 0
	String File = "/SLSO/Config.json"

	if JsonUtil.GetIntValue(File, "sl_sla_arousal") == 2
		if slaArousal != none
			slaActorArousal = ActorRef.GetFactionRank(slaArousal)
		endIf
		if slaActorArousal < 1
			slaActorArousal = 1
		endIf
	endIf
	if JsonUtil.GetIntValue(File, "sl_sla_arousal") == 3
		if slaArousal != none
			slaActorArousalMod = (ActorRef.GetFactionRank(slaArousal) as float) * 2 / 100
			if slaActorArousalMod < 0.0
				slaActorArousalMod = 0.0
			endIf
		else
				slaActorArousalMod = 1
		endIf
	endIf

	int FullEnjoyment = (GetEnjoyment() + BaseEnjoyment + slaActorArousal + BonusEnjoyment)
	
	; realtime exhibitionism detection, very script heavy
	ExhibitionistMod = 1
	if !IsCreature
		if JsonUtil.GetIntValue(File, "sl_exhibitionist") == 2
			Cell akTargetCell = ActorRef.GetParentCell()
			int iRef = 0
			slaExhibitionistNPCCount = 0
			while iRef <= akTargetCell.getNumRefs(43) && slaExhibitionistNPCCount < 6 ;GetType() 62-char,44-lvchar,43-npc
				Actor aNPC = akTargetCell.getNthRef(iRef, 43) as Actor
				If aNPC!= none && aNPC.GetDistance(ActorRef) < 1000 && aNPC != ActorRef && aNPC.HasLOS(ActorRef)
					slaExhibitionistNPCCount += 1
				EndIf
				iRef = iRef + 1
			endWhile
			if bslaExhibitionist || OwnSkills[Stats.kLewd] > 5
				slaExhibitionistNPCCount = PapyrusUtil.ClampInt(slaExhibitionistNPCCount, 0, 7)
				;ExhibitionistMod = (3 - 0.4 * slaExhibitionistNPCCount)
				ExhibitionistMod =  (1.6 - 0.2 * slaExhibitionistNPCCount)
			elseif slaExhibitionistNPCCount > 1 && !IsAggressor
				ExhibitionistMod = (1 + 0.2 * slaExhibitionistNPCCount)
			endif
		endif
	endif
	;set agressor arousal modifier to 100% so we dont get stuck in loop if animation requires aggressor orgasm to finish
	if IsAggressor && JsonUtil.GetIntValue(File, "condition_aggressor_orgasm") == 1
		if slaActorArousalMod < 1
			slaActorArousalMod = 1
		endIf
	endIf

	GenderMod = 1
	if BaseSex == 0
		sl_enjoymentrate = JsonUtil.GetFloatValue(File, "sl_enjoymentrate_male", missing = 1)
		if JsonUtil.GetIntValue(File, "condition_male_orgasm_penalty") == 1
			;male wont be able to orgasm 2nd time if slso game() and sla disabled
			
			;can probably be broken(not refreshed) by manually changing position/animation
			; probably no one will notice so w/e
			; -- why would position matter? --
			; if (Position == 0 && !(Animation.HasTag("Anal") || Animation.HasTag("Fisting"))) || Position != 0
				GenderMod = (1 + GetOrgasmCount()*2)
			; endif
		endif
	else
		sl_enjoymentrate = JsonUtil.GetFloatValue(File, "sl_enjoymentrate_female", missing = 1)
	endif

	if  EstrusForcedEnjoymentMods
		ActorFullEnjoyment = (FullEnjoyment * JsonUtil.GetFloatValue(File, "sl_estrusforcedenjoyment")) as int
	else
		ActorFullEnjoyment = (FullEnjoyment * MasturbationMod / ExhibitionistMod / GenderMod * sl_enjoymentrate * slaActorArousalMod) as int
	endIf
	return ActorFullEnjoyment
endFunction




function BonusEnjoyment(actor Ref = none, int experience = 0)
	if self.GetState() == "Animating"
		if experience < 0
			;reduce enjoyment by fixed value
			BonusEnjoyment += experience
			if BonusEnjoyment < 0
				BonusEnjoyment = 0
			endIf
			;Log("reduce BonusEnjoyment["+BonusEnjoyment+"] experience["+experience+"]")
		elseif Ref == ActorRef && experience > 0
			;increase enjoyment by fixed value
			BonusEnjoyment += experience
			;Log("increase BonusEnjoyment["+BonusEnjoyment+"] experience["+experience+"]")
		elseif Ref == ActorRef || Thread.ActorCount != 2
			;increase own enjoyment
			int slaActorArousal = 0
			String File = "/SLSO/Config.json"
			if JsonUtil.GetIntValue(File, "sl_sla_arousal") == 1
				if slaArousal != none
					slaActorArousal = ActorRef.GetFactionRank(slaArousal)
				endIf
				if slaActorArousal < 0
					slaActorArousal = 0
				endIf
			endIf
			slaActorArousal = PapyrusUtil.ClampInt(slaActorArousal/20, 1, 5)
			;Log("SLArousal mod["+slaActorArousal+"]"+"] BonusEnjoyment["+(BonusEnjoyment+slaActorArousal)+"] experience["+experience+"]")
			if BaseSex == 0
				BonusEnjoyment	+=slaActorArousal
			elseif JsonUtil.GetIntValue(File, "condition_female_orgasm_bonus") != 1
				BonusEnjoyment	+=slaActorArousal
			else
				BonusEnjoyment	+=slaActorArousal + GetOrgasmCount()
			endif
			;Log(" BonusEnjoyment from self/other actor or animation has more than 2 actors: increase own enjoyment")
		elseif Thread.ActorCount == 2
			;increase partner enjoyment, + fixed value
			sslActorAlias ak = Thread.ActorAlias(Thread.Positions[sslUtility.IndexTravel(Position, Thread.ActorCount)])
			if ak
			   ak.BonusEnjoyment(ak.GetActorRef(), experience)
				;Log(" BonusEnjoyment triggered, sending event to other actor")
			endIf
		else
			Log(" SLSO BonusEnjoyment: Something went wrong")
		endIf
	endIf
endFunction

function Orgasm(float experience = 0.0)
	if experience == -2
		LastOrgasm = Math.Abs(RealTime[0] - 11)
		DoOrgasm(true)
	elseif ActorFullEnjoyment >= 90
		if experience == -1
			LastOrgasm = Math.Abs(RealTime[0] - 11)
		endIf
		if Math.Abs(RealTime[0] - LastOrgasm) > 10.0
			OrgasmEffect()
		endIf
	endIf
endFunction

function HoldOut(float experience = 0.0)
	if Position == 0
		if  IsFemale 
			if (Animation.HasTag("Vaginal" || Animation.HasTag("Fisting") || Animation.HasTag("69")))
				LastOrgasm = Math.Abs(RealTime[0] - 8 + OwnSkills[Stats.kVaginal] + experience)
				BonusEnjoyment(ActorRef, (- 1 - OwnSkills[Stats.kVaginal]) as int)
			elseif(Animation.HasTag("Anal"))
				LastOrgasm = Math.Abs(RealTime[0] - 8 + OwnSkills[Stats.kAnal] + experience)
				BonusEnjoyment(ActorRef, (-1 - OwnSkills[Stats.kAnal]) as int)
			else
				LastOrgasm = Math.Abs(RealTime[0] - 8 + OwnSkills[Stats.kLewd] + experience)
				BonusEnjoyment(ActorRef, -1 - OwnSkills[Stats.kLewd] as int)
			endIf
		elseif IsMale
			if (Animation.HasTag("Anal") || Animation.HasTag("Fisting"))
				LastOrgasm = Math.Abs(RealTime[0] - 8 + OwnSkills[Stats.kAnal] + experience)
				BonusEnjoyment(ActorRef, (-1 - OwnSkills[Stats.kAnal]) as int)
			else
				LastOrgasm = Math.Abs(RealTime[0] - 8 + OwnSkills[Stats.kLewd] + experience)
				BonusEnjoyment(ActorRef, -1 - OwnSkills[Stats.kLewd] as int)
			endIf
		endIf
	else
		LastOrgasm = Math.Abs(RealTime[0] - 8 + OwnSkills[Stats.kLewd] + experience)
		BonusEnjoyment(ActorRef, -1 - OwnSkills[Stats.kLewd] as int)
	endIf
endFunction

int function GetOrgasmCount()
	if !ActorRef
		Orgasms = 0
	endIf
	return Orgasms
endFunction

function SetOrgasmCount(int SetOrgasms = 0)
	if SetOrgasms >=0
		Orgasms = SetOrgasms
	endIf
endFunction

; !SLSO

string function GetActorKey()
	return ActorKey
endFunction

function SetAdjustKey(string KeyVar)
	if ActorRef
		AdjustKey = KeyVar
		Position  = Thread.Positions.Find(ActorRef)
	endIf
endfunction

int function GetEnjoyment()
	if Config.HasSLSO
		return GetEnjoymentSLSO()
	endIf
	
	if !ActorRef
		Enjoyment = 0
	elseif !IsSkilled
		Enjoyment = (PapyrusUtil.ClampFloat(((RealTime[0] - StartedAt) + 1.0) / 5.0, 0.0, 40.0) + ((Stage as float / StageCount as float) * 60.0)) as int
	else
		if Position == 0
			Thread.RecordSkills()
			Thread.SetBonuses()
		endIf
		Enjoyment = BaseEnjoyment + CalcEnjoyment(SkillBonus, Skills, LeadIn, IsFemale, (RealTime[0] - StartedAt), Stage, StageCount)
		if Enjoyment < 0
			Enjoyment = 0
		elseIf Enjoyment > 100
			Enjoyment = 100
		endIf
		; Log("Enjoyment["+Enjoyment+"] / BaseEnjoyment["+BaseEnjoyment+"] / FullEnjoyment["+(Enjoyment - BaseEnjoyment)+"]")
	endIf
	return Enjoyment - BaseEnjoyment
endFunction
int function GetEnjoymentSLSO()
	String File = "/SLSO/Config.json"
	if !ActorRef
		Enjoyment = 0
	elseif !IsSkilled
		;run default sexlab enjoyment if: enabled in slso mcm, more than 2 actors, thread has no player or npc_game(), game() disabled
		if SLSOGetEnjoymentCheck1
			if SLSOGetEnjoymentCheck2
				Enjoyment = (PapyrusUtil.ClampFloat(((RealTime[0] - StartedAt) + 1.0) / 5.0, 0.0, 40.0) + ((Stage as float / StageCount as float) * 60.0)) as int
			else
				Enjoyment = (PapyrusUtil.ClampFloat(((RealTime[0] - StartedAt) + 1.0) / 5.0, 0.0, 40.0)) as int
			endIf
		endIf
	else
		if Position == 0
			Thread.RecordSkills()
			Thread.SetBonuses()
		endIf
		if SLSOGetEnjoymentCheck1
			if SLSOGetEnjoymentCheck2
				Enjoyment = BaseEnjoyment + CalcEnjoyment(SkillBonus, Skills, LeadIn, IsFemale, (RealTime[0] - StartedAt), Stage, StageCount)
			else
				Enjoyment = BaseEnjoyment + CalcEnjoyment(SkillBonus, Skills, LeadIn, IsFemale, (RealTime[0] - StartedAt), 1, StageCount)
			endIf
			;Log("Enjoyment["+Enjoyment+"] / BaseEnjoyment["+BaseEnjoyment+"] / FullEnjoyment["+(Enjoyment - BaseEnjoyment)+"]")
			if Enjoyment < 0
				Enjoyment = 0
			elseIf Enjoyment > 100
				Enjoyment = 100
			endIf
		endIf
	endIf
	return Enjoyment - BaseEnjoyment
endFunction

function ApplyCum()
	if ActorRef
		int CumID = Animation.GetCumID(Position, Stage)
		if CumID > 0
			ActorLib.ApplyCum(ActorRef, CumID)
		endIf
	endIf
endFunction

function DisableOrgasm(bool bNoOrgasm)
	if ActorRef
		NoOrgasm = bNoOrgasm
	endIf
endFunction

bool function IsOrgasmAllowed()
	return !NoOrgasm && !Thread.DisableOrgasms
endFunction

bool function NeedsOrgasm()
	return GetEnjoyment() >= 100 && Enjoyment >= 100
endFunction

int function GetPain()
	if !ActorRef
		return 0
	endIf
	float Pain = Math.Abs(100.0 - PapyrusUtil.ClampFloat(GetEnjoyment() as float, 1.0, 99.0))
	if IsVictim
		Pain *= 1.5
	elseIf Animation.HasTag("Aggressive") || Animation.HasTag("Rough")
		Pain *= 0.8
	else
		Pain *= 0.3
	endIf
	return PapyrusUtil.ClampInt(Pain as int, 0, 100)
endFunction

function SetVoice(sslBaseVoice ToVoice = none, bool ForceSilence = false)
	IsForcedSilent = ForceSilence
	if ToVoice && IsCreature == ToVoice.Creature
		Voice = ToVoice
	endIf
endFunction

sslBaseVoice function GetVoice()
	return Voice
endFunction

function SetExpression(sslBaseExpression ToExpression)
	if ToExpression
		Expression = ToExpression
	endIf
endFunction

sslBaseExpression function GetExpression()
	return Expression
endFunction

function SetStartAnimationEvent(string EventName, float PlayTime)
	StartAnimEvent = EventName
	StartWait = PapyrusUtil.ClampFloat(PlayTime, 0.1, 10.0)
endFunction

function SetEndAnimationEvent(string EventName)
	EndAnimEvent = EventName
endFunction

bool function IsUsingStrapon()
	return Strapon && ActorRef.IsEquipped(Strapon)
endFunction

function ResolveStrapon(bool force = false)
	if Strapon
		if UseStrapon && !ActorRef.IsEquipped(Strapon)
			ActorRef.EquipItem(Strapon, true, true)
		elseIf !UseStrapon && ActorRef.IsEquipped(Strapon)
			ActorRef.UnequipItem(Strapon, true, true)
		endIf
	endIf
endFunction

function EquipStrapon()
	if Strapon && !ActorRef.IsEquipped(Strapon)
		ActorRef.EquipItem(Strapon, true, true)
	endIf
endFunction

function UnequipStrapon()
	if Strapon && ActorRef.IsEquipped(Strapon)
		ActorRef.UnequipItem(Strapon, true, true)
	endIf
endFunction

function SetStrapon(Form ToStrapon)
	if Strapon && !HadStrapon
		ActorRef.RemoveItem(Strapon, 1, true)
	endIf
	Strapon = ToStrapon
	if GetState() == "Animating"
		SyncThread()
	endIf
endFunction

Form function GetStrapon()
	return Strapon
endFunction

bool function PregnancyRisk()
	int cumID = Animation.GetCumID(Position, Stage)
	return cumID > 0 && (cumID == 1 || cumID == 4 || cumID == 5 || cumID == 7) && IsFemale && !MalePosition && Thread.IsVaginal
endFunction

function OverrideStrip(bool[] SetStrip)
	if SetStrip.Length != 33
		Thread.Log("Invalid strip override bool[] - Must be length 33 - was "+SetStrip.Length, "OverrideStrip()")
	else
		StripOverride = SetStrip
	endIf
endFunction

bool function ContinueStrip(Form ItemRef, bool DoStrip = true)
	return ItemRef && ((StorageUtil.FormListHas(none, "AlwaysStrip", ItemRef) || SexLabUtil.HasKeywordSub(ItemRef, "AlwaysStrip")) \
		|| (DoStrip && !(StorageUtil.FormListHas(none, "NoStrip", ItemRef) || SexLabUtil.HasKeywordSub(ItemRef, "NoStrip")))) 
endFunction

function Strip()
	if !ActorRef || IsCreature
		return
	endIf
	; Start stripping animation
	if DoUndress
		Debug.SendAnimationEvent(ActorRef, "Arrok_Undress_G"+BaseSex)
		NoUndress = true
	endIf
	; Select stripping array
	bool[] Strip
	if StripOverride.Length == 33
		Strip = StripOverride
	else
		Strip = Config.GetStrip(IsFemale, Thread.UseLimitedStrip(), IsType[0], IsVictim)
	endIf
	; Log("Strip: "+Strip)
	; Stripped storage
	Form ItemRef
	Form[] Stripped = new Form[34]
	; Right hand
	ItemRef = ActorRef.GetEquippedObject(1)
	if ContinueStrip(ItemRef, Strip[32])
		Stripped[33] = ItemRef
		ActorRef.UnequipItemEX(ItemRef, 1, false)
		StorageUtil.SetIntValue(ItemRef, "Hand", 1)
	endIf
	; Left hand
	ItemRef = ActorRef.GetEquippedObject(0)
	if ContinueStrip(ItemRef, Strip[32])
		Stripped[32] = ItemRef
		ActorRef.UnequipItemEX(ItemRef, 2, false)
		StorageUtil.SetIntValue(ItemRef, "Hand", 2) 
	endIf
	; Strip armor slots
	int i = 31
	while i >= 0
		; Grab item in slot
		ItemRef = ActorRef.GetWornForm(Armor.GetMaskForSlot(i + 30))
		if ContinueStrip(ItemRef, Strip[i])
			ActorRef.UnequipItemEX(ItemRef, 0, false)
			Stripped[i] = ItemRef
		endIf
		; Move to next slot
		i -= 1
	endWhile
	; Equip the nudesuit
	if Strip[2] && ((Gender == 0 && Config.UseMaleNudeSuit) || (Gender == 1 && Config.UseFemaleNudeSuit))
		ActorRef.EquipItem(Config.NudeSuit, true, true)
	endIf
	; Store stripped items
	Equipment = PapyrusUtil.MergeFormArray(Equipment, PapyrusUtil.ClearNone(Stripped), true)
	Log("Equipment: "+Equipment)
endFunction

function UnStrip()
 	if !ActorRef || IsCreature || Equipment.Length == 0
 		return
 	endIf
	; Remove nudesuit if present
	if ActorRef.GetItemCount(Config.NudeSuit) > 0
		ActorRef.RemoveItem(Config.NudeSuit, ActorRef.GetItemCount(Config.NudeSuit), true)
	endIf
	; Continue with undress, or am I disabled?
 	if !DoRedress
 		return ; Fuck clothes, bitch.
 	endIf
 	; Equip Stripped
 	int i = Equipment.Length
 	while i
 		i -= 1
 		if Equipment[i]
 			int hand = StorageUtil.GetIntValue(Equipment[i], "Hand", 0)
 			if hand != 0
	 			StorageUtil.UnsetIntValue(Equipment[i], "Hand")
	 		endIf
	 		ActorRef.EquipItemEx(Equipment[i], hand, false)
  		endIf
 	endWhile
endFunction

bool NoRagdoll
bool property DoRagdoll hidden
	bool function get()
		if NoRagdoll
			return false
		endIf
		return !NoRagdoll && Config.RagdollEnd
	endFunction
	function set(bool value)
		NoRagdoll = !value
	endFunction
endProperty

bool NoUndress
bool property DoUndress hidden
	bool function get()
		if NoUndress
			return false
		endIf
		return Config.UndressAnimation
	endFunction
	function set(bool value)
		NoUndress = !value
	endFunction
endProperty

bool NoRedress
bool property DoRedress hidden
	bool function get()
		if NoRedress || (IsVictim && !Config.RedressVictim)
			return false
		endIf
		return !IsVictim || (IsVictim && Config.RedressVictim)
	endFunction
	function set(bool value)
		NoRedress = !value
	endFunction
endProperty

int PathingFlag
function ForcePathToCenter(bool forced)
	PathingFlag = (forced as int)
endFunction
function DisablePathToCenter(bool disabling)
	PathingFlag = IntIfElse(disabling, -1, (PathingFlag == 1) as int)
endFunction
bool property DoPathToCenter
	bool function get()
		return (PathingFlag == 0 && Config.DisableTeleport) || PathingFlag == 1
	endFunction
endProperty

function RefreshExpression()
	if !ActorRef || IsCreature
		; Do nothing
	elseIf OpenMouth
		sslBaseExpression.OpenMouth(ActorRef)
	else
		if Expression
			sslBaseExpression.CloseMouth(ActorRef)
			if Config.HasSLSO
				Expression.Apply(ActorRef, ActorFullEnjoyment, BaseSex)
			else
				Expression.Apply(ActorRef, Enjoyment, BaseSex)
			endIf
		elseIf sslBaseExpression.IsMouthOpen(ActorRef)
			sslBaseExpression.CloseMouth(ActorRef)			
		endIf
	endIf
endFunction


; ------------------------------------------------------- ;
; --- System Use                                      --- ;
; ------------------------------------------------------- ;

Armor function GetSmpItem()
	int i
	int Slot = 0x01
	Armor si = none
	while i < 32
		si = ActorRef.GetWornForm(Slot) as armor
		if si
			String s = si.GetName()
			if StringUtil.Find(s, "3BBB Body SMP") != -1
				return si
			endIf
		endIf
		Slot *= 2
		i    += 1
	endWhile
	return none
endFunction

function EnableHands(int mode, int right, int left)
	VRIK.VrikSetSetting("enableInteractiveHands", 6)
	VRIK.VrikSetSetting("enableLeftArm", 1)
	VRIK.VrikSetSetting("enableRightArm", 1)
	VRIK.VrikSetSetting("enableInteractiveHands", mode)	
	VRIK.VrikSetSetting("enableLeftArm", left)
	VRIK.VrikSetSetting("enableRightArm", right)
endFunction

function TrackedEvent(string EventName)
	if IsTracked
		Thread.SendTrackedEvent(ActorRef, EventName)
	endif
endFunction

function ClearEffects()
	ClearEffectsOnActor(ActorRef)
endFunction

function ClearEffectsOnActor(Actor actorToClear)
	if actorToClear.IsInCombat()
		actorToClear.StopCombat()
	endIf
	if actorToClear.IsWeaponDrawn()
		actorToClear.SheatheWeapon()
	endIf
	if actorToClear.IsSneaking()
		actorToClear.StartSneaking()
	endIf
	actorToClear.ClearKeepOffsetFromActor()
endFunction

int property kPrepareActor = 0 autoreadonly hidden
int property kSyncActor    = 1 autoreadonly hidden
int property kResetActor   = 2 autoreadonly hidden
int property kRefreshActor = 3 autoreadonly hidden
int property kStartup      = 4 autoreadonly hidden


function RegisterEvents()
	string e = Thread.Key("")
	; Quick Events
	RegisterForModEvent(e+"Animate", "SendAnimation")
	RegisterForModEvent(e+"Orgasm", "OrgasmEffect")
	RegisterForModEvent(e+"Strip", "Strip")
	; Sync Events
	RegisterForModEvent(e+"Prepare", "PrepareActor")
	RegisterForModEvent(e+"Sync", "SyncActor")
	RegisterForModEvent(e+"Reset", "ResetActor")
	RegisterForModEvent(e+"Refresh", "RefreshActor")
	RegisterForModEvent(e+"Startup", "StartAnimating")
endFunction

function ClearEvents()
	UnregisterForUpdate()
	string e = Thread.Key("")
	; Quick Events
	UnregisterForModEvent(e+"Animate")
	UnregisterForModEvent(e+"Orgasm")
	UnregisterForModEvent(e+"Strip")
	; Sync Events
	UnregisterForModEvent(e+"Prepare")
	UnregisterForModEvent(e+"Sync")
	UnregisterForModEvent(e+"Reset")
	UnregisterForModEvent(e+"Refresh")
	UnregisterForModEvent(e+"Startup")
endFunction

bool function is3rdPerson()
	return is3rdPerson
endFunction

function Switch3rdPerson()
	is3rdPerson = !is3rdPerson
	if is3rdPerson
			EnableHands(0, 0, 0)
			VRIK.VrikSetSetting("enableHead", 0)
			VRIK.VrikSetSetting("hidePlayerHeadDistance", 2.0)
			VRIK.VrikSetSetting("lockHmdMinThreshold", 500)
			VRIK.VrikSetSetting("lockHmdMaxThreshold", 500)
			VRIK.VrikSetSetting("lockHmdSpeed", 60)
			VRIK.VrikSetSetting("lockHeightToBody", Config.VRIKlockHeight as int)
			snap()
			AlignLock = 0.0
			VRIK.VrikSetSetting("lockHmdToBody", 0)
			if Config.AutoTFC
				utility.SetIniBool("bDisablePlayerCollision:Havok",true)
				Config.NoCollision = true
			else
				utility.SetIniBool("bDisablePlayerCollision:Havok",false)
				Config.NoCollision = false
			endIf
			Game.EnablePlayerControls(true, false, false, true, false, true, false, true, 0)
			Game.SetPlayerAIDriven(false)
	else
			Game.EnablePlayerControls(true, false, false, true, false, true, false, true, 0)
			Game.DisablePlayerControls(false, true, true, false, true, false, true, false, 0)
			Game.SetPlayerAIDriven(true)
			utility.SetIniBool("bDisablePlayerCollision:Havok",true)
			Config.NoCollision = true
			VRIK.VrikSetSetting("hidePlayerHeadDistance", Config.HideHeadDist)
			VRIK.VrikSetSetting("lockHeightToBody", 1)
			VRIK.VrikSetSetting("enableHead", Config.VRIKtrackHead as int)
			VRIK.VrikSetSetting("lockHmdToBody", 1)
			
			if Config.lockHmdToBody
				if Config.VRIKtrackHands > 0
					EnableHands(Config.VRIKtrackHands - 1, 1, 1)
				else
					EnableHands(0, 0, 0)
				endif 
				VRIK.VrikSetSetting("lockHmdMinThreshold", Config.HmdDis)
				VRIK.VrikSetSetting("lockHmdMaxThreshold", Config.HmdTol)
				VRIK.VrikSetSetting("lockHmdSpeed", Config.HmdSpd)
				AlignLock = 0.0
			else
				EnableHands(0, 0, 0)
				VRIK.VrikSetSetting("enableHead", 0)
				VRIK.VrikSetSetting("lockHmdMinThreshold", 0)
				VRIK.VrikSetSetting("lockHmdMaxThreshold", 0)
				VRIK.VrikSetSetting("lockHmdSpeed", 150)
				AlignLock = 3.0
			endIf
			snap()
	endIf
endFunction


function Initialize()
	; Clear actor
	if ActorRef
		; Stop events
		ClearEvents()
		; RestoreActorDefaults()
		; Remove nudesuit if present
		if ActorRef.GetItemCount(Config.NudeSuit) > 0
			ActorRef.RemoveItem(Config.NudeSuit, ActorRef.GetItemCount(Config.NudeSuit), true)
		endIf
	endIf
	; Delete positioning marker
	if MarkerRef
		MarkerRef.Disable()
		MarkerRef.Delete()
	endIf
	; Forms
	ActorRef       = none
	MarkerRef      = none
	HadStrapon     = none
	Strapon        = none
	HDTHeelSpell   = none
	; Voice
	Voice          = none
	ActorVoice     = none
	IsForcedSilent = false
	; Expression
	Expression     = none
	; Flags
	NoRagdoll      = false
	NoUndress      = false
	NoRedress      = false
	NoOrgasm       = false
	; Integers
	Orgasms        = 0
	BestRelation   = 0
	BaseEnjoyment  = 0
	Enjoyment      = 0
	PathingFlag    = 0
	; Floats
	LastOrgasm     = 0.0
	ActorScale     = 0.0
	AnimScale      = 0.0
	StartWait      = 0.1
	; Strings
	EndAnimEvent   = "IdleForceDefaultState"
	StartAnimEvent = ""
	ActorKey       = ""
	PlayingSA      = ""
	CurrentSA      = ""
	; Storage
	StripOverride  = Utility.CreateBoolArray(0)
	Equipment      = Utility.CreateFormArray(0)
	; Make sure alias is emptied
	
	if Config.HasSLSO
		; Flags
		EstrusForcedEnjoymentMods = false
		bslaExhibitionist    = false
		; Integers
		BonusEnjoyment      = 0
		ActorFullEnjoyment      = 0
		slaExhibitionistNPCCount      = 0
		; Floats
		MasturbationMod     = 1.0
		slaActorArousalMod  = 1.0
		ExhibitionistMod    = 1.0
		GenderMod     = 1.0
		; Factions
		slaArousal 	         = None
		slaExhibitionist     = None
		; Keywords
		zadDeviousBelt = None
	endIf
	TryToClear()
endFunction

function Setup()
	; Reset function Libraries - SexLabQuestFramework
	if !Config || !ActorLib || !Stats
		Form SexLabQuestFramework = Game.GetFormFromFile(0xD62, "SexLab.esm")
		if SexLabQuestFramework
			Config   = SexLabQuestFramework as sslSystemConfig
			ActorLib = SexLabQuestFramework as sslActorLibrary
			Stats    = SexLabQuestFramework as sslActorStats
		endIf
	endIf
	PlayerRef = Game.GetPlayer()
	Thread    = GetOwningQuest() as sslThreadController
	OrgasmFX  = Config.OrgasmFX
	DebugMode = Config.DebugMode
	AnimatingFaction = Config.AnimatingFaction
endFunction

function Log(string msg, string src = "")
	msg = "ActorAlias["+ActorName+"] "+src+" - "+msg
	Debug.Trace("SEXLAB - " + msg)
	if DebugMode
		SexLabUtil.PrintConsole(msg)
		Debug.TraceUser("SexLabDebug", msg)
	endIf
endFunction

function PlayLouder(Sound SFX, ObjectReference FromRef, float Volume)
	if SFX && FromRef && Volume > 0.0
		if Volume > 0.5
			Sound.SetInstanceVolume(SFX.Play(FromRef), 1.0)
		else
			Sound.SetInstanceVolume(SFX.Play(FromRef), Volume)
		endIf
	endIf
endFunction

; ------------------------------------------------------- ;
; --- State Restricted                                --- ;
; ------------------------------------------------------- ;

; Ready
function PrepareActor()
endFunction
function PathToCenter()
endFunction
; Animating
function StartAnimating()
endFunction
function SyncActor()
endFunction
function SyncThread()
endFunction
function SyncLocation(bool Force = false)
endFunction
function RefreshLoc()
endFunction
function Snap()
endFunction
event OnTranslationComplete()
endEvent
function OrgasmEffect()
endFunction
function DoOrgasm(bool Forced = false)
endFunction
function DoOrgasmSLSO(bool Forced = false)
endFunction
event ResetActor()
endEvent
;/ function RefreshActor()
endFunction /;
event OnOrgasm()
	OrgasmEffect()
endEvent
event OrgasmStage()
	OrgasmEffect()
endEvent

Function DoWhiteOut(float FadeTime = 1.0, float HoldTime = 1.0, float mode = 2.0, bool ko = false)
	if !IsPlayer
		whiteout = false
		return
	endIf
	if mode == 1.0 ; mode 1
		Game.FadeOutGame(true, ko, 0.0, 2.5)
		Utility.WaitMenuMode(1.2)
		if Config.OrgasmEffects
			PlayLouder(OrgasmFX, MarkerRef, Config.SFXVolume)
		endIf
		Game.FadeOutGame(false, false, 1.0, 2.5)
	elseIf mode == 2.0 ; mode 2
		Game.FadeOutGame(true, ko, 0.0, FadeTime)
		Utility.WaitMenuMode(FadeTime*0.8)
		if Config.OrgasmEffects
			PlayLouder(OrgasmFX, MarkerRef, Config.SFXVolume)
		endIf
		Game.FadeOutGame(false, false, HoldTime+FadeTime*0.2, FadeTime)
	elseIf mode > 2.0 ; mode 3+
		Game.FadeOutGame(true, ko, 0.0, 1.0)
		Utility.WaitMenuMode(0.2)
		float f = mode as int
		while f > 0.0
			f -= 1.0
			Game.FadeOutGame(true, (ko && f == 0.0), 0.1, 0.5)
			Utility.WaitMenuMode(0.4)
			if Config.OrgasmEffects
				PlayLouder(OrgasmFX, MarkerRef, Config.SFXVolume)
			endIf
			Game.FadeOutGame(false, (ko && f == 0.0), 1.0, 1.0)
			Utility.WaitMenuMode(1.4)
		endWhile
	endIf ; end mode
	whiteout = false
endFunction

function MoveMyself(float[] Pos, float[] Mrk, bool p = true, bool m = true, float spd = 0.0, float ang = 0.0, float offset = 0.0)

	if m
		ActorRef.SetVehicle(none)
		MarkerRef.SetPosition(Mrk[0], Mrk[1], Mrk[2])
		MarkerRef.SetAngle(Mrk[3], Mrk[4], Mrk[5])
		AttachMarker()
	endIf	

	if !p
		return
	endIf
	
	if IsPlayer
		VRIK.VrikSetSetting("lockRotationAngle", pos[5])
		if !is3rdPerson
			VRIK.VrikSetSetting("rotateHmdToBodySeconds", 2.0)
		endIf
		VRIK.VrikSetSetting("lockPositionX", Pos[0])
		VRIK.VrikSetSetting("lockPositionY", Pos[1])
		VRIK.VrikSetSetting("lockPositionZ", Pos[2])
		VRIK.VrikSetSetting("lockPosition", 2.0 )
		if !Config.lockHmdToBody && !is3rdPerson
			VRIK.VrikSetSetting("lockHmdToBody", 1)
			if AlignLock < 2.0
				AlignLock = 2.0
			endIf
		endIf
		return
	endIf

	float vang = pos[5] + offset
	if vang < 0
		vang += 360.0
	elseIf vang > 360.0
		vang -= 360.0
	endIf

	if spd == 0.0
		ActorRef.SetPosition(Pos[0], Pos[1], Pos[2])
		ActorRef.SetAngle(Pos[3], Pos[4], vang)
	else
		ActorRef.TranslateTo(Pos[0], Pos[1], Pos[2], Pos[3], Pos[4], vang, spd, ang)
	endIf
endFunction

float function MyAngle(Actor akActor1, ObjectReference akActor2)
	if !akActor1 || !akActor2
		return 0.0
	endIf
	float a1 = akActor1.GetAngleZ()
	float a2 = akActor2.GetAngleZ()
	float d = Math.abs(a1-a2)
	if d > 180.0
		d = 360.0 - d
	endIf
	return d
endFunction

float function MyDistance(Actor akActor1, ObjectReference akActor2, bool z = false)
	if !akActor1 || !akActor2
		return 0.0
	endIf
	float distance
	Float dx = akActor1.GetPositionX() - akActor2.GetPositionX()
	Float dy = akActor1.GetPositionY() - akActor2.GetPositionY()
	if z
		Float dz = akActor1.GetPositionZ() - akActor2.GetPositionZ()
		distance = Math.sqrt(dx*dx + dy*dy + dz*dz)
	else
		distance = Math.sqrt(dx*dx + dy*dy)
	endIf
	return distance
endFunction

function OffsetCoords(float[] Output, float[] CenterCoords, float[] OffsetBy) global native

bool function IsInPosition(Actor CheckActor, ObjectReference CheckMarker, float maxdistance = 30.0) global native

bool function InPosition(Actor CheckActor, ObjectReference CheckMarker, float maxdistance = 30.0)
	if MyAngle(CheckActor, CheckMarker) > 0.2
		return false
	endIf
	if MyDistance(CheckActor, CheckMarker) > maxdistance
		return false
	endIf
	return true
endFunction

int function CalcEnjoyment(float[] XP, float[] SkillsAmounts, bool IsLeadin, bool IsFemaleActor, float Timer, int OnStage, int MaxStage) global native

int function IntIfElse(bool check, int isTrue, int isFalse)
	if check
		return isTrue
	endIf
	return isFalse
endfunction
