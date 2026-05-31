class_name WeaponData
extends Resource

# ─── Identity ─────────────────────────────────────────────
@export var weapon_name: String = "Unnamed Weapon"
@export var sprite: Texture2D

# ─── Weapon family ────────────────────────────────────────
enum WeaponType { PROJECTILE, MELEE_SWING, ORBITAL }
@export var weapon_type: WeaponType = WeaponType.PROJECTILE

# ─── Aim behaviour ────────────────────────────────────────
@export_category("Aim behaviour")
enum AimMode { SWEEP, NEAREST_ENEMY, SWEEP_OR_NEAREST }
@export var aim_mode: AimMode = AimMode.SWEEP

# ─── Core combat stats ────────────────────────────────────
@export_category("Core combat stats")
@export var damage: float = 10.0
@export var fire_rate: float = 1.0
@export var projectile_speed: float = 400.0
@export var range: float = 600.0
@export var pierce_count: int = 1

# ─── Area / size ──────────────────────────────────────────
@export_category("Area / size")
@export var scale_multiplier: float = 1.0
@export var hitbox_size: Vector2 = Vector2(16, 16)

# ─── Melee / orbital specific ─────────────────────────────
@export_category("Melee / orbital specific")
@export var swing_arc_degrees: float = 120.0
@export var swing_duration: float = 0.3
@export var orbit_radius: float = 80.0
@export var orbit_speed: float = 90.0

# ─── Visuals ──────────────────────────────────────────────
@export_category("Visuals")
@export var tint_color: Color = Color.WHITE
@export var rotation_follows_velocity: bool = true
@export var color: Color

# ─── Knockback ────────────────────────────────────────────
@export_category("Knockback")
@export var knockback_force: float = 0.0

# ─── On-hit scaling ───────────────────────────────────────
@export_category("On-hit scaling")
@export var on_hit_upgrades: Array[OnHitUpgrade] = []
# Each entry: { "stat": "damage", "amount": 2.0, "max": 100.0 }
