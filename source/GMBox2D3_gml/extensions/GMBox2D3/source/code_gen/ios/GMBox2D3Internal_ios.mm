// ##### extgen :: Auto-generated file do not edit!! #####

#import "GMBox2D3Internal_ios.h"
#import "native/GMBox2D3Internal_exports.h"
#import <objc/runtime.h>


extern "C" const char* extOptGetString(char* _ext, char* _opt);

// Adapter: matches const signature expected by the C++ API
static const char* ExtOptGetString(const char* ext, const char* opt)
{
    return extOptGetString(const_cast<char*>(ext), const_cast<char*>(opt));
}

static BOOL GMIsSubclassOf(Class cls, Class base)
{
    for (Class c = cls; c != Nil; c = class_getSuperclass(c)) {
        if (c == base) return YES;
    }
    return NO;
}

static void GMInjectSelectorsIntoSubclass(Class subclass, Class base)
{
    // Build set of methods already defined on subclass
    unsigned subCount = 0;
    Method *subList = class_copyMethodList(subclass, &subCount);

    CFMutableSetRef owned = CFSetCreateMutable(kCFAllocatorDefault, 0, NULL);
    for (unsigned i = 0; i < subCount; ++i) {
        CFSetAddValue(owned, method_getName(subList[i]));
    }

    // Walk base class methods
    unsigned baseCount = 0;
    Method *baseList = class_copyMethodList(base, &baseCount);

    for (unsigned i = 0; i < baseCount; ++i) {
        SEL sel = method_getName(baseList[i]);
        const char *name = sel_getName(sel);

        // Only inject extension selectors (methods prefixed with __EXT_NATIVE__)
        if (!name || strncmp(name, "__EXT_NATIVE__", 13) != 0) continue;

        // Add only if subclass doesn't already have it
        if (!CFSetContainsValue(owned, sel)) {
            IMP imp = method_getImplementation(baseList[i]);
            const char *types = method_getTypeEncoding(baseList[i]);
            if (class_addMethod(subclass, sel, imp, types)) {
                CFSetAddValue(owned, sel);
            }
        }
    }

    if (subList) free(subList);
    if (baseList) free(baseList);
    if (owned) CFRelease(owned);
}

@implementation GMBox2D3Internal

+ (void)load
{
    // Find all loaded classes
    int num = objc_getClassList(NULL, 0);
    if (num <= 0) return;

    Class *classes = (Class *)malloc(sizeof(Class) * (unsigned)num);
    num = objc_getClassList(classes, num);

    Class base = [GMBox2D3Internal class];

    for (int i = 0; i < num; ++i) {
        Class cls = classes[i];
        if (cls == base) continue;

        // We only care about direct or indirect subclasses
        if (GMIsSubclassOf(cls, base)) {
            GMInjectSelectorsIntoSubclass(cls, base);
        }
    }

    free(classes);

    gm::details::GMRTRunnerInterface ri{};
    ri.ExtOptGetString = &ExtOptGetString;
    GMExtensionInitialise(&ri, sizeof(ri));
}

