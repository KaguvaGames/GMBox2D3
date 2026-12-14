#!/usr/bin/env python3
"""Writes spec.gmidl (extgen's input) from the compact tables below. Edit this file, not spec.gmidl.
   python tools/make_spec.py      (tools/mac/extgen.sh runs it and then extgen)"""
import os
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, 'source/GMBox2D3_gml/extensions/GMBox2D3/source/spec.gmidl')
o = []
w = o.append

w('''[gml_api]
module GMBox2D3;

// GMBox2D3: Box2D v3 (MIT licence, Erin Catto) for GameMaker. Written by tools/make_spec.py: edit that, not this file.
//
// Units: positions, sizes and speeds are in PIXELS (and pixels per second); angles are GameMaker degrees
// (counter-clockwise on screen, like image_angle); y points down. Each world has its own pixels-per-metre scale.
// Mass is in kilograms and density in kilograms per square metre. Forces are kg * pixels / s^2 and impulses
// kg * pixels / s, so impulse = mass * speed change, and force = mass * acceleration.
//
// Handles: worlds, bodies, shapes, chains, joints, contacts and characters are reals > 0 that stay unique: a handle of
// something destroyed is never valid again. A function that creates something returns 0 when it fails. Functions that
// change something return a Box2DError (Ok = 0). box2d_last_error() says what went wrong in the last call.
//
// Buffers: little-endian records, described at each read function. The functions return how many records they wrote.
''')


def enum(name, comment, items):
    w('// ' + comment)
    w('[global, bind = typed_gml]')
    w('enum %s : int32\n{' % name)
    v = -1
    for i, it in enumerate(items):
        n, c = it[0], it[-1]
        v = it[1] if len(it) == 3 else v + 1
        w('    %s = %d%s%s' % (n, v, ',' if i < len(items) - 1 else '', ('     // ' + c) if c else ''))
    w('}\n')


enum('Box2DError', 'Result of functions that change something, and of box2d_last_error_code()', [
    ('Ok', 0, ''),
    ('InvalidHandle', -1, 'not a handle of the right kind, or it was destroyed'),
    ('InvalidArgument', -2, 'a value out of range (box2d_last_error() says which)'),
    ('BufferTooSmall', -3, 'the results did not all fit: the buffer holds as many as fit'),
    ('InvalidData', -4, 'not a snapshot / recording of this version'),
    ('NotSupported', -5, 'this joint or shape has no such parameter'),
    ('LimitReached', -6, 'at most 128 worlds')])
enum('Box2DKind', 'Kind of a handle (box2d_handle_kind)', [
    ('None', ''), ('World', ''), ('Body', ''), ('Shape', ''), ('Joint', ''), ('Chain', ''), ('Contact', ''), ('Character', '')])
enum('Box2DBodyType', 'Body types', [
    ('Static', 'never moves'), ('Kinematic', 'moved by its velocity; pushes dynamic bodies and is never pushed'),
    ('Dynamic', 'moved by forces and collisions')])
enum('Box2DShapeType', 'Shape types', [
    ('Circle', ''), ('Capsule', ''), ('Segment', ''), ('Polygon', ''), ('ChainSegment', 'a segment of a chain')])
enum('Box2DJointType', 'Joint types', [
    ('Distance', 'keeps two points at a distance; rigid, spring, rope (limit) or motor'),
    ('Filter', 'two bodies that never collide with each other'),
    ('Motor', 'drives the relative velocity and / or position of two bodies (also top-down friction)'),
    ('Mover', 'drives a dynamic character: x and y apart'),
    ('Pogo', 'a spring leg that holds a dynamic character above the ground'),
    ('Prismatic', 'a slider'), ('Revolute', 'a hinge'), ('Weld', 'glue, optionally springy'),
    ('Wheel', 'a wheel with suspension')])
enum('Box2DMix', 'How friction and bounce of two touching shapes combine (Box2DWorldParam.FrictionMix / RestitutionMix)', [
    ('Default', 'friction: geometric mean; restitution: the larger one'), ('Minimum', ''), ('Maximum', ''),
    ('Average', ''), ('Multiply', '')])
enum('Box2DEvent', 'Event kinds; add them together to read several (box2d_world_read_events)', [
    ('ContactBegin', 1, 'two shapes started touching (a shape must have contact_events on)'),
    ('ContactEnd', 2, 'two shapes stopped touching, or one was destroyed'),
    ('ContactHit', 4, 'two shapes hit faster than HitEventThreshold (a shape must have hit_events on)'),
    ('SensorBegin', 8, 'a shape entered a sensor (both need sensor_events on). a = sensor, b = visitor'),
    ('SensorEnd', 16, 'a shape left a sensor, or one was destroyed'),
    ('Joint', 32, 'a joint went over its force / torque threshold. a = joint'),
    ('BodySleep', 64, 'a body fell asleep. a = body'),
    ('All', 127, '')])
enum('Box2DDebug', 'What box2d_world_debug_build draws; add them together', [
    ('Shapes', 1, 'filled shapes with outlines'), ('Outlines', 2, 'outlines only'), ('Joints', 4, ''),
    ('JointExtras', 8, 'limits, motors'), ('Bounds', 16, 'bounding boxes'), ('Mass', 32, 'centres of mass'),
    ('Contacts', 64, 'contact points'), ('ContactNormals', 128, ''), ('ContactForces', 256, ''),
    ('FrictionForces', 512, ''), ('Islands', 1024, ''), ('Characters', 2048, 'character capsules and ground probes'),
    ('Interpolated', 4096, 'draw shapes at their interpolated positions (box2d_world_update)'),
    ('Standard', 6149, 'Shapes + Joints + Characters + Interpolated')])

