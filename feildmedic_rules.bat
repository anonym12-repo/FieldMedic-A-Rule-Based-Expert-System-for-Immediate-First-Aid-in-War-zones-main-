
;; FIELDMEDIC EXPERT SYSTEM
;; A Rule-Based System for First Aid in War Zones
;; Final CLIPS Code with Extended Rules
;; Written by: Hiba Zubairi
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; TEMPLATES

(deftemplate patient
   (slot injury)
   (slot bleeding)
   (slot conscious)
   (multislot resources)
   (slot environment))

(deftemplate frostbite-check
   (slot response))

(deftemplate choking-check
   (slot response))

(deftemplate poison-intake
   (slot ingested))

;; DISCLAIMER

(defrule disclaimer-non-medic
   (declare (salience 200))
   =>
   (printout t crlf "*** DISCLAIMER ***" crlf)
   (printout t "FieldMedic is designed for emergency first aid guidance only." crlf)
   (printout t "It is not a substitute for professional medical care." crlf)
   (printout t "Always seek trained medical help when available." crlf)
   (printout t crlf "Are you a licensed medic? (yes/no): ")
   (bind ?medic (read))
   (if (eq ?medic no) then
       (printout t "Proceed with caution. Follow the instructions only in critical emergencies." crlf)
   else
       (printout t "Proceeding in professional mode." crlf)))

;; MEDICAL RULES

; Gunshot Treatment
(defrule treat-heavy-bleeding-tourniquet
   (patient (injury gunshot) (bleeding heavy) (resources $?r))
   (test (member$ tourniquet ?r))
   =>
   (assert (handled))
   (printout t crlf "💡 Gunshot - Heavy Bleeding:" crlf)
   (printout t "- Apply a tourniquet to stop the bleeding immediately." crlf)
   (printout t "- Tighten until bleeding slows or stops. Mark the time of application." crlf))

(defrule treat-light-bleeding-multislot
   (patient (injury gunshot) (bleeding light) (resources $?r))
   (test (member$ bandage ?r))
   =>
   (assert (handled))
   (printout t crlf "💡 Gunshot - Light Bleeding:" crlf)
   (printout t "- Clean the wound using available disinfectant if possible." crlf)
   (printout t "- Apply a sterile bandage to control bleeding." crlf))

; Unconsciousness
(defrule unconscious-patient
   (patient (conscious no))
   =>
   (assert (handled))
   (printout t crlf "Unconscious Patient:" crlf)
   (printout t "- Check airway, breathing, circulation (ABC)." crlf)
   (printout t "- Place patient in recovery position." crlf))

; Burn Treatment
(defrule treat-burns
   (patient (injury burn) (resource water))
   =>
   (assert (handled))
   (printout t crlf "Burn Injury:" crlf)
   (printout t "- Cool burn with clean water for 20 minutes." crlf)
   (printout t "- Do NOT apply creams or oils." crlf))

(defrule severe-burn-unconscious-no-water
   (patient (injury burn) (conscious no) (resource none))
   =>
   (assert (handled))
   (printout t crlf "Severe Burn + Unconscious + No Water:" crlf)
   (printout t "- Move patient away from fire zone." crlf)
   (printout t "- Cover burn with clean dry cloth." crlf)
   (printout t "- Seek immediate medical assistance." crlf))

; Fracture Treatment
(defrule treat-fracture
   (patient (injury fracture) (resource splint))
   =>
   (assert (handled))
   (printout t crlf "Fracture:" crlf)
   (printout t "- Immobilize the injured area using a splint." crlf)
   (printout t "- Avoid moving the limb." crlf))

(defrule open-fracture
   (patient (injury fracture) (bleeding light))
   =>
   (assert (handled))
   (printout t crlf "Open Fracture:" crlf)
   (printout t "- Control bleeding with pressure around the wound, not on bone." crlf)
   (printout t "- Immobilize using splints or padded supports." crlf))

; Blast Injuries
(defrule blast-injury
   (patient (injury blast) (environment rubble))
   =>
   (assert (handled))
   (printout t crlf "Blast Injury in Rubble:" crlf)
   (printout t "- Evacuate patient from rubble if safe." crlf)
   (printout t "- Check for bleeding, fractures, and consciousness." crlf))

(defrule blast-unconscious-rubble
   (patient (injury blast) (conscious no) (environment rubble))
   =>
   (assert (handled))
   (printout t crlf "Blast Injury + Unconscious + Rubble:" crlf)
   (printout t "- Ensure personal safety before approaching." crlf)
   (printout t "- Clear airway and check for breathing." crlf)
   (printout t "- Remove debris if safe, begin CPR if not breathing." crlf))

