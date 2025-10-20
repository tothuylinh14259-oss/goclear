【新增】Aivilization AI 小镇（Unity）复刻脚手架
- 文档: aivilization-ai-town-unity/README.md
- 快速脚本: aivilization-ai-town-unity/scripts/setup.sh 与 aivilization-ai-town-unity/scripts/update.sh

Godot 4 GDScript 入门指南

简介
- GDScript 是 Godot 引擎的脚本语言，语法风格接近 Python，上手快。
- 本仓库包含快速入门笔记与示例脚本，帮助你在 1~2 天内完成从零到入门。

快速开始
- 安装 Godot 4 稳定版；新建项目，创建一个场景（如 Node2D），保存为 main.tscn。
- 给根节点挂载脚本：

  extends Node2D

  func _ready() -> void:
      print("Hello Godot!")

  func _process(delta: float) -> void:
      rotation += deg_to_rad(90) * delta

- 运行项目，看到输出与旋转即成功。

语法速查（Godot 4）
- 变量/常量/类型
  var a = 10
  var b: int = 20
  const SPEED := 200.0

- 导出与 onready（注解）
  @export var speed: float = 200.0
  @export_range(50.0, 500.0, 10.0) var jump_power := 200.0
  @onready var sprite: Sprite2D = $Sprite2D

- 函数与返回
  func add(a: int, b: int) -> int:
      return a + b

- 数组、字典、常用类型
  var nums: Array[int] = [1, 2, 3]
  var dict := {"hp": 100, "name": "hero"}
  var v: Vector2 = Vector2.RIGHT * 10

- 流程与字符串
  if x > 0:
      pass
  match state:
      "Idle":
          pass
  print("Score: ", score)
  var s := "Hello %s" % "World"

Godot 核心概念
- 继承与类名：
  extends Node2D 或 extends CharacterBody2D
  class_name Player

- 生命周期：
  _enter_tree() -> _ready() -> _process(delta)/_physics_process(delta)

- 节点树与查找：
  $Child/SubChild, get_node("Child/SubChild"), @onready 缓存引用

- 信号：
  signal clicked
  func _ready():
      clicked.connect(_on_clicked)
  func _on_clicked() -> void:
      print("clicked")

- 协程/延迟：
  await get_tree().create_timer(1.0).timeout

- 资源加载/实例化：
  const BULLET_SCENE := preload("res://Bullet.tscn")
  var b := BULLET_SCENE.instantiate()
  add_child(b)

常见范例（见 examples 目录）
- examples/hello_world/Hello.gd
- examples/character_body_2d/Player.gd（移动/跳跃）
- examples/timer_await/Flash.gd（await 计时）
- examples/signal_button/Main.gd（信号连接）
- examples/spawn_bullet/Gun.gd 与 Bullet.gd（生成子弹）

实践建议（1~2 天）
- 第一天：编辑器导航、场景/节点、脚本挂载、Input Map、角色移动与跳跃、信号连接
- 第二天：PackedScene 实例化、await 冷却、UI 分数显示

常见坑与最佳实践
- Godot 4 与 3 差异：yield->await，KinematicBody2D->CharacterBody2D，@export/@onready 注解
- 物理逻辑用 _physics_process + move_and_slide
- 用信号解耦、用静态类型提升可靠性
- 路径：res://（项目资源）与 user://（可写，存档）

如何使用本仓库
- 打开 examples 下各脚本，复制到你的 Godot 4 项目中对应节点上测试。
- 根据 README 的学习路径逐步练习，或扩展示例做出一个小型平台或俯视射击游戏。

更多资料
- 官方文档：docs.godotengine.org（中文/英文）
- 官方示例与 Asset Library、社区教程与视频