enum('Box2DWorldParam', 'box2d_world_get / box2d_world_set', [
    ('GravityX', 'pixels / s^2'), ('GravityY', 'pixels / s^2'),
    ('PixelsPerMetre', 'read only'), ('FixedHz', 'steps per second of box2d_world_update. Default 60'),
    ('SubSteps', 'solver sub-steps of box2d_world_update. Default 4'),
    ('MaxSteps', 'most steps one box2d_world_update may run; time beyond that is dropped. Default 8'),
    ('Alpha', 'read only: 0-1, how far drawing is between the last two fixed steps'),
    ('Steps', 'read only: steps run since the world was made'), ('Time', 'read only: simulated seconds'),
    ('Sleeping', '0 / 1: bodies at rest may sleep'), ('Continuous', '0 / 1: fast bodies do not tunnel through static ones'),
    ('WarmStarting', '0 / 1: testing only'),
    ('Simd', 'SIMD width in use: 8 = AVX2, 4 = SSE2 / NEON / WASM SIMD, 1 = none. Set 4 to turn AVX2 off, 8 to allow it'),
    ('Workers', 'threads. 1 = the game thread only (always on HTML5)'),
    ('RestitutionThreshold', 'pixels / s: slower hits do not bounce'), ('RestitutionIterations', ''),
    ('RestitutionPropagation', '0 / 1: experimental'),
    ('HitEventThreshold', 'pixels / s: slower hits make no ContactHit event'),
    ('ContactHertz', 'contact stiffness'), ('ContactDamping', 'contact damping ratio'),
    ('ContactPushSpeed', 'pixels / s: fastest overlap recovery'), ('ContactRecycleDistance', 'pixels'),
    ('MaxLinearSpeed', 'pixels / s'), ('FrictionMix', 'Box2DMix'), ('RestitutionMix', 'Box2DMix'),
    ('BodyCount', 'read only'), ('AwakeBodyCount', 'read only'), ('ShapeCount', 'read only'), ('ContactCount', 'read only'),
    ('JointCount', 'read only'), ('IslandCount', 'read only'), ('ByteCount', 'read only: memory in use'),
    ('StepMs', 'read only: milliseconds the last step took inside Box2D')])
enum('Box2DBodyParam', 'box2d_body_get / box2d_body_set', [
    ('Type', 'Box2DBodyType'), ('User', 'your own integer (an instance id or an array index). Default noone'),
    ('LinearDamping', ''), ('AngularDamping', ''), ('GravityScale', ''),
    ('Awake', '0 / 1'), ('Enabled', '0 / 1: a disabled body does not move or collide'),
    ('Bullet', '0 / 1: also continuous against moving bodies'), ('AllowSleep', '0 / 1'),
    ('SleepThreshold', 'pixels / s'), ('SafetyFactor', 'continuous collision safety factor, 0.01 - 0.5'),
    ('LockX', '0 / 1: no movement along x'), ('LockY', '0 / 1'), ('LockAngle', '0 / 1: fixed rotation'),
    ('ContactRecycling', '0 / 1: turn off for characters that snag on ghost collisions'),
    ('ContactEvents', 'write only: sets contact_events of every shape'), ('HitEvents', 'write only: sets hit_events of every shape'),
    ('Mass', 'read only: kg'), ('Inertia', 'read only: kg * pixels^2, about the centre of mass'),
    ('CenterX', 'read only: centre of mass in the world'), ('CenterY', 'read only'),
    ('LocalCenterX', 'read only: centre of mass from the origin, unrotated'), ('LocalCenterY', 'read only'),
    ('MinExtent', 'read only: pixels'), ('MaxExtent', 'read only: pixels'),
    ('World', 'read only: world handle'), ('ShapeCount', 'read only'), ('JointCount', 'read only'),
    ('ContactCapacity', 'read only: the most contacts box2d_body_read_contacts can return now')])
enum('Box2DShapeParam', 'box2d_shape_get / box2d_shape_set', [
    ('Type', 'read only: Box2DShapeType'), ('Body', 'read only: body handle'), ('Chain', 'read only: chain handle, 0 = none'),
    ('Sensor', 'read only: 1 for a sensor'), ('User', 'your own integer. Default noone'),
    ('Density', 'kg / m^2; also updates the mass of the body'), ('Friction', ''), ('Restitution', 'bounce'),
    ('RollingResistance', ''), ('TangentSpeed', 'pixels / s: conveyor belt'), ('Material', 'your own material number'),
    ('Color', 'GameMaker colour for the debug drawing, -1 = automatic'),
    ('Category', 'category bits'), ('Mask', 'mask bits, -1 = everything'),
    ('Group', 'same negative group: never collide; same positive group: always'),
    ('ContactEvents', '0 / 1'), ('HitEvents', '0 / 1'), ('SensorEvents', '0 / 1')])
enum('Box2DJointParam', 'box2d_joint_get / box2d_joint_set. NotSupported when the joint type has no such parameter', [
    ('Type', 'read only: Box2DJointType'), ('BodyA', 'read only'), ('BodyB', 'read only'),
    ('User', 'your own integer. Default noone'), ('CollideConnected', '0 / 1'),
    ('ForceThreshold', 'kg * pixels / s^2: more makes a Joint event'), ('TorqueThreshold', 'kg * pixels^2 / s^2'),
    ('ConstraintHertz', ''), ('ConstraintDamping', ''),
    ('ForceX', 'read only: force the joint applies now'), ('ForceY', 'read only'), ('Torque', 'read only'),
    ('LinearSeparation', 'read only: pixels the joint is pulled apart'), ('AngularSeparation', 'read only: degrees'),
    ('EnableSpring', '0 / 1. Distance, prismatic, revolute, wheel'), ('SpringHertz', 'Distance, prismatic, revolute, wheel, pogo'),
    ('SpringDamping', 'damping ratio: 0 = none, 1 = no bounce'),
    ('EnableLimit', '0 / 1. Distance, prismatic, revolute, wheel'),
    ('LowerLimit', 'pixels, or degrees for a revolute joint'), ('UpperLimit', 'pixels or degrees'),
    ('EnableMotor', '0 / 1. Distance, prismatic, revolute, wheel'),
    ('MotorSpeed', 'pixels / s, or degrees / s (revolute, wheel)'), ('MaxMotorForce', 'Distance, prismatic'),
    ('MaxMotorTorque', 'Revolute, wheel'), ('MotorForce', 'read only. Distance, prismatic'), ('MotorTorque', 'read only. Revolute, wheel'),
    ('Length', 'rest length, pixels. Distance, pogo'), ('CurrentLength', 'read only. Distance, pogo'),
    ('MinSpringForce', 'Distance: most tension, as a negative force'), ('MaxSpringForce', 'Distance: most compression. Motor: spring force'),
    ('SpringForce', 'read only. Distance'),
    ('Target', 'where the spring pulls: pixels (prismatic) or degrees (revolute)'),
    ('Translation', 'read only: pixels along the axis. Prismatic'),
    ('Speed', 'read only: pixels / s or degrees / s. Prismatic, revolute, pogo'),
    ('Angle', 'read only: degrees. Revolute'),
    ('VelocityX', 'Motor, mover: target velocity, pixels / s'), ('VelocityY', ''), ('AngularVelocity', 'Motor: degrees / s'),
    ('MaxForceX', 'Mover; motor: the force limit'), ('MaxForceY', 'Mover'), ('MaxTorque', 'Motor'),
    ('LinearHertz', 'Weld, motor: 0 = rigid'), ('LinearDamping', 'Weld, motor'), ('AngularHertz', 'Weld, motor: 0 = rigid'),
    ('AngularDamping', 'Weld, motor'), ('MaxSpringTorque', 'Motor'), ('Impulse', 'read only. Pogo')])