(defrule blast-amputation
   (patient (injury blast) (bleeding heavy) (resource tourniquet))
   =>
   (assert (handled))
   (printout t crlf "Blast Injury with Amputation:" crlf)
   (printout t "- Apply tourniquet above the wound." crlf)
   (printout t "- Control bleeding and prevent contamination." crlf)
   (printout t "- Reassure and monitor for shock." crlf))

; Head Injury
(defrule head-concussion
   (patient (injury head) (conscious yes))
   =>
   (assert (handled))
   (printout t crlf "Head Injury - Possible Concussion:" crlf)
   (printout t "- Keep patient awake and still." crlf)
   (printout t "- Monitor for vomiting, confusion, or drowsiness." crlf)
   (printout t "- Do not give food or drink." crlf))

; Chest Injury
(defrule chest-penetrating-trauma
   (patient (injury chest) (bleeding heavy) (resource bandage))
   =>
   (assert (handled))
   (printout t crlf "Chest Injury - Penetrating Wound:" crlf)
   (printout t "- Cover the wound with plastic or non-porous material." crlf)
   (printout t "- Tape on 3 sides to create a flutter valve." crlf)
   (printout t "- Keep patient upright and calm." crlf))

; Smoke Inhalation
(defrule smoke-inhalation
   (patient (environment fire) (conscious yes))
   =>
   (assert (handled))
   (printout t crlf "Smoke Inhalation Risk:" crlf)
   (printout t "- Move patient to fresh air immediately." crlf)
   (printout t "- Loosen clothing around neck and chest." crlf)
   (printout t "- Monitor breathing and consciousness." crlf))

; Shock
(defrule treat-shock
   (patient (bleeding heavy) (conscious yes))
   =>
   (assert (handled))
   (printout t crlf "Treating Shock:" crlf)
   (printout t "- Lay patient flat and elevate legs if no spinal injury suspected." crlf)
   (printout t "- Keep patient warm and calm." crlf)
   (printout t "- Do not give food or drink." crlf))

; CPR
(defrule cpr-needed
   (patient (conscious no) (resource none))
   =>
   (assert (handled))
   (printout t crlf "CPR Required:" crlf)
   (printout t "- Check for breathing and pulse." crlf)
   (printout t "- Begin chest compressions: 30 compressions, 2 rescue breaths." crlf)
   (printout t "- Continue until help arrives or signs of life return." crlf))

(defrule treat-heavy-bleeding-multislot
   (patient (injury gunshot) (bleeding heavy) (resources $?r))
   (test (member$ bandage ?r))
   =>
   (assert (handled))
   (printout t crlf "Gunshot - Heavy Bleeding:" crlf)
   (printout t "- Apply firm pressure with a bandage to reduce bleeding." crlf)
   (printout t "- If disinfectant is available, use it around the wound (not inside)." crlf)
   (printout t "- Elevate the limb if possible and monitor for shock." crlf))

(defrule treat-burns-with-water
   (patient (injury burn) (resources $?r))
   (test (member$ water ?r))
   =>
   (assert (handled))
   (printout t crlf "Burn Treatment (Water Available):" crlf)
   (printout t "- Rinse burn under cool clean water for at least 20 minutes." crlf)
   (printout t "- Avoid applying creams, oils, or ice directly." crlf))

(defrule treat-burns-without-water
   (patient (injury burn) (resources $?r))
   (test (not (member$ water ?r)))
   =>
   (assert (handled))
   (printout t crlf "Burn Treatment (No Water):" crlf)
   (printout t "- Cover burn with clean dry cloth." crlf)
   (printout t "- Keep patient calm and avoid touching the burn." crlf))

(defrule fracture-with-splint
   (patient (injury fracture) (resources $?r))
   (test (member$ splint ?r))
   =>
   (assert (handled))
   (printout t crlf "Fracture (Splint Available):" crlf)
   (printout t "- Immobilize limb with splint and secure it gently." crlf)
   (printout t "- Avoid moving the injured area." crlf))

(defrule fracture-without-splint
   (patient (injury fracture) (resources $?r))
   (test (not (member$ splint ?r)))
   =>
   (assert (handled))
   (printout t crlf "Fracture (No Splint):" crlf)
   (printout t "- Use rolled-up cloth or clothing as makeshift support." crlf)
   (printout t "- Immobilize the joint above and below the fracture." crlf))

(defrule blast-bleeding-with-bandage
   (patient (injury blast) (bleeding light) (resources $?r))
   (test (member$ bandage ?r))
   =>
   (assert (handled))
   (printout t crlf "Blast Injury - Minor Bleeding:" crlf)
   (printout t "- Use bandage to apply gentle pressure." crlf)
   (printout t "- Elevate limb if safe and check for signs of shock." crlf))