- (char*)__EXT_NATIVE__box2d_get_version
{
    return __EXT_NATIVE__box2d_get_version();
}
- (double)__EXT_NATIVE__box2d_last_error_code
{
    return __EXT_NATIVE__box2d_last_error_code();
}
- (char*)__EXT_NATIVE__box2d_last_error
{
    return __EXT_NATIVE__box2d_last_error();
}
- (double)__EXT_NATIVE__box2d_is_valid:(double)handle
{
    return __EXT_NATIVE__box2d_is_valid(handle);
}
- (double)__EXT_NATIVE__box2d_handle_kind:(double)handle
{
    return __EXT_NATIVE__box2d_handle_kind(handle);
}
- (double)__EXT_NATIVE__box2d_destroy_all
{
    return __EXT_NATIVE__box2d_destroy_all();
}
- (double)__EXT_NATIVE__box2d_world_create:(double)gravity_x arg1:(double)gravity_y arg2:(double)pixels_per_metre
{
    return __EXT_NATIVE__box2d_world_create(gravity_x, gravity_y, pixels_per_metre);
}
- (double)__EXT_NATIVE__box2d_world_create_def:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_create_def(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_destroy:(double)world
{
    return __EXT_NATIVE__box2d_world_destroy(world);
}
- (double)__EXT_NATIVE__box2d_world_get:(double)world arg1:(double)param
{
    return __EXT_NATIVE__box2d_world_get(world, param);
}
- (double)__EXT_NATIVE__box2d_world_set:(double)world arg1:(double)param arg2:(double)value
{
    return __EXT_NATIVE__box2d_world_set(world, param, value);
}
- (double)__EXT_NATIVE__box2d_world_step:(double)world arg1:(double)seconds arg2:(double)sub_steps
{
    return __EXT_NATIVE__box2d_world_step(world, seconds, sub_steps);
}
- (double)__EXT_NATIVE__box2d_world_update:(double)world arg1:(double)seconds
{
    return __EXT_NATIVE__box2d_world_update(world, seconds);
}
- (double)__EXT_NATIVE__box2d_world_update_begin:(double)world arg1:(double)seconds
{
    return __EXT_NATIVE__box2d_world_update_begin(world, seconds);
}
- (double)__EXT_NATIVE__box2d_world_update_step:(double)world
{
    return __EXT_NATIVE__box2d_world_update_step(world);
}
- (double)__EXT_NATIVE__box2d_world_count_moves:(double)world
{
    return __EXT_NATIVE__box2d_world_count_moves(world);
}
- (double)__EXT_NATIVE__box2d_world_read_moves:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_read_moves(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_read_moves_ext:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_read_moves_ext(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_count_events:(double)world arg1:(double)kinds
{
    return __EXT_NATIVE__box2d_world_count_events(world, kinds);
}
- (double)__EXT_NATIVE__box2d_world_read_events:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_read_events(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_explode:(double)world arg1:(double)x arg2:(double)y arg3:(double)radius arg4:(double)falloff arg5:(double)impulse_per_length arg6:(double)mask
{
    return __EXT_NATIVE__box2d_world_explode(world, x, y, radius, falloff, impulse_per_length, mask);
}
- (double)__EXT_NATIVE__box2d_world_get_bounds:(double)world arg1:(char*)__ret_buffer arg2:(double)__ret_buffer_length
{
    return __EXT_NATIVE__box2d_world_get_bounds(world, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_get_profile:(double)world arg1:(char*)__ret_buffer arg2:(double)__ret_buffer_length
{
    return __EXT_NATIVE__box2d_world_get_profile(world, __ret_buffer, __ret_buffer_length);
}
- (char*)__EXT_NATIVE__box2d_world_get_hash:(double)world
{
    return __EXT_NATIVE__box2d_world_get_hash(world);
}
- (double)__EXT_NATIVE__box2d_world_rebuild_static_tree:(double)world
{
    return __EXT_NATIVE__box2d_world_rebuild_static_tree(world);
}
- (double)__EXT_NATIVE__box2d_world_cast_ray:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length
{
    return __EXT_NATIVE__box2d_world_cast_ray(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_cast_ray_all:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_cast_ray_all(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_cast_rays:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_cast_rays(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_cast_circle:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_cast_circle(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_cast_capsule:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_cast_capsule(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_cast_box:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_cast_box(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_cast_polygon:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_cast_polygon(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_overlap_point:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_overlap_point(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_overlap_rect:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_overlap_rect(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_overlap_circle:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_overlap_circle(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_overlap_capsule:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_overlap_capsule(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_overlap_box:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_overlap_box(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_overlap_polygon:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_overlap_polygon(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_debug_build:(double)world arg1:(double)flags arg2:(double)x1 arg3:(double)y1 arg4:(double)x2 arg5:(double)y2
{
    return __EXT_NATIVE__box2d_world_debug_build(world, flags, x1, y1, x2, y2);
}
- (double)__EXT_NATIVE__box2d_debug_count_lines
{
    return __EXT_NATIVE__box2d_debug_count_lines();
}
- (double)__EXT_NATIVE__box2d_debug_read_triangles:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_debug_read_triangles(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_debug_read_lines:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_debug_read_lines(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_body_set_quad:(double)body arg1:(double)width arg2:(double)height arg3:(double)origin_x arg4:(double)origin_y arg5:(double)u1 arg6:(double)v1 arg7:(double)u2 arg8:(double)v2 arg9:(double)color arg10:(double)alpha
{
    return __EXT_NATIVE__box2d_body_set_quad(body, width, height, origin_x, origin_y, u1, v1, u2, v2, color, alpha);
}
- (double)__EXT_NATIVE__box2d_body_clear_quad:(double)body
{
    return __EXT_NATIVE__box2d_body_clear_quad(body);
}
- (double)__EXT_NATIVE__box2d_world_count_quads:(double)world
{
    return __EXT_NATIVE__box2d_world_count_quads(world);
}
- (double)__EXT_NATIVE__box2d_world_read_quads:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_read_quads(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_snapshot_size:(double)world
{
    return __EXT_NATIVE__box2d_world_snapshot_size(world);
}
- (double)__EXT_NATIVE__box2d_world_snapshot_save:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_snapshot_save(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_snapshot_restore:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_snapshot_restore(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_create_from_snapshot:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_create_from_snapshot(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_world_record_start:(double)world
{
    return __EXT_NATIVE__box2d_world_record_start(world);
}
- (double)__EXT_NATIVE__box2d_world_record_stop:(double)world
{
    return __EXT_NATIVE__box2d_world_record_stop(world);
}
- (double)__EXT_NATIVE__box2d_world_record_save:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_record_save(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_replay_create:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_replay_create(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_replay_step:(double)replay
{
    return __EXT_NATIVE__box2d_replay_step(replay);
}
- (double)__EXT_NATIVE__box2d_replay_seek:(double)replay arg1:(double)frame
{
    return __EXT_NATIVE__box2d_replay_seek(replay, frame);
}
- (double)__EXT_NATIVE__box2d_replay_get_info:(double)replay arg1:(char*)__ret_buffer arg2:(double)__ret_buffer_length
{
    return __EXT_NATIVE__box2d_replay_get_info(replay, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__box2d_replay_destroy:(double)replay
{
    return __EXT_NATIVE__box2d_replay_destroy(replay);
}
- (double)__EXT_NATIVE__box2d_body_create:(double)world arg1:(double)type arg2:(double)x arg3:(double)y arg4:(double)angle
{
    return __EXT_NATIVE__box2d_body_create(world, type, x, y, angle);
}
- (double)__EXT_NATIVE__box2d_body_create_def:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_body_create_def(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_body_destroy:(double)body
{
    return __EXT_NATIVE__box2d_body_destroy(body);
}
- (double)__EXT_NATIVE__box2d_body_get:(double)body arg1:(double)param
{
    return __EXT_NATIVE__box2d_body_get(body, param);
}
- (double)__EXT_NATIVE__box2d_body_set:(double)body arg1:(double)param arg2:(double)value
{
    return __EXT_NATIVE__box2d_body_set(body, param, value);
}
- (double)__EXT_NATIVE__box2d_body_get_x:(double)body
{
    return __EXT_NATIVE__box2d_body_get_x(body);
}
- (double)__EXT_NATIVE__box2d_body_get_y:(double)body
{
    return __EXT_NATIVE__box2d_body_get_y(body);
}
- (double)__EXT_NATIVE__box2d_body_get_angle:(double)body
{
    return __EXT_NATIVE__box2d_body_get_angle(body);
}
- (double)__EXT_NATIVE__box2d_body_get_velocity_x:(double)body
{
    return __EXT_NATIVE__box2d_body_get_velocity_x(body);
}
- (double)__EXT_NATIVE__box2d_body_get_velocity_y:(double)body
{
    return __EXT_NATIVE__box2d_body_get_velocity_y(body);
}
- (double)__EXT_NATIVE__box2d_body_get_angular_velocity:(double)body
{
    return __EXT_NATIVE__box2d_body_get_angular_velocity(body);
}
- (double)__EXT_NATIVE__box2d_body_set_transform:(double)body arg1:(double)x arg2:(double)y arg3:(double)angle
{
    return __EXT_NATIVE__box2d_body_set_transform(body, x, y, angle);
}
- (double)__EXT_NATIVE__box2d_body_set_target:(double)body arg1:(double)x arg2:(double)y arg3:(double)angle arg4:(double)seconds arg5:(double)wake
{
    return __EXT_NATIVE__box2d_body_set_target(body, x, y, angle, seconds, wake);
}
- (double)__EXT_NATIVE__box2d_body_set_velocity:(double)body arg1:(double)velocity_x arg2:(double)velocity_y
{
    return __EXT_NATIVE__box2d_body_set_velocity(body, velocity_x, velocity_y);
}
- (double)__EXT_NATIVE__box2d_body_set_angular_velocity:(double)body arg1:(double)degrees
{
    return __EXT_NATIVE__box2d_body_set_angular_velocity(body, degrees);
}
- (double)__EXT_NATIVE__box2d_body_apply_force:(double)body arg1:(double)force_x arg2:(double)force_y arg3:(double)x arg4:(double)y arg5:(double)wake
{
    return __EXT_NATIVE__box2d_body_apply_force(body, force_x, force_y, x, y, wake);
}
- (double)__EXT_NATIVE__box2d_body_apply_force_center:(double)body arg1:(double)force_x arg2:(double)force_y arg3:(double)wake
{
    return __EXT_NATIVE__box2d_body_apply_force_center(body, force_x, force_y, wake);
}
- (double)__EXT_NATIVE__box2d_body_apply_torque:(double)body arg1:(double)torque arg2:(double)wake
{
    return __EXT_NATIVE__box2d_body_apply_torque(body, torque, wake);
}
- (double)__EXT_NATIVE__box2d_body_apply_impulse:(double)body arg1:(double)impulse_x arg2:(double)impulse_y arg3:(double)x arg4:(double)y arg5:(double)wake
{
    return __EXT_NATIVE__box2d_body_apply_impulse(body, impulse_x, impulse_y, x, y, wake);
}
- (double)__EXT_NATIVE__box2d_body_apply_impulse_center:(double)body arg1:(double)impulse_x arg2:(double)impulse_y arg3:(double)wake
{
    return __EXT_NATIVE__box2d_body_apply_impulse_center(body, impulse_x, impulse_y, wake);
}
- (double)__EXT_NATIVE__box2d_body_apply_angular_impulse:(double)body arg1:(double)impulse arg2:(double)wake
{
    return __EXT_NATIVE__box2d_body_apply_angular_impulse(body, impulse, wake);
}
- (double)__EXT_NATIVE__box2d_body_clear_forces:(double)body
{
    return __EXT_NATIVE__box2d_body_clear_forces(body);
}
- (double)__EXT_NATIVE__box2d_body_set_mass:(double)body arg1:(double)mass arg2:(double)center_x arg3:(double)center_y arg4:(double)inertia
{
    return __EXT_NATIVE__box2d_body_set_mass(body, mass, center_x, center_y, inertia);
}
- (double)__EXT_NATIVE__box2d_body_update_mass:(double)body
{
    return __EXT_NATIVE__box2d_body_update_mass(body);
}
- (double)__EXT_NATIVE__box2d_body_wake_touching:(double)body
{
    return __EXT_NATIVE__box2d_body_wake_touching(body);
}
- (double)__EXT_NATIVE__box2d_body_set_name:(double)body arg1:(char*)name
{
    return __EXT_NATIVE__box2d_body_set_name(body, name);
}
- (char*)__EXT_NATIVE__box2d_body_get_name:(double)body
{
    return __EXT_NATIVE__box2d_body_get_name(body);
}
- (double)__EXT_NATIVE__box2d_body_to_world:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length
{
    return __EXT_NATIVE__box2d_body_to_world(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__box2d_body_to_local:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length
{
    return __EXT_NATIVE__box2d_body_to_local(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__box2d_body_point_velocity:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length
{
    return __EXT_NATIVE__box2d_body_point_velocity(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__box2d_body_get_bounds:(double)body arg1:(char*)__ret_buffer arg2:(double)__ret_buffer_length
{
    return __EXT_NATIVE__box2d_body_get_bounds(body, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__box2d_body_read_shapes:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_body_read_shapes(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_body_read_joints:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_body_read_joints(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_body_read_contacts:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_body_read_contacts(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_shape_def_create:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_shape_def_create(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_shape_def_destroy:(double)definition
{
    return __EXT_NATIVE__box2d_shape_def_destroy(definition);
}
- (double)__EXT_NATIVE__box2d_shape_create_circle:(double)body arg1:(double)definition arg2:(double)x arg3:(double)y arg4:(double)radius
{
    return __EXT_NATIVE__box2d_shape_create_circle(body, definition, x, y, radius);
}
- (double)__EXT_NATIVE__box2d_shape_create_capsule:(double)body arg1:(double)definition arg2:(double)x1 arg3:(double)y1 arg4:(double)x2 arg5:(double)y2 arg6:(double)radius
{
    return __EXT_NATIVE__box2d_shape_create_capsule(body, definition, x1, y1, x2, y2, radius);
}
- (double)__EXT_NATIVE__box2d_shape_create_box:(double)body arg1:(double)definition arg2:(double)width arg3:(double)height arg4:(double)x arg5:(double)y arg6:(double)angle arg7:(double)radius
{
    return __EXT_NATIVE__box2d_shape_create_box(body, definition, width, height, x, y, angle, radius);
}
- (double)__EXT_NATIVE__box2d_shape_create_polygon:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_shape_create_polygon(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_shape_create_segment:(double)body arg1:(double)definition arg2:(double)x1 arg3:(double)y1 arg4:(double)x2 arg5:(double)y2
{
    return __EXT_NATIVE__box2d_shape_create_segment(body, definition, x1, y1, x2, y2);
}
- (double)__EXT_NATIVE__box2d_shape_create_chain_segment:(double)body arg1:(double)definition arg2:(double)ghost_x1 arg3:(double)ghost_y1 arg4:(double)x1 arg5:(double)y1 arg6:(double)x2 arg7:(double)y2 arg8:(double)ghost_x2 arg9:(double)ghost_y2
{
    return __EXT_NATIVE__box2d_shape_create_chain_segment(body, definition, ghost_x1, ghost_y1, x1, y1, x2, y2, ghost_x2, ghost_y2);
}
- (double)__EXT_NATIVE__box2d_shape_destroy:(double)shape arg1:(double)update_mass
{
    return __EXT_NATIVE__box2d_shape_destroy(shape, update_mass);
}
- (double)__EXT_NATIVE__box2d_shape_get:(double)shape arg1:(double)param
{
    return __EXT_NATIVE__box2d_shape_get(shape, param);
}
- (double)__EXT_NATIVE__box2d_shape_set:(double)shape arg1:(double)param arg2:(double)value
{
    return __EXT_NATIVE__box2d_shape_set(shape, param, value);
}
- (double)__EXT_NATIVE__box2d_shape_set_filter:(double)shape arg1:(double)category arg2:(double)mask arg3:(double)group
{
    return __EXT_NATIVE__box2d_shape_set_filter(shape, category, mask, group);
}
- (double)__EXT_NATIVE__box2d_shape_set_one_way:(double)shape arg1:(double)normal_x arg2:(double)normal_y
{
    return __EXT_NATIVE__box2d_shape_set_one_way(shape, normal_x, normal_y);
}
- (double)__EXT_NATIVE__box2d_shape_set_circle:(double)shape arg1:(double)x arg2:(double)y arg3:(double)radius
{
    return __EXT_NATIVE__box2d_shape_set_circle(shape, x, y, radius);
}
- (double)__EXT_NATIVE__box2d_shape_set_capsule:(double)shape arg1:(double)x1 arg2:(double)y1 arg3:(double)x2 arg4:(double)y2 arg5:(double)radius
{
    return __EXT_NATIVE__box2d_shape_set_capsule(shape, x1, y1, x2, y2, radius);
}
- (double)__EXT_NATIVE__box2d_shape_set_box:(double)shape arg1:(double)width arg2:(double)height arg3:(double)x arg4:(double)y arg5:(double)angle arg6:(double)radius
{
    return __EXT_NATIVE__box2d_shape_set_box(shape, width, height, x, y, angle, radius);
}
- (double)__EXT_NATIVE__box2d_shape_set_polygon:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_shape_set_polygon(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_shape_set_segment:(double)shape arg1:(double)x1 arg2:(double)y1 arg3:(double)x2 arg4:(double)y2
{
    return __EXT_NATIVE__box2d_shape_set_segment(shape, x1, y1, x2, y2);
}
- (double)__EXT_NATIVE__box2d_shape_read_geometry:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_shape_read_geometry(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_shape_test_point:(double)shape arg1:(double)x arg2:(double)y
{
    return __EXT_NATIVE__box2d_shape_test_point(shape, x, y);
}
- (double)__EXT_NATIVE__box2d_shape_cast_ray:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length
{
    return __EXT_NATIVE__box2d_shape_cast_ray(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__box2d_shape_closest_point:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length
{
    return __EXT_NATIVE__box2d_shape_closest_point(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__box2d_shape_get_bounds:(double)shape arg1:(char*)__ret_buffer arg2:(double)__ret_buffer_length
{
    return __EXT_NATIVE__box2d_shape_get_bounds(shape, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__box2d_shape_apply_wind:(double)shape arg1:(double)wind_x arg2:(double)wind_y arg3:(double)drag arg4:(double)lift arg5:(double)wake
{
    return __EXT_NATIVE__box2d_shape_apply_wind(shape, wind_x, wind_y, drag, lift, wake);
}
- (double)__EXT_NATIVE__box2d_shape_read_contacts:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_shape_read_contacts(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_shape_read_overlaps:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_shape_read_overlaps(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_shape_distance:(double)shape_a arg1:(double)shape_b
{
    return __EXT_NATIVE__box2d_shape_distance(shape_a, shape_b);
}
- (double)__EXT_NATIVE__box2d_contact_read:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_contact_read(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_chain_create:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_chain_create(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_chain_destroy:(double)chain
{
    return __EXT_NATIVE__box2d_chain_destroy(chain);
}
- (double)__EXT_NATIVE__box2d_chain_count:(double)chain
{
    return __EXT_NATIVE__box2d_chain_count(chain);
}
- (double)__EXT_NATIVE__box2d_chain_read_segments:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_chain_read_segments(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_chain_set_material:(double)chain arg1:(double)segment arg2:(double)friction arg3:(double)restitution arg4:(double)rolling_resistance arg5:(double)tangent_speed arg6:(double)material
{
    return __EXT_NATIVE__box2d_chain_set_material(chain, segment, friction, restitution, rolling_resistance, tangent_speed, material);
}
- (double)__EXT_NATIVE__box2d_joint_create_def:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_joint_create_def(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_joint_create_distance:(double)body_a arg1:(double)body_b arg2:(double)x1 arg3:(double)y1 arg4:(double)x2 arg5:(double)y2
{
    return __EXT_NATIVE__box2d_joint_create_distance(body_a, body_b, x1, y1, x2, y2);
}
- (double)__EXT_NATIVE__box2d_joint_create_revolute:(double)body_a arg1:(double)body_b arg2:(double)x arg3:(double)y
{
    return __EXT_NATIVE__box2d_joint_create_revolute(body_a, body_b, x, y);
}
- (double)__EXT_NATIVE__box2d_joint_create_prismatic:(double)body_a arg1:(double)body_b arg2:(double)x arg3:(double)y arg4:(double)axis
{
    return __EXT_NATIVE__box2d_joint_create_prismatic(body_a, body_b, x, y, axis);
}
- (double)__EXT_NATIVE__box2d_joint_create_wheel:(double)body_a arg1:(double)body_b arg2:(double)x arg3:(double)y arg4:(double)axis
{
    return __EXT_NATIVE__box2d_joint_create_wheel(body_a, body_b, x, y, axis);
}
- (double)__EXT_NATIVE__box2d_joint_create_weld:(double)body_a arg1:(double)body_b arg2:(double)x arg3:(double)y
{
    return __EXT_NATIVE__box2d_joint_create_weld(body_a, body_b, x, y);
}
- (double)__EXT_NATIVE__box2d_joint_create_motor:(double)body_a arg1:(double)body_b
{
    return __EXT_NATIVE__box2d_joint_create_motor(body_a, body_b);
}
- (double)__EXT_NATIVE__box2d_joint_create_filter:(double)body_a arg1:(double)body_b
{
    return __EXT_NATIVE__box2d_joint_create_filter(body_a, body_b);
}
- (double)__EXT_NATIVE__box2d_joint_destroy:(double)joint
{
    return __EXT_NATIVE__box2d_joint_destroy(joint);
}
- (double)__EXT_NATIVE__box2d_joint_get:(double)joint arg1:(double)param
{
    return __EXT_NATIVE__box2d_joint_get(joint, param);
}
- (double)__EXT_NATIVE__box2d_joint_set:(double)joint arg1:(double)param arg2:(double)value
{
    return __EXT_NATIVE__box2d_joint_set(joint, param, value);
}
- (double)__EXT_NATIVE__box2d_joint_set_limits:(double)joint arg1:(double)lower arg2:(double)upper
{
    return __EXT_NATIVE__box2d_joint_set_limits(joint, lower, upper);
}
- (double)__EXT_NATIVE__box2d_joint_set_frame_a:(double)joint arg1:(double)x arg2:(double)y arg3:(double)angle
{
    return __EXT_NATIVE__box2d_joint_set_frame_a(joint, x, y, angle);
}
- (double)__EXT_NATIVE__box2d_joint_set_frame_b:(double)joint arg1:(double)x arg2:(double)y arg3:(double)angle
{
    return __EXT_NATIVE__box2d_joint_set_frame_b(joint, x, y, angle);
}
- (double)__EXT_NATIVE__box2d_joint_wake:(double)joint
{
    return __EXT_NATIVE__box2d_joint_wake(joint);
}
- (double)__EXT_NATIVE__box2d_character_create:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_character_create(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_character_destroy:(double)character
{
    return __EXT_NATIVE__box2d_character_destroy(character);
}
- (double)__EXT_NATIVE__box2d_character_update:(double)character arg1:(double)seconds arg2:(double)throttle
{
    return __EXT_NATIVE__box2d_character_update(character, seconds, throttle);
}
- (double)__EXT_NATIVE__box2d_character_jump:(double)character
{
    return __EXT_NATIVE__box2d_character_jump(character);
}
- (double)__EXT_NATIVE__box2d_character_cut_jump:(double)character arg1:(double)factor
{
    return __EXT_NATIVE__box2d_character_cut_jump(character, factor);
}
- (double)__EXT_NATIVE__box2d_character_drop:(double)character arg1:(double)seconds
{
    return __EXT_NATIVE__box2d_character_drop(character, seconds);
}
- (double)__EXT_NATIVE__box2d_character_move:(double)character arg1:(double)dx arg2:(double)dy
{
    return __EXT_NATIVE__box2d_character_move(character, dx, dy);
}
- (double)__EXT_NATIVE__box2d_character_teleport:(double)character arg1:(double)x arg2:(double)y
{
    return __EXT_NATIVE__box2d_character_teleport(character, x, y);
}
- (double)__EXT_NATIVE__box2d_character_get:(double)character arg1:(double)param
{
    return __EXT_NATIVE__box2d_character_get(character, param);
}
- (double)__EXT_NATIVE__box2d_character_set:(double)character arg1:(double)param arg2:(double)value
{
    return __EXT_NATIVE__box2d_character_set(character, param, value);
}
- (double)__EXT_NATIVE__box2d_world_cast_mover:(double)world arg1:(double)x1 arg2:(double)y1 arg3:(double)x2 arg4:(double)y2 arg5:(double)radius arg6:(double)dx arg7:(double)dy arg8:(double)category arg9:(double)mask
{
    return __EXT_NATIVE__box2d_world_cast_mover(world, x1, y1, x2, y2, radius, dx, dy, category, mask);
}
- (double)__EXT_NATIVE__box2d_world_collide_mover:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__box2d_world_collide_mover(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__box2d_solve_planes:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length
{
    return __EXT_NATIVE__box2d_solve_planes(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__box2d_clip_vector:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length
{
    return __EXT_NATIVE__box2d_clip_vector(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__GMBox2D3_queue_buffer:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__GMBox2D3_queue_buffer(__arg_buffer, __arg_buffer_length);
}
@end