enum('Box2DCharacterParam', 'box2d_character_get / box2d_character_set', [
    ('X', 'centre of the capsule'), ('Y', ''), ('RenderX', 'read only: interpolated for drawing'), ('RenderY', 'read only'),
    ('VelocityX', 'pixels / s'), ('VelocityY', ''),
    ('OnGround', 'read only: 0 / 1'), ('GroundBody', 'read only: body handle under the character, 0 = none'),
    ('GroundNormalX', 'read only'), ('GroundNormalY', 'read only'),
    ('WallLeft', 'read only: 0 / 1: touching a wall on its left'), ('WallRight', 'read only'), ('Ceiling', 'read only'),
    ('MaxSpeed', ''), ('JumpSpeed', ''), ('Accelerate', ''), ('Friction', ''), ('StopSpeed', ''), ('AirSteer', ''),
    ('Gravity', 'pixels / s^2'), ('MaxFallSpeed', ''), ('StepHeight', ''), ('MaxSlope', 'degrees'), ('PushForce', ''),
    ('CoyoteTime', 'seconds'), ('JumpBuffer', 'seconds'), ('Category', ''), ('Mask', ''),
    ('Radius', 'read only'), ('Height', 'read only')])


def struct(name, comment, fields, out=False):
    for l in comment.split('\n'):
        w('// ' + l)
    w('[global]')
    w('class `[[%s]]` prototype Object\n{' % name)
    for n, t, c in fields:
        if c:
            w('    // ' + c)
        if out:
            w('    [field] property %s : %s { get; set; }' % (n, t))
        else:
            w('    [field, type_hint = `%s?`]\n    property %s : gmval { get; set; }' % (t, n))
    w('}\n')


struct('Box2DWorldDef', 'box2d_world_create_def(def): every field is optional', [
    ('gravity_x', 'real', 'pixels / s^2. Default 0'), ('gravity_y', 'real', 'Default 10 * pixels_per_metre'),
    ('pixels_per_metre', 'real', 'Default 32. Keep moving things between 0.1 and 10 metres'),
    ('fixed_hz', 'real', 'steps per second of box2d_world_update. Default 60'),
    ('sub_steps', 'int32', 'Default 4'), ('max_steps', 'int32', 'Default 8'),
    ('workers', 'int32', 'threads. Default 1 (always 1 on HTML5). Use about the number of performance cores, at most 32'),
    ('sleeping', 'bool', 'Default true'), ('continuous', 'bool', 'Default true'),
    ('restitution_threshold', 'real', 'pixels / s. Default 1 metre / s'), ('hit_event_threshold', 'real', 'pixels / s. Default 1 metre / s'),
    ('contact_hertz', 'real', 'Default 30'), ('contact_damping', 'real', 'Default 10'), ('contact_push_speed', 'real', 'pixels / s. Default 3 metres / s'),
    ('max_linear_speed', 'real', 'pixels / s. Default 400 metres / s'),
    ('body_capacity', 'int32', 'room to reserve up front'), ('shape_capacity', 'int32', ''), ('contact_capacity', 'int32', '')])
struct('Box2DBodyDef', 'box2d_body_create_def(world, def): every field is optional', [
    ('type', 'int32', 'Box2DBodyType. Default Static'), ('x', 'real', ''), ('y', 'real', ''), ('angle', 'real', 'degrees'),
    ('velocity_x', 'real', 'pixels / s'), ('velocity_y', 'real', ''), ('angular_velocity', 'real', 'degrees / s, counter-clockwise'),
    ('linear_damping', 'real', ''), ('angular_damping', 'real', ''), ('gravity_scale', 'real', 'Default 1'),
    ('sleep_threshold', 'real', 'pixels / s'), ('allow_sleep', 'bool', 'Default true'), ('awake', 'bool', 'Default true'),
    ('enabled', 'bool', 'Default true'), ('bullet', 'bool', 'continuous against moving bodies too'),
    ('lock_x', 'bool', ''), ('lock_y', 'bool', ''), ('lock_angle', 'bool', 'fixed rotation'),
    ('allow_fast_rotation', 'bool', 'no limit on spin: round things only, such as wheels'),
    ('contact_recycling', 'bool', 'Default true'), ('user', 'int32', 'your own integer. Default noone'),
    ('name', 'string', 'for debugging, at most 10 characters')])
