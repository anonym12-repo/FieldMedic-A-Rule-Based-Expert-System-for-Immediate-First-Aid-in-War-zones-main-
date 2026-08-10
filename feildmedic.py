import tkinter as tk
from tkinter import ttk, messagebox

def get_recommendation():

    injury = injury_var.get()
    bleed = bleeding_var.get()
    conscious = conscious_var.get()
    env = environment_var.get()
    
    # Gather selected resources
    selected_resources = [res for res, var in resource_vars.items() if var.get()]
    
    # Basic recommendation logic (placeholder until linked to CLIPS)
    if injury == "gunshot" and bleed == "heavy" and "tourniquet" in selected_resources:
        result = "Use the tourniquet above the wound. Tighten firmly until bleeding stops."
    elif injury == "gunshot" and bleed == "heavy" and "bandage" in selected_resources:
        result = "Apply firm pressure with the bandage. Hold until bleeding slows."
    elif injury == "burn" and "water" in selected_resources:
        result = "Run clean water over the burn for 20 minutes. Do not apply creams."
    elif injury == "fracture" and "splint" in selected_resources:
        result = "Immobilize with a splint. Do not move the injured limb."
    elif conscious == "no":
        result = "Patient unconscious. Open airway. Place in recovery position. Monitor breathing."
    else:
        result = "No clear match. Keep patient calm and seek trained help."

    recommendation_var.set(result)

# Create window
root = tk.Tk()
root.title("🩺 FieldMedic: First Aid Advisor")
root.geometry("500x600")

# Dropdown option variables
injury_var = tk.StringVar()
bleeding_var = tk.StringVar()
conscious_var = tk.StringVar()
environment_var = tk.StringVar()
recommendation_var = tk.StringVar()

# Title
ttk.Label(root, text="FieldMedic: First Aid Triage", font=("Helvetica", 16, "bold")).pack(pady=10)

frame = ttk.Frame(root)
frame.pack(pady=5, padx=20, fill="x")

# Dropdown fields
fields = [
    ("Injury Type", injury_var, ["gunshot", "burn", "fracture", "blast"]),
    ("Bleeding Level", bleeding_var, ["none", "light", "heavy"]),
    ("Conscious", conscious_var, ["yes", "no"]),
    ("Environment", environment_var, ["clear", "rubble", "fire"])
]

for label, var, options in fields:
    ttk.Label(frame, text=label + ":").pack(anchor="w", pady=(10, 0))
    ttk.Combobox(frame, textvariable=var, values=options, state="readonly").pack(fill="x")

# Multiple selection for resources
ttk.Label(frame, text="Available Resources:").pack(anchor="w", pady=(10, 0))
resource_options = ["tourniquet", "bandage", "water", "splint"]
resource_vars = {}

for res in resource_options:
    var = tk.BooleanVar()
    resource_vars[res] = var
    ttk.Checkbutton(frame, text=res, variable=var).pack(anchor="w")

# Button to generate advice
ttk.Button(root, text="Generate Recommendation", command=get_recommendation).pack(pady=15)

# Output
ttk.Label(root, text="Recommendation:", font=("Helvetica", 12, "bold")).pack(anchor="w", padx=20)
tk.Label(root, textvariable=recommendation_var, wraplength=450, justify="left", fg="darkblue").pack(padx=20, pady=10)

root.mainloop()