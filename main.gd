extends Node3D

var speed := 0.0
var acceleration := 18.0
var max_speed := 65.0
var steering := 0.0

var car: MeshInstance3D
var camera: Camera3D
var speed_label: Label

func _ready():
    var ground = MeshInstance3D.new()
    var ground_mesh = BoxMesh.new()
    ground_mesh.size = Vector3(200, 0.2, 200)
    ground.mesh = ground_mesh
    ground.position.y = -0.2
    add_child(ground)

    car = MeshInstance3D.new()
    var car_mesh = BoxMesh.new()
    car_mesh.size = Vector3(2, 1, 4)
    car.mesh = car_mesh
    car.position.y = 0.7
    add_child(car)

    camera = Camera3D.new()
    camera.position = Vector3(0, 4, 9)
    add_child(camera)
    camera.look_at(car.position)

    var ui = CanvasLayer.new()
    add_child(ui)

    speed_label = Label.new()
    speed_label.position = Vector2(20, 20)
    speed_label.add_theme_font_size_override("font_size", 28)
    ui.add_child(speed_label)

func _process(delta):
    var forward = Input.get_action_strength("ui_up")
    var backward = Input.get_action_strength("ui_down")
    var left = Input.get_action_strength("ui_left")
    var right = Input.get_action_strength("ui_right")

    speed += (forward - backward) * acceleration * delta
    speed = clamp(speed, -20.0, max_speed)

    steering = move_toward(steering, right - left, delta * 2.0)

    car.rotate_y(-steering * delta * 1.5)
    car.translate(Vector3(0, 0, -speed * delta))

    camera.position = car.position + Vector3(0, 4, 9)
    camera.look_at(car.position)

    speed_label.text = "HORIZON JAPAN  |  " + str(round(abs(speed))) + " KM/H"