(defrule penetrating-gloves-bandage
   (patient (injury penetrating) (resources $?r))
   (test (and (member$ gloves ?r) (member$ bandage ?r)))
   =>
   (assert (handled))
   (printout t crlf "Penetrating Injury (Gloves and Bandage Available):" crlf)
   (printout t "- Wear gloves if available to avoid infection." crlf)
   (printout t "- DO NOT remove object. Bandage around it to secure." crlf))

;; NEW REALISTIC SCENARIOS FROM BAND-AID GUIDE

(defrule chemical-burn
   (patient (injury chemicalburn))
   =>
   (assert (handled))
   (printout t crlf "Chemical Burn:" crlf)
   (printout t "- Remove contaminated clothing." crlf)
   (printout t "- Flush burned area with cool water for at least 5 minutes." crlf)
   (printout t "- Treat as with any major or minor burn." crlf))

(defrule penetrating-object
   (patient (injury penetrating))
   =>
   (assert (handled))
   (printout t crlf "Penetrating Object Wound:" crlf)
   (printout t "- Do NOT remove the object." crlf)
   (printout t "- Immobilize object with thick dressings or clean cloths." crlf)
   (printout t "- Get professional medical help immediately." crlf))

(defrule frostbite
   (patient (injury frostbite))
   =>
   (assert (handled))
   (printout t crlf "Frostbite:" crlf)
   (printout t "- Warm affected area quickly using body heat or warm water (not hot)." crlf)
   (printout t "- Do NOT rub area or use direct heat like lamps." crlf)
   (printout t "- Get professional help if necessary." crlf))

(defrule frostbite-unconscious-followup
   (patient (injury frostbite) (conscious no))
   =>
   (printout t crlf "Patient is unconscious with frostbite. Check breathing and pulse immediately." crlf)
   (printout t "Is the patient breathing? (yes/no): ")
   (bind ?resp (read))
   (assert (frostbite-check (response ?resp))))

(defrule followup-bleeding-no-resource
   (declare (salience 45))
   (patient (bleeding ?b) (resources $?r))
   (test (or (eq ?b heavy) (eq ?b light)))
   (not (test (or (member$ tourniquet ?r) (member$ bandage ?r))))
   (handled)
   =>
   (printout t crlf "Follow-up: You reported bleeding but do not have a tourniquet or bandage." crlf)
   (printout t "Improvise with clean cloth or apply direct pressure until help arrives." crlf))

(defrule frostbite-cpr-needed
   (frostbite-check (response no))
   =>
   (assert (handled))
   (printout t crlf "Begin CPR Immediately:" crlf)
   (printout t "- Perform 30 chest compressions and 2 rescue breaths." crlf)
   (printout t "- Continue until help arrives or breathing resumes." crlf))

(defrule frostbite-breathing
   (frostbite-check (response yes))
   =>
   (assert (handled))
   (printout t crlf "Maintain Airway and Warmth:" crlf)
   (printout t "- Keep patient warm but avoid direct heat sources." crlf)
   (printout t "- Monitor until professional help arrives." crlf))

(defrule heat-exhaustion
   (patient (injury heatexhaustion))
   =>
   (assert (handled))
   (printout t crlf "Heat Exhaustion:" crlf)
   (printout t "- Lay person down in shade or cool area." crlf)
   (printout t "- Elevate feet and give cool fluids if conscious." crlf)
   (printout t "- Massage legs toward heart." crlf))

(defrule sunstroke
   (patient (injury sunstroke))
   =>
   (assert (handled))
   (printout t crlf "Sunstroke (Heat Stroke):" crlf)
   (printout t "- Life-threatening emergency. Lower body temperature immediately." crlf)
   (printout t "- Place in cool water or wrap in cold, wet sheets." crlf)
   (printout t "- Do NOT give stimulating beverages like tea or coffee." crlf))

(defrule choking-adult
   (patient (injury choking) (conscious yes))
   =>
   (assert (handled))
   (printout t crlf "Choking (Adult):" crlf)
   (printout t "- Perform Heimlich maneuver: quick upward abdominal thrusts." crlf))

(defrule poisoning
   (patient (injury poisoning))
   =>
   (assert (handled))
   (printout t crlf "Poisoning:" crlf)
   (printout t "- Call Poison Control or 911 immediately." crlf)
   (printout t "- Do NOT induce vomiting unless instructed." crlf))

(defrule choking-breathing
   (choking-check (response yes))
   =>
   (assert (handled))
   (printout t crlf "Monitor breathing and recovery position recommended." crlf))