struct('Box2DShapeDef', 'box2d_shape_def_create(def): every field is optional. One definition serves any number of shapes', [
    ('density', 'real', 'kg / m^2. Default 1'), ('friction', 'real', 'Default 0.6'), ('restitution', 'real', 'bounce, 0 - 1. Default 0'),
    ('rolling_resistance', 'real', '0 - 1'), ('tangent_speed', 'real', 'pixels / s: conveyor belt'),
    ('material', 'real', 'your own material number'), ('color', 'real', 'GameMaker colour for the debug drawing'),
    ('category', 'real', 'category bits. Default 1'), ('mask', 'real', 'bits it collides with. Default -1 (everything)'),
    ('group', 'int32', 'same negative number: never collide; same positive number: always'),
    ('sensor', 'bool', 'reports overlaps and never pushes'), ('sensor_events', 'bool', 'both the sensor and the visitor need it. Default: true for sensors, false for the rest'),
    ('contact_events', 'bool', 'ContactBegin / ContactEnd. Default false'), ('hit_events', 'bool', 'ContactHit. Default false'),
    ('contact_creation', 'bool', 'static shapes: look for contacts right away. Default true'),
    ('update_mass', 'bool', 'Default true; with false call box2d_body_update_mass after the last shape'),
    ('user', 'int32', 'your own integer. Default noone')])
struct('Box2DJointDef', 'box2d_joint_create_def(def): type, body_a and body_b are needed, the rest is optional and depends on the type', [
    ('type', 'int32', 'Box2DJointType'), ('body_a', 'real', ''), ('body_b', 'real', ''),
    ('x', 'real', 'world anchor for both bodies. Leave it out to use the local frames below'), ('y', 'real', ''),
    ('x2', 'real', 'distance and pogo joints: world anchor on body B'), ('y2', 'real', ''),
    ('axis', 'real', 'prismatic and wheel: direction of the axis in degrees. Default 0'),
    ('local_ax', 'real', 'anchor on body A from its origin, unrotated, pixels'), ('local_ay', 'real', ''), ('local_a_angle', 'real', 'degrees'),
    ('local_bx', 'real', 'anchor on body B'), ('local_by', 'real', ''), ('local_b_angle', 'real', ''),
    ('collide_connected', 'bool', 'Default false'), ('force_threshold', 'real', ''), ('torque_threshold', 'real', ''),
    ('enable_spring', 'bool', 'default: true when you give any spring value'), ('spring_hertz', 'real', ''), ('spring_damping', 'real', ''),
    ('enable_limit', 'bool', 'default: true when you give a limit'), ('lower_limit', 'real', 'pixels or degrees'), ('upper_limit', 'real', ''),
    ('enable_motor', 'bool', 'default: true when you give any motor value'), ('motor_speed', 'real', ''), ('max_motor_force', 'real', ''), ('max_motor_torque', 'real', ''),
    ('length', 'real', 'distance: rest length (default: the distance now). pogo: leg length'),
    ('min_spring_force', 'real', ''), ('max_spring_force', 'real', ''), ('target', 'real', ''),
    ('velocity_x', 'real', 'motor, mover'), ('velocity_y', 'real', ''), ('angular_velocity', 'real', ''),
    ('max_force_x', 'real', 'mover; motor: the force limit'), ('max_force_y', 'real', ''), ('max_torque', 'real', ''),
    ('linear_hertz', 'real', 'weld, motor'), ('linear_damping', 'real', ''), ('angular_hertz', 'real', ''), ('angular_damping', 'real', ''),
    ('max_spring_torque', 'real', ''),
    ('normal_x', 'real', 'pogo: ground normal'), ('normal_y', 'real', ''), ('max_tension', 'real', 'pogo'), ('max_compression', 'real', 'pogo'),
    ('impulse', 'real', 'pogo: warm start'), ('pogo_speed', 'real', 'pogo: warm start'), ('user', 'int32', 'your own integer. Default noone')])
struct('Box2DCharacterDef', 'box2d_character_create(world, def): every field is optional. Distances in pixels', [
    ('x', 'real', 'centre of the capsule'), ('y', 'real', ''), ('radius', 'real', 'Default 0.3 metres'), ('height', 'real', 'whole capsule. Default 1.6 metres'),
    ('max_speed', 'real', 'Default 6 metres / s'), ('jump_speed', 'real', 'Default 10 metres / s'), ('accelerate', 'real', 'Default 20'),
    ('friction', 'real', 'ground friction, 1 / s. Default 8'), ('stop_speed', 'real', 'Default 3 metres / s'), ('air_steer', 'real', '0 - 1. Default 0.2'),
    ('gravity', 'real', 'Default 30 metres / s^2'), ('max_fall_speed', 'real', 'Default 25 metres / s'),
    ('step_height', 'real', 'steps it climbs; the capsule floats this far above the ground. Default 0.4 metres'),
    ('max_slope', 'real', 'steepest ground in degrees. Default 45'), ('push', 'bool', 'push dynamic bodies it walks into. Default true'),
    ('push_force', 'real', 'weight on the ground body, kg * pixels / s^2. Default 50 newtons'),
    ('coyote_time', 'real', 'seconds it can still jump after leaving the ground. Default 0.08'), ('jump_buffer', 'real', 'seconds a jump press is kept. Default 0.1'),
    ('category', 'real', 'Default 1'), ('mask', 'real', 'Default -1')])

struct('Box2DHit', 'Closest hit of a ray. hit is false when there was none (the rest is then 0)', [
    ('hit', 'bool', ''), ('shape', 'real', ''), ('body', 'real', ''), ('user', 'int32', 'the user value of the body'),
    ('x', 'real', ''), ('y', 'real', ''), ('normal_x', 'real', ''), ('normal_y', 'real', ''), ('fraction', 'real', '0 = start, 1 = end')], True)
struct('Box2DVec2', 'A point or a vector', [('x', 'real', ''), ('y', 'real', '')], True)
struct('Box2DRect', 'A bounding box', [('x1', 'real', ''), ('y1', 'real', ''), ('x2', 'real', ''), ('y2', 'real', '')], True)
struct('Box2DReplayInfo', 'box2d_replay_get_info', [
    ('world', 'real', 'world handle to draw or query'), ('frame', 'int32', ''), ('frame_count', 'int32', ''), ('at_end', 'bool', ''),
    ('diverged', 'bool', 'true when the replay no longer matches the recording'), ('diverge_frame', 'int32', '-1 = never'),
    ('time_step', 'real', 'seconds')], True)