(defrule severed-body-part
   (patient (injury avulsion))
   =>
   (assert (handled))
   (printout t crlf "Severed Body Part:" crlf)
   (printout t "- Stop bleeding immediately." crlf)
   (printout t "- Wrap part in clean cloth and keep cool but not in direct contact with ice." crlf)
   (printout t "- Send with patient to hospital." crlf))

;; FOLLOW-UP ACTION

(defrule followup-bleeding-check
   (declare (salience 50))
   (patient (bleeding ?b) (resources $?r))
   (test (or (eq ?b heavy) (eq ?b light)))
   (test (or (member$ tourniquet ?r) (member$ bandage ?r)))
   (handled)
   =>
   (printout t crlf "Follow-up: Has the bleeding stopped? (yes/no): ")
   (bind ?stop (read))
   (if (eq ?stop yes) then
      (printout t "Continue to monitor patient. Prepare for evacuation." crlf)
   else
      (printout t "Reapply pressure. Use additional dressing if available." crlf)))

;; INTERACTIVE FOLLOW-UP RULES

(defrule frostbite-unconscious-followup
   (patient (injury frostbite) (conscious no))
   =>
   (printout t crlf "Patient is unconscious with frostbite. Check breathing and pulse immediately." crlf)
   (printout t "Is the patient breathing? (yes/no): ")
   (bind ?resp (read))
   (assert (frostbite-check (response ?resp))))

(defrule frostbite-cpr-needed
   (frostbite-check (response no))
   =>
   (assert (handled))
   (printout t crlf "Begin CPR Immediately:" crlf)
   (printout t "- Perform 30 chest compressions and 2 rescue breaths." crlf)
   (printout t "- Continue until help arrives or breathing resumes." crlf))

(defrule frostbite-breathing
   (frostbite-check (response yes))
   =>
   (assert (handled))
   (printout t crlf "Maintain Airway and Warmth:" crlf)
   (printout t "- Keep patient warm but avoid direct heat sources." crlf)
   (printout t "- Monitor until professional help arrives." crlf))

(defrule choking-unconscious
   (patient (injury choking) (conscious no))
   =>
   (printout t crlf "Unconscious choking victim detected. Is the patient breathing? (yes/no): ")
   (bind ?resp (read))
   (assert (choking-check (response ?resp))))

(defrule choking-cpr-needed
   (choking-check (response no))
   =>
   (assert (handled))
   (printout t crlf "Begin CPR Immediately for Choking Victim:" crlf)
   (printout t "- 30 chest compressions followed by 2 rescue breaths." crlf)
   (printout t "- Continue until airway clears or help arrives." crlf))

(defrule choking-breathing
   (choking-check (response yes))
   =>
   (assert (handled))
   (printout t crlf "Monitor breathing and recovery position recommended." crlf))

(defrule poisoning-followup
   (patient (injury poisoning))
   =>
   (printout t crlf "Poisoning case detected. Do you know what was ingested? (yes/no): ")
   (bind ?ingest (read))
   (assert (poison-intake (ingested ?ingest))))

(defrule poisoning-known-substance
   (poison-intake (ingested yes))
   =>
   (assert (handled))
   (printout t crlf "Provide the name and amount of the substance to emergency services." crlf)
   (printout t "- Do not induce vomiting unless instructed by a professional." crlf))

(defrule poisoning-unknown-substance
   (poison-intake (ingested no))
   =>
   (assert (handled))
   (printout t crlf "Unknown substance ingested:" crlf)
   (printout t "- Monitor for symptoms and share any observed behavior with emergency responders." crlf))

;; DEFAULT RULE

(defrule default-response
   (declare (salience -10))
   (patient)
   (not (handled))
   =>
   (printout t crlf "No matching medical scenario found. Escalate to professionals if possible." crlf))

;; USER INPUT

(defrule get-user-input
   (declare (salience 100))
   =>
   (printout t "FieldMedic: Enter patient condition below." crlf)
   (printout t "Injury type (gunshot/burn/fracture/blast/head/chest/frostbite/choking/poison): ") (bind ?injury (read))
   (printout t "Bleeding (none/light/heavy): ") (bind ?bleeding (read))
   (printout t "Is the patient conscious? (yes/no): ") (bind ?conscious (read))
   (printout t "Available resources (separate by spaces, e.g., bandage tourniquet splint disinfectant gauze water gloves flashlight): ")(bind ?resources (explode$ (readline)))
   (printout t "Environment (clear/rubble/fire): ") (bind ?environment (read))
   (assert (patient 
             (injury ?injury)
             (bleeding ?bleeding)
             (conscious ?conscious)
             (resources ?resources)
             (environment ?environment)))
)

;; SYSTEM RUN

(reset)
(run)