PROF = ('step pairs collide solve solver_setup constraints prepare_constraints integrate_velocities warm_start solve_impulses '
        'integrate_positions relax_impulses restitution store_impulses split_islands transforms sensor_hits joint_events hit_events '
        'refit bullets sleep_islands sensors').split()
struct('Box2DProfile', 'Milliseconds of the last step (box2d_world_get_profile)', [(p, 'real', '') for p in PROF], True)


def sec(t):
    w('// ' + '-' * 117 + '\n// ' + t + '\n// ' + '-' * 117 + '\n')


def fn(sig, comment, attr=''):
    """name(a, b:i, c:b, d:buf, e:Struct, f:s) -> ret. Types: i int32, b bool, s string, u nothing, default real. No "->": a Box2DError"""
    name, rest = sig.split('(', 1)
    args, ret = rest.rsplit(')', 1)
    ret = ret.replace('->', '').strip() or 'e'
    T = {'i': 'int32', 'b': 'bool', 's': 'string', 'r': 'real', 'e': 'int32', 'u': 'unit'}
    al = []
    for a in [x.strip() for x in args.split(',') if x.strip()]:
        n, _, t = a.partition(':')
        if t == 'buf':
            al.append('[type_hint = buffer] %s : gmval' % n)
        elif t and t[0].isupper():
            al.append('[type_hint = `%s`] %s : gmval' % (t, n))
        else:
            al.append('%s : %s' % (n, T[t or 'r']))
    for l in comment.split('\n'):
        w('// ' + l)
    if ret[0].isupper():
        w('[global, bind = typed_gml, type_hint = `%s`]' % ret)
        r = 'gmval'
    else:
        w('[global, %sbind = typed_gml]' % attr)
        r = T[ret]
    w('function box2d_%s(%s) : %s;\n' % (name, ', '.join(al), r))


sec('General')
fn('get_version() -> s', '"GMBox2D3 1.0.0 (Box2D 3.2.0)"')
fn('last_error_code() -> i', 'Box2DError of the last call (Ok when it worked)')
fn('last_error() -> s', 'Message of the last call that failed ("" after a call that worked)')
fn('is_valid(handle) -> b', 'true while `handle` is a live world, body, shape, joint, chain, contact or character')
fn('handle_kind(handle) -> i', 'Box2DKind of a handle (it may be destroyed already)')
fn('destroy_all() -> u', 'Destroys every world, definition and replay. Also runs by itself when the game ends', 'finish_fn, ')

sec('Worlds')
fn('world_create(gravity_x, gravity_y, pixels_per_metre) -> r', 'Makes a world. Gravity in pixels / s^2: box2d_world_create(0, 320, 32) is 10 m / s^2 at 32 pixels per metre. 0 = failed')
fn('world_create_def(def:Box2DWorldDef) -> r', 'Makes a world from a Box2DWorldDef')
fn('world_destroy(world)', 'Destroys a world and everything in it')
fn('world_get(world, param:i) -> r', 'Box2DWorldParam value')
fn('world_set(world, param:i, value)', 'Sets a Box2DWorldParam value')
fn('world_step(world, seconds, sub_steps:i)', 'One step of exactly `seconds`, for games that run their own fixed steps. Most games want box2d_world_update')
fn('world_update(world, seconds) -> i', 'Advances the world by real time (delta_time / 1000000) in fixed steps of 1 / FixedHz: the simulation plays the same at 30, 60 and\n120 fps. Returns the steps run (0 is normal at high frame rates). Positions read afterwards are interpolated for smooth drawing')
fn('world_update_begin(world, seconds) -> i', 'For forces and game logic per fixed step: returns the steps to run now; call box2d_world_update_step that many times')
fn('world_update_step(world)', 'Runs one fixed step of box2d_world_update_begin')
fn('world_count_moves(world) -> i', 'How many records box2d_world_read_moves writes now')
fn('world_read_moves(world, buffer:buf, offset:i) -> i', 'Every body that moved since the last step or update, in one call. 16 bytes each: s32 user (Box2DBodyParam.User), f32 x, f32 y,\nf32 angle (degrees). Interpolated after box2d_world_update. Returns how many')
fn('world_read_moves_ext(world, buffer:buf, offset:i) -> i', 'The same with more: 32 bytes each: s32 user, f32 x, f32 y, f32 angle, f64 body, f32 velocity x, f32 velocity y')
fn('world_count_events(world, kinds:i) -> i', 'How many events of these Box2DEvent kinds the last step or update made')
fn('world_read_events(world, kinds:i, buffer:buf, offset:i) -> i', 'Events of the last step (or of every step of the last update), in order. 64 bytes each: s32 kind (Box2DEvent), s32 step (within the\nupdate), f64 a, f64 b (shapes; the joint or the body for Joint / BodySleep), f64 contact, s32 user a, s32 user b (of the bodies),\nf32 x, f32 y, f32 normal x, f32 normal y, f32 speed (ContactBegin and ContactHit: where, from a to b, how fast), s32 0. Shapes of end events may be destroyed already')
fn('world_explode(world, x, y, radius, falloff, impulse_per_length, mask)', 'Pushes dynamic bodies away from a point (negative impulse: pulls them in). The impulse is per pixel of outline facing the blast and\nfades to 0 over `falloff` pixels beyond the radius. mask -1 = everything')
fn('world_get_bounds(world) -> Box2DRect', 'Box around every shape of the world')
fn('world_get_profile(world) -> Box2DProfile', 'Where the time of the last step went')
fn('world_get_hash(world) -> s', 'Hash of the whole simulation state, 16 hex digits. Equal hashes on two machines mean equal simulations')
fn('world_rebuild_static_tree(world)', 'Rebuilds the static tree after big changes to static bodies')

sec('Queries. category / mask: bits of the query and the categories it may hit (-1 = everything).\n// Rays and casts pass through sensors; overlap queries find them')
fn('world_cast_ray(world, x1, y1, x2, y2, category, mask) -> Box2DHit', 'Closest hit of a ray from (x1, y1) to (x2, y2)')
HR = 'Hit records are 32 bytes: f64 shape, f32 x, f32 y, f32 normal x, f32 normal y, f32 fraction, s32 user (of the body)'
fn('world_cast_ray_all(world, x1, y1, x2, y2, category, mask, buffer:buf, offset:i) -> i', 'Every hit of a ray, nearest first. ' + HR)
fn('world_cast_rays(world, rays:buf, rays_offset:i, count:i, category, mask, buffer:buf, offset:i) -> i', 'Many rays in one call. Each ray is 16 bytes: f32 x1, y1, x2, y2. Writes one hit record per ray (shape 0 = no hit) and returns how many\nrays hit')
fn('world_cast_circle(world, x, y, radius, dx, dy, category, mask, buffer:buf, offset:i) -> i', 'Moves a circle by (dx, dy) and returns every hit, nearest first, as hit records')
fn('world_cast_capsule(world, x1, y1, x2, y2, radius, dx, dy, category, mask, buffer:buf, offset:i) -> i', 'The same with a capsule')
fn('world_cast_box(world, x, y, width, height, angle, dx, dy, category, mask, buffer:buf, offset:i) -> i', 'The same with a box centred at (x, y)')
fn('world_cast_polygon(world, points:buf, points_offset:i, count:i, radius, dx, dy, category, mask, buffer:buf, offset:i) -> i', 'The same with a convex polygon: up to 8 points of f32 x, y in the world, rounded by radius')
OR = 'Overlap records are 16 bytes: f64 shape, s32 user (of the body), s32 0'
fn('world_overlap_point(world, x, y, category, mask, buffer:buf, offset:i) -> i', 'Every shape at a point. ' + OR)
fn('world_overlap_rect(world, x1, y1, x2, y2, category, mask, buffer:buf, offset:i) -> i', 'Every shape whose bounding box touches a rectangle (fast, may include near misses)')
fn('world_overlap_circle(world, x, y, radius, category, mask, buffer:buf, offset:i) -> i', 'Every shape that touches a circle')
fn('world_overlap_capsule(world, x1, y1, x2, y2, radius, category, mask, buffer:buf, offset:i) -> i', 'Every shape that touches a capsule')
fn('world_overlap_box(world, x, y, width, height, angle, category, mask, buffer:buf, offset:i) -> i', 'Every shape that touches a rotated box centred at (x, y)')
fn('world_overlap_polygon(world, points:buf, points_offset:i, count:i, radius, category, mask, buffer:buf, offset:i) -> i', 'Every shape that touches a convex polygon')

sec('Drawing')
fn('world_debug_build(world, flags:i, x1, y1, x2, y2) -> i', 'Builds coloured triangles and lines of everything inside a rectangle (your camera). flags: Box2DDebug. Returns the triangle vertices.\nbox2d_world_draw in GMBox2D3_Tools does all of it')
fn('debug_count_lines() -> i', 'Line vertices of the last box2d_world_debug_build')
fn('debug_read_triangles(buffer:buf, offset:i) -> i', 'The triangle vertices, 12 bytes each: f32 x, f32 y, u32 colour (a vertex format of position + colour)')
fn('debug_read_lines(buffer:buf, offset:i) -> i', 'The line vertices, same format')
fn('body_set_quad(body, width, height, origin_x, origin_y, u1, v1, u2, v2, color, alpha)', 'Gives a body a textured rectangle for box2d_world_read_quads: size and origin in pixels, texture coordinates, GameMaker colour.\nbox2d_body_set_sprite in GMBox2D3_Tools fills it from a sprite')
fn('body_clear_quad(body)', 'Takes the rectangle away')
fn('world_count_quads(world) -> i', 'How many bodies have a rectangle')
fn('world_read_quads(world, buffer:buf, offset:i, depth, x1, y1, x2, y2) -> i', 'Vertices of every rectangle near the given one (your camera), at its interpolated position: the whole world in one vertex_submit.\n6 vertices of 24 bytes each: f32 x, y, depth, u32 colour, f32 u, v (position 3D + colour + texcoord). Returns the vertices written')

sec('Snapshots and recordings')
fn('world_snapshot_size(world) -> i', 'Bytes box2d_world_snapshot_save needs')
fn('world_snapshot_save(world, buffer:buf, offset:i) -> i', 'Saves the whole simulation state (for rollback, undo or save games). Returns the bytes written. Snapshots only load in the same version')
fn('world_snapshot_restore(world, buffer:buf, offset:i, size:i)', 'Puts a world back to a snapshot. Handles, user values and characters of that moment are valid again')
fn('world_create_from_snapshot(buffer:buf, offset:i, size:i) -> r', 'Makes a new world from a snapshot, with new handles')
fn('world_record_start(world)', 'Starts recording every call and step, for box2d_replay_* or the samples app of Box2D. A recording of a 64-bit device only replays on 64-bit devices, one of a browser only in browsers and on 32-bit devices')
fn('world_record_stop(world) -> i', 'Stops and returns the size of the recording in bytes')
fn('world_record_save(world, buffer:buf, offset:i) -> i', 'Copies the recording into a buffer. Returns the bytes written')
fn('replay_create(buffer:buf, offset:i, size:i, pixels_per_metre) -> i', 'Opens a recording. Returns a replay number, 0 = failed')
fn('replay_step(replay:i) -> b', 'Plays one step. false at the end')
fn('replay_seek(replay:i, frame:i)', 'Goes to a step')
fn('replay_get_info(replay:i) -> Box2DReplayInfo', 'Where it is, and the world to draw')
fn('replay_destroy(replay:i)', 'Closes a replay and its world')

sec('Bodies')
fn('body_create(world, type:i, x, y, angle) -> r', 'Makes a body (Box2DBodyType) without shapes. 0 = failed')
fn('body_create_def(world, def:Box2DBodyDef) -> r', 'Makes a body from a Box2DBodyDef')
fn('body_destroy(body)', 'Destroys a body with its shapes and joints')
fn('body_get(body, param:i) -> r', 'Box2DBodyParam value')
fn('body_set(body, param:i, value)', 'Sets a Box2DBodyParam value')
for n, c in (('x', 'Position of the origin of the body, pixels'), ('y', 'Position of the origin of the body, pixels'),
             ('angle', 'Angle in degrees, counter-clockwise like image_angle (-180 - 180)'),
             ('velocity_x', 'Pixels / s'), ('velocity_y', 'Pixels / s'), ('angular_velocity', 'Degrees / s, counter-clockwise')):
    fn('body_get_%s(body) -> r' % n, c)
fn('body_set_transform(body, x, y, angle)', 'Teleports a body. Make bodies where they belong instead: teleporting is slow')
fn('body_set_target(body, x, y, angle, seconds, wake:b)', 'Sets the velocity that takes a body there in `seconds` (the length of a step): the way to move platforms')
fn('body_set_velocity(body, velocity_x, velocity_y)', 'Pixels / s')
fn('body_set_angular_velocity(body, degrees)', 'Degrees / s, counter-clockwise')
fn('body_apply_force(body, force_x, force_y, x, y, wake:b)', 'Force at a world point for the next step: kg * pixels / s^2')
fn('body_apply_force_center(body, force_x, force_y, wake:b)', 'Force at the centre of mass')
fn('body_apply_torque(body, torque, wake:b)', 'kg * pixels^2 / s^2 (inertia * radians / s^2), counter-clockwise')
fn('body_apply_impulse(body, impulse_x, impulse_y, x, y, wake:b)', 'Impulse at a world point: kg * pixels / s, so mass * speed')
fn('body_apply_impulse_center(body, impulse_x, impulse_y, wake:b)', 'Impulse at the centre of mass')
fn('body_apply_angular_impulse(body, impulse, wake:b)', 'kg * pixels^2 / s (inertia * radians / s), counter-clockwise')
fn('body_clear_forces(body)', 'Drops the forces and torque applied since the last step')
fn('body_set_mass(body, mass, center_x, center_y, inertia)', 'Overrides the mass that comes from the shapes: kg, centre from the origin, kg * pixels^2 about that centre')
fn('body_update_mass(body)', 'Mass from the shapes again')
fn('body_wake_touching(body)', 'Wakes every body that touches this one')
fn('body_set_name(body, name:s)', 'For debugging, at most 10 characters')
fn('body_get_name(body) -> s', 'The name')
fn('body_to_world(body, x, y) -> Box2DVec2', 'A point of the body (from its origin, unrotated) in the world')
fn('body_to_local(body, x, y) -> Box2DVec2', 'A world point in the body')
fn('body_point_velocity(body, x, y) -> Box2DVec2', 'Velocity of the body at a world point, pixels / s')
fn('body_get_bounds(body) -> Box2DRect', 'Box around the shapes of the body')
fn('body_read_shapes(body, buffer:buf, offset:i) -> i', 'Shape handles, f64 each')
fn('body_read_joints(body, buffer:buf, offset:i) -> i', 'Joint handles, f64 each')
CR = 'Contact records are 88 bytes: f64 contact, f64 shape a, f64 shape b, f32 normal x, f32 normal y (from a to b), s32 points, s32 0, then\n2 points of f32 x, y, separation, normal impulse, tangent impulse, normal velocity'
fn('body_read_contacts(body, buffer:buf, offset:i) -> i', 'Contacts of the body that touch now. ' + CR)

sec('Shapes. definition: a number from box2d_shape_def_create, or 0 for the defaults.\n// After changing the geometry of a shape call box2d_body_update_mass')
fn('shape_def_create(def:Box2DShapeDef) -> i', 'Keeps a Box2DShapeDef for the shape_create functions. Returns its number, 0 = failed')
fn('shape_def_destroy(definition:i)', 'Frees a definition. Shapes made with it are not affected')
fn('shape_create_circle(body, definition:i, x, y, radius) -> r', 'Adds a circle. Positions are from the origin of the body, unrotated. 0 = failed')
fn('shape_create_capsule(body, definition:i, x1, y1, x2, y2, radius) -> r', 'Adds a capsule: a line with round ends')
fn('shape_create_box(body, definition:i, width, height, x, y, angle, radius) -> r', 'Adds a box of this size, centred at (x, y). radius > 0 rounds the corners (inside the size)')
fn('shape_create_polygon(body, definition:i, points:buf, offset:i, count:i, radius) -> r', 'Adds the convex hull of points (f32 x, y each; at most 8 corners). radius > 0 makes it bigger and round')
fn('shape_create_segment(body, definition:i, x1, y1, x2, y2) -> r', 'Adds a line that collides on both sides')
fn('shape_create_chain_segment(body, definition:i, ghost_x1, ghost_y1, x1, y1, x2, y2, ghost_x2, ghost_y2) -> r', 'Adds one smooth one-sided segment with the far points of its neighbours. Most games want box2d_chain_create')
fn('shape_destroy(shape, update_mass:b)', 'Removes a shape from its body')
fn('shape_get(shape, param:i) -> r', 'Box2DShapeParam value')
fn('shape_set(shape, param:i, value)', 'Sets a Box2DShapeParam value')
fn('shape_set_filter(shape, category, mask, group:i)', 'All three filter values at once')
fn('shape_set_one_way(shape, normal_x, normal_y)', 'One-way platform: the shape only stops things on the side the normal points to ((0, -1) = from above), also for characters.\n(0, 0) turns it off. The direction turns with the body')
fn('shape_set_circle(shape, x, y, radius)', 'Turns the shape into a circle')
fn('shape_set_capsule(shape, x1, y1, x2, y2, radius)', 'Turns the shape into a capsule')
fn('shape_set_box(shape, width, height, x, y, angle, radius)', 'Turns the shape into a box')
fn('shape_set_polygon(shape, points:buf, offset:i, count:i, radius)', 'Turns the shape into a convex polygon')
fn('shape_set_segment(shape, x1, y1, x2, y2)', 'Turns the shape into a segment')
fn('shape_read_geometry(shape, buffer:buf, offset:i) -> i', 'The points of the shape (f32 x, y each, from the origin of the body) and then its radius (f32). Returns the points')
fn('shape_test_point(shape, x, y) -> b', 'true when a world point is inside')
fn('shape_cast_ray(shape, x1, y1, x2, y2) -> Box2DHit', 'A ray against this shape only')
fn('shape_closest_point(shape, x, y) -> Box2DVec2', 'The point of the shape closest to a world point')
fn('shape_get_bounds(shape) -> Box2DRect', 'Box around the shape')
fn('shape_apply_wind(shape, wind_x, wind_y, drag, lift, wake:b)', 'Wind on a circle, capsule or polygon, pixels / s. Call it every step')
fn('shape_read_contacts(shape, buffer:buf, offset:i) -> i', 'Contacts of the shape that touch now, as contact records (box2d_body_read_contacts)')
fn('shape_read_overlaps(shape, buffer:buf, offset:i) -> i', 'Shapes inside this sensor after the last step, as overlap records (box2d_world_overlap_point)')
fn('shape_distance(shape_a, shape_b) -> r', 'Distance between two shapes of any body, pixels. 0 = they touch or overlap')
fn('contact_read(contact, buffer:buf, offset:i) -> i', 'One contact (from an event) as a contact record. 0 when it is gone')

sec('Chains: smooth ground made of one-sided segments')
fn('chain_create(body, definition:i, points:buf, offset:i, count:i, loop:b) -> r', 'Smooth terrain without snagging. Points are f32 x, y. List ground from left to right (solid below), and closed loops clockwise on\nscreen (solid inside). Open chains: the first and last points are only guides, so at least 4 points. 0 = failed')
fn('chain_destroy(chain)', 'Removes a chain')
fn('chain_count(chain) -> i', 'Segments of the chain')
fn('chain_read_segments(chain, buffer:buf, offset:i) -> i', 'Shape handles of the segments, f64 each')
fn('chain_set_material(chain, segment:i, friction, restitution, rolling_resistance, tangent_speed, material)', 'Surface of one segment, or of all with segment -1')

sec('Joints. Anchors are world points at the moment the joint is made')
fn('joint_create_def(def:Box2DJointDef) -> r', 'Makes any joint from a Box2DJointDef. 0 = failed')
fn('joint_create_distance(body_a, body_b, x1, y1, x2, y2) -> r', 'Keeps a point of A and a point of B at the distance they have now')
fn('joint_create_revolute(body_a, body_b, x, y) -> r', 'A hinge')
fn('joint_create_prismatic(body_a, body_b, x, y, axis) -> r', 'A slider along a direction in degrees')
fn('joint_create_wheel(body_a, body_b, x, y, axis) -> r', 'B is a wheel of A with suspension along a direction in degrees (90 = up)')
fn('joint_create_weld(body_a, body_b, x, y) -> r', 'Glues two bodies as they are now')
fn('joint_create_motor(body_a, body_b) -> r', 'Drives B relative to A (Box2DJointParam: VelocityX / Y, AngularVelocity, MaxForceX, MaxTorque, LinearHertz, AngularHertz...)')
fn('joint_create_filter(body_a, body_b) -> r', 'The two bodies never collide with each other')
fn('joint_destroy(joint)', 'Destroys a joint and wakes its bodies')
fn('joint_get(joint, param:i) -> r', 'Box2DJointParam value')
fn('joint_set(joint, param:i, value)', 'Sets a Box2DJointParam value')
fn('joint_set_limits(joint, lower, upper)', 'Both limits at once, pixels or degrees, and turns the limit on')
fn('joint_set_frame_a(joint, x, y, angle)', 'Anchor on body A from its origin, and the axis angle')
fn('joint_set_frame_b(joint, x, y, angle)', 'Anchor on body B')
fn('joint_wake(joint)', 'Wakes both bodies')

sec('Characters: a capsule you steer (the character mover of Box2D). Not a body: it collides with the world and pushes bodies, nothing pushes it')
fn('character_create(world, def:Box2DCharacterDef) -> r', 'Makes a platform character. 0 = failed')
fn('character_destroy(character)', 'Destroys it (its world does that too)')
fn('character_update(character, seconds, throttle)', 'One step of walking, falling, steps, slopes and jumping. throttle: -1 left, 1 right. Call it once per fixed step, before the step')
fn('character_jump(character) -> b', 'Jumps, or remembers the press for jump_buffer seconds. true when it left the ground now')
fn('character_cut_jump(character, factor)', 'For short hops: multiplies the upward speed, e.g. 0.5 when the button is released')
fn('character_drop(character, seconds)', 'Falls through one-way platforms for this long')
fn('character_move(character, dx, dy) -> i', 'Only slides along the world by (dx, dy), without gravity or ground: top-down games. Returns the surfaces it touches')
fn('character_teleport(character, x, y)', 'Puts it somewhere else')
fn('character_get(character, param:i) -> r', 'Box2DCharacterParam value')
fn('character_set(character, param:i, value)', 'Sets a Box2DCharacterParam value')
PL = 'Plane records are 32 bytes: f64 shape, f32 normal x, f32 normal y, f32 offset, f32 point x, f32 point y, s32 user'
fn('world_cast_mover(world, x1, y1, x2, y2, radius, dx, dy, category, mask) -> r', 'For your own character code: how far a capsule can move, 0 - 1')
fn('world_collide_mover(world, x1, y1, x2, y2, radius, category, mask, buffer:buf, offset:i) -> i', 'For your own character code: the planes a capsule touches. ' + PL)
fn('solve_planes(dx, dy, planes:buf, offset:i, count:i) -> Box2DVec2', 'The move closest to (dx, dy) that leaves every plane record')
fn('clip_vector(x, y, planes:buf, offset:i, count:i) -> Box2DVec2', 'A velocity without the part that goes into the planes')

open(OUT, 'w', newline='\n').write('\n'.join(o))
print('wrote spec.gmidl:', sum(1 for l in o if l.startswith('function')), 'functions')
