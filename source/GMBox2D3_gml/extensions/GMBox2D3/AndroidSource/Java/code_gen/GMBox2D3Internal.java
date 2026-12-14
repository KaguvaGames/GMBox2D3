package ${YYAndroidPackageName};
import static com.gamemaker.ExtensionCore.ExtBridge.GMBox2D3Bridge.*;
import java.lang.String;
import java.nio.ByteBuffer;

public class GMBox2D3Internal extends RunnerSocial {
    public double __EXT_NATIVE__GMBox2D3_queue_buffer(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__GMBox2D3_queue_buffer(__arg_buffer, __arg_buffer_length);
    }
    public String __EXT_NATIVE__box2d_get_version()
    {
        return __EXT_JNI__box2d_get_version();
    }
    public double __EXT_NATIVE__box2d_last_error_code()
    {
        return __EXT_JNI__box2d_last_error_code();
    }
    public String __EXT_NATIVE__box2d_last_error()
    {
        return __EXT_JNI__box2d_last_error();
    }
    public double __EXT_NATIVE__box2d_is_valid(double handle)
    {
        return __EXT_JNI__box2d_is_valid(handle);
    }
    public double __EXT_NATIVE__box2d_handle_kind(double handle)
    {
        return __EXT_JNI__box2d_handle_kind(handle);
    }
    public double __EXT_NATIVE__box2d_destroy_all()
    {
        return __EXT_JNI__box2d_destroy_all();
    }
    public double __EXT_NATIVE__box2d_world_create(double gravity_x, double gravity_y, double pixels_per_metre)
    {
        return __EXT_JNI__box2d_world_create(gravity_x, gravity_y, pixels_per_metre);
    }
    public double __EXT_NATIVE__box2d_world_create_def(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_create_def(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_destroy(double world)
    {
        return __EXT_JNI__box2d_world_destroy(world);
    }
    public double __EXT_NATIVE__box2d_world_get(double world, double param)
    {
        return __EXT_JNI__box2d_world_get(world, param);
    }
    public double __EXT_NATIVE__box2d_world_set(double world, double param, double value)
    {
        return __EXT_JNI__box2d_world_set(world, param, value);
    }
    public double __EXT_NATIVE__box2d_world_step(double world, double seconds, double sub_steps)
    {
        return __EXT_JNI__box2d_world_step(world, seconds, sub_steps);
    }
    public double __EXT_NATIVE__box2d_world_update(double world, double seconds)
    {
        return __EXT_JNI__box2d_world_update(world, seconds);
    }
    public double __EXT_NATIVE__box2d_world_update_begin(double world, double seconds)
    {
        return __EXT_JNI__box2d_world_update_begin(world, seconds);
    }
    public double __EXT_NATIVE__box2d_world_update_step(double world)
    {
        return __EXT_JNI__box2d_world_update_step(world);
    }
    public double __EXT_NATIVE__box2d_world_count_moves(double world)
    {
        return __EXT_JNI__box2d_world_count_moves(world);
    }
    public double __EXT_NATIVE__box2d_world_read_moves(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_read_moves(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_read_moves_ext(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_read_moves_ext(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_count_events(double world, double kinds)
    {
        return __EXT_JNI__box2d_world_count_events(world, kinds);
    }
    public double __EXT_NATIVE__box2d_world_read_events(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_read_events(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_explode(double world, double x, double y, double radius, double falloff, double impulse_per_length, double mask)
    {
        return __EXT_JNI__box2d_world_explode(world, x, y, radius, falloff, impulse_per_length, mask);
    }
    public double __EXT_NATIVE__box2d_world_get_bounds(double world, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__box2d_world_get_bounds(world, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_get_profile(double world, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__box2d_world_get_profile(world, __ret_buffer, __ret_buffer_length);
    }
    public String __EXT_NATIVE__box2d_world_get_hash(double world)
    {
        return __EXT_JNI__box2d_world_get_hash(world);
    }
    public double __EXT_NATIVE__box2d_world_rebuild_static_tree(double world)
    {
        return __EXT_JNI__box2d_world_rebuild_static_tree(world);
    }
    public double __EXT_NATIVE__box2d_world_cast_ray(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__box2d_world_cast_ray(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_cast_ray_all(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_cast_ray_all(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_cast_rays(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_cast_rays(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_cast_circle(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_cast_circle(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_cast_capsule(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_cast_capsule(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_cast_box(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_cast_box(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_cast_polygon(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_cast_polygon(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_overlap_point(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_overlap_point(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_overlap_rect(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_overlap_rect(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_overlap_circle(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_overlap_circle(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_overlap_capsule(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_overlap_capsule(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_overlap_box(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_overlap_box(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_overlap_polygon(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_overlap_polygon(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_debug_build(double world, double flags, double x1, double y1, double x2, double y2)
    {
        return __EXT_JNI__box2d_world_debug_build(world, flags, x1, y1, x2, y2);
    }
    public double __EXT_NATIVE__box2d_debug_count_lines()
    {
        return __EXT_JNI__box2d_debug_count_lines();
    }
    public double __EXT_NATIVE__box2d_debug_read_triangles(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_debug_read_triangles(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_debug_read_lines(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_debug_read_lines(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_body_set_quad(double body, double width, double height, double origin_x, double origin_y, double u1, double v1, double u2, double v2, double color, double alpha)
    {
        return __EXT_JNI__box2d_body_set_quad(body, width, height, origin_x, origin_y, u1, v1, u2, v2, color, alpha);
    }
    public double __EXT_NATIVE__box2d_body_clear_quad(double body)
    {
        return __EXT_JNI__box2d_body_clear_quad(body);
    }
    public double __EXT_NATIVE__box2d_world_count_quads(double world)
    {
        return __EXT_JNI__box2d_world_count_quads(world);
    }
    public double __EXT_NATIVE__box2d_world_read_quads(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_read_quads(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_snapshot_size(double world)
    {
        return __EXT_JNI__box2d_world_snapshot_size(world);
    }
    public double __EXT_NATIVE__box2d_world_snapshot_save(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_snapshot_save(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_snapshot_restore(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_snapshot_restore(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_create_from_snapshot(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_create_from_snapshot(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_world_record_start(double world)
    {
        return __EXT_JNI__box2d_world_record_start(world);
    }
    public double __EXT_NATIVE__box2d_world_record_stop(double world)
    {
        return __EXT_JNI__box2d_world_record_stop(world);
    }
    public double __EXT_NATIVE__box2d_world_record_save(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_record_save(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_replay_create(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_replay_create(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_replay_step(double replay)
    {
        return __EXT_JNI__box2d_replay_step(replay);
    }
    public double __EXT_NATIVE__box2d_replay_seek(double replay, double frame)
    {
        return __EXT_JNI__box2d_replay_seek(replay, frame);
    }
    public double __EXT_NATIVE__box2d_replay_get_info(double replay, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__box2d_replay_get_info(replay, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__box2d_replay_destroy(double replay)
    {
        return __EXT_JNI__box2d_replay_destroy(replay);
    }
    public double __EXT_NATIVE__box2d_body_create(double world, double type, double x, double y, double angle)
    {
        return __EXT_JNI__box2d_body_create(world, type, x, y, angle);
    }
    public double __EXT_NATIVE__box2d_body_create_def(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_body_create_def(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_body_destroy(double body)
    {
        return __EXT_JNI__box2d_body_destroy(body);
    }
    public double __EXT_NATIVE__box2d_body_get(double body, double param)
    {
        return __EXT_JNI__box2d_body_get(body, param);
    }
    public double __EXT_NATIVE__box2d_body_set(double body, double param, double value)
    {
        return __EXT_JNI__box2d_body_set(body, param, value);
    }
    public double __EXT_NATIVE__box2d_body_get_x(double body)
    {
        return __EXT_JNI__box2d_body_get_x(body);
    }
    public double __EXT_NATIVE__box2d_body_get_y(double body)
    {
        return __EXT_JNI__box2d_body_get_y(body);
    }
    public double __EXT_NATIVE__box2d_body_get_angle(double body)
    {
        return __EXT_JNI__box2d_body_get_angle(body);
    }
    public double __EXT_NATIVE__box2d_body_get_velocity_x(double body)
    {
        return __EXT_JNI__box2d_body_get_velocity_x(body);
    }
    public double __EXT_NATIVE__box2d_body_get_velocity_y(double body)
    {
        return __EXT_JNI__box2d_body_get_velocity_y(body);
    }
    public double __EXT_NATIVE__box2d_body_get_angular_velocity(double body)
    {
        return __EXT_JNI__box2d_body_get_angular_velocity(body);
    }
    public double __EXT_NATIVE__box2d_body_set_transform(double body, double x, double y, double angle)
    {
        return __EXT_JNI__box2d_body_set_transform(body, x, y, angle);
    }
    public double __EXT_NATIVE__box2d_body_set_target(double body, double x, double y, double angle, double seconds, double wake)
    {
        return __EXT_JNI__box2d_body_set_target(body, x, y, angle, seconds, wake);
    }
    public double __EXT_NATIVE__box2d_body_set_velocity(double body, double velocity_x, double velocity_y)
    {
        return __EXT_JNI__box2d_body_set_velocity(body, velocity_x, velocity_y);
    }
    public double __EXT_NATIVE__box2d_body_set_angular_velocity(double body, double degrees)
    {
        return __EXT_JNI__box2d_body_set_angular_velocity(body, degrees);
    }
    public double __EXT_NATIVE__box2d_body_apply_force(double body, double force_x, double force_y, double x, double y, double wake)
    {
        return __EXT_JNI__box2d_body_apply_force(body, force_x, force_y, x, y, wake);
    }
    public double __EXT_NATIVE__box2d_body_apply_force_center(double body, double force_x, double force_y, double wake)
    {
        return __EXT_JNI__box2d_body_apply_force_center(body, force_x, force_y, wake);
    }
    public double __EXT_NATIVE__box2d_body_apply_torque(double body, double torque, double wake)
    {
        return __EXT_JNI__box2d_body_apply_torque(body, torque, wake);
    }
    public double __EXT_NATIVE__box2d_body_apply_impulse(double body, double impulse_x, double impulse_y, double x, double y, double wake)
    {
        return __EXT_JNI__box2d_body_apply_impulse(body, impulse_x, impulse_y, x, y, wake);
    }
    public double __EXT_NATIVE__box2d_body_apply_impulse_center(double body, double impulse_x, double impulse_y, double wake)
    {
        return __EXT_JNI__box2d_body_apply_impulse_center(body, impulse_x, impulse_y, wake);
    }
    public double __EXT_NATIVE__box2d_body_apply_angular_impulse(double body, double impulse, double wake)
    {
        return __EXT_JNI__box2d_body_apply_angular_impulse(body, impulse, wake);
    }
    public double __EXT_NATIVE__box2d_body_clear_forces(double body)
    {
        return __EXT_JNI__box2d_body_clear_forces(body);
    }
    public double __EXT_NATIVE__box2d_body_set_mass(double body, double mass, double center_x, double center_y, double inertia)
    {
        return __EXT_JNI__box2d_body_set_mass(body, mass, center_x, center_y, inertia);
    }
    public double __EXT_NATIVE__box2d_body_update_mass(double body)
    {
        return __EXT_JNI__box2d_body_update_mass(body);
    }
    public double __EXT_NATIVE__box2d_body_wake_touching(double body)
    {
        return __EXT_JNI__box2d_body_wake_touching(body);
    }
    public double __EXT_NATIVE__box2d_body_set_name(double body, String name)
    {
        return __EXT_JNI__box2d_body_set_name(body, name);
    }
    public String __EXT_NATIVE__box2d_body_get_name(double body)
    {
        return __EXT_JNI__box2d_body_get_name(body);
    }
    public double __EXT_NATIVE__box2d_body_to_world(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__box2d_body_to_world(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__box2d_body_to_local(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__box2d_body_to_local(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__box2d_body_point_velocity(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__box2d_body_point_velocity(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__box2d_body_get_bounds(double body, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__box2d_body_get_bounds(body, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__box2d_body_read_shapes(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_body_read_shapes(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_body_read_joints(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_body_read_joints(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_body_read_contacts(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_body_read_contacts(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_shape_def_create(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_shape_def_create(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_shape_def_destroy(double definition)
    {
        return __EXT_JNI__box2d_shape_def_destroy(definition);
    }
    public double __EXT_NATIVE__box2d_shape_create_circle(double body, double definition, double x, double y, double radius)
    {
        return __EXT_JNI__box2d_shape_create_circle(body, definition, x, y, radius);
    }
    public double __EXT_NATIVE__box2d_shape_create_capsule(double body, double definition, double x1, double y1, double x2, double y2, double radius)
    {
        return __EXT_JNI__box2d_shape_create_capsule(body, definition, x1, y1, x2, y2, radius);
    }
    public double __EXT_NATIVE__box2d_shape_create_box(double body, double definition, double width, double height, double x, double y, double angle, double radius)
    {
        return __EXT_JNI__box2d_shape_create_box(body, definition, width, height, x, y, angle, radius);
    }
    public double __EXT_NATIVE__box2d_shape_create_polygon(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_shape_create_polygon(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_shape_create_segment(double body, double definition, double x1, double y1, double x2, double y2)
    {
        return __EXT_JNI__box2d_shape_create_segment(body, definition, x1, y1, x2, y2);
    }
    public double __EXT_NATIVE__box2d_shape_create_chain_segment(double body, double definition, double ghost_x1, double ghost_y1, double x1, double y1, double x2, double y2, double ghost_x2, double ghost_y2)
    {
        return __EXT_JNI__box2d_shape_create_chain_segment(body, definition, ghost_x1, ghost_y1, x1, y1, x2, y2, ghost_x2, ghost_y2);
    }
    public double __EXT_NATIVE__box2d_shape_destroy(double shape, double update_mass)
    {
        return __EXT_JNI__box2d_shape_destroy(shape, update_mass);
    }
    public double __EXT_NATIVE__box2d_shape_get(double shape, double param)
    {
        return __EXT_JNI__box2d_shape_get(shape, param);
    }
    public double __EXT_NATIVE__box2d_shape_set(double shape, double param, double value)
    {
        return __EXT_JNI__box2d_shape_set(shape, param, value);
    }
    public double __EXT_NATIVE__box2d_shape_set_filter(double shape, double category, double mask, double group)
    {
        return __EXT_JNI__box2d_shape_set_filter(shape, category, mask, group);
    }
    public double __EXT_NATIVE__box2d_shape_set_one_way(double shape, double normal_x, double normal_y)
    {
        return __EXT_JNI__box2d_shape_set_one_way(shape, normal_x, normal_y);
    }
    public double __EXT_NATIVE__box2d_shape_set_circle(double shape, double x, double y, double radius)
    {
        return __EXT_JNI__box2d_shape_set_circle(shape, x, y, radius);
    }
    public double __EXT_NATIVE__box2d_shape_set_capsule(double shape, double x1, double y1, double x2, double y2, double radius)
    {
        return __EXT_JNI__box2d_shape_set_capsule(shape, x1, y1, x2, y2, radius);
    }
    public double __EXT_NATIVE__box2d_shape_set_box(double shape, double width, double height, double x, double y, double angle, double radius)
    {
        return __EXT_JNI__box2d_shape_set_box(shape, width, height, x, y, angle, radius);
    }
    public double __EXT_NATIVE__box2d_shape_set_polygon(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_shape_set_polygon(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_shape_set_segment(double shape, double x1, double y1, double x2, double y2)
    {
        return __EXT_JNI__box2d_shape_set_segment(shape, x1, y1, x2, y2);
    }
    public double __EXT_NATIVE__box2d_shape_read_geometry(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_shape_read_geometry(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_shape_test_point(double shape, double x, double y)
    {
        return __EXT_JNI__box2d_shape_test_point(shape, x, y);
    }
    public double __EXT_NATIVE__box2d_shape_cast_ray(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__box2d_shape_cast_ray(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__box2d_shape_closest_point(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__box2d_shape_closest_point(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__box2d_shape_get_bounds(double shape, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__box2d_shape_get_bounds(shape, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__box2d_shape_apply_wind(double shape, double wind_x, double wind_y, double drag, double lift, double wake)
    {
        return __EXT_JNI__box2d_shape_apply_wind(shape, wind_x, wind_y, drag, lift, wake);
    }
    public double __EXT_NATIVE__box2d_shape_read_contacts(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_shape_read_contacts(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_shape_read_overlaps(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_shape_read_overlaps(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_shape_distance(double shape_a, double shape_b)
    {
        return __EXT_JNI__box2d_shape_distance(shape_a, shape_b);
    }
    public double __EXT_NATIVE__box2d_contact_read(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_contact_read(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_chain_create(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_chain_create(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_chain_destroy(double chain)
    {
        return __EXT_JNI__box2d_chain_destroy(chain);
    }
    public double __EXT_NATIVE__box2d_chain_count(double chain)
    {
        return __EXT_JNI__box2d_chain_count(chain);
    }
    public double __EXT_NATIVE__box2d_chain_read_segments(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_chain_read_segments(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_chain_set_material(double chain, double segment, double friction, double restitution, double rolling_resistance, double tangent_speed, double material)
    {
        return __EXT_JNI__box2d_chain_set_material(chain, segment, friction, restitution, rolling_resistance, tangent_speed, material);
    }
    public double __EXT_NATIVE__box2d_joint_create_def(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_joint_create_def(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_joint_create_distance(double body_a, double body_b, double x1, double y1, double x2, double y2)
    {
        return __EXT_JNI__box2d_joint_create_distance(body_a, body_b, x1, y1, x2, y2);
    }
    public double __EXT_NATIVE__box2d_joint_create_revolute(double body_a, double body_b, double x, double y)
    {
        return __EXT_JNI__box2d_joint_create_revolute(body_a, body_b, x, y);
    }
    public double __EXT_NATIVE__box2d_joint_create_prismatic(double body_a, double body_b, double x, double y, double axis)
    {
        return __EXT_JNI__box2d_joint_create_prismatic(body_a, body_b, x, y, axis);
    }
    public double __EXT_NATIVE__box2d_joint_create_wheel(double body_a, double body_b, double x, double y, double axis)
    {
        return __EXT_JNI__box2d_joint_create_wheel(body_a, body_b, x, y, axis);
    }
    public double __EXT_NATIVE__box2d_joint_create_weld(double body_a, double body_b, double x, double y)
    {
        return __EXT_JNI__box2d_joint_create_weld(body_a, body_b, x, y);
    }
    public double __EXT_NATIVE__box2d_joint_create_motor(double body_a, double body_b)
    {
        return __EXT_JNI__box2d_joint_create_motor(body_a, body_b);
    }
    public double __EXT_NATIVE__box2d_joint_create_filter(double body_a, double body_b)
    {
        return __EXT_JNI__box2d_joint_create_filter(body_a, body_b);
    }
    public double __EXT_NATIVE__box2d_joint_destroy(double joint)
    {
        return __EXT_JNI__box2d_joint_destroy(joint);
    }
    public double __EXT_NATIVE__box2d_joint_get(double joint, double param)
    {
        return __EXT_JNI__box2d_joint_get(joint, param);
    }
    public double __EXT_NATIVE__box2d_joint_set(double joint, double param, double value)
    {
        return __EXT_JNI__box2d_joint_set(joint, param, value);
    }
    public double __EXT_NATIVE__box2d_joint_set_limits(double joint, double lower, double upper)
    {
        return __EXT_JNI__box2d_joint_set_limits(joint, lower, upper);
    }
    public double __EXT_NATIVE__box2d_joint_set_frame_a(double joint, double x, double y, double angle)
    {
        return __EXT_JNI__box2d_joint_set_frame_a(joint, x, y, angle);
    }
    public double __EXT_NATIVE__box2d_joint_set_frame_b(double joint, double x, double y, double angle)
    {
        return __EXT_JNI__box2d_joint_set_frame_b(joint, x, y, angle);
    }
    public double __EXT_NATIVE__box2d_joint_wake(double joint)
    {
        return __EXT_JNI__box2d_joint_wake(joint);
    }
    public double __EXT_NATIVE__box2d_character_create(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_character_create(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_character_destroy(double character)
    {
        return __EXT_JNI__box2d_character_destroy(character);
    }
    public double __EXT_NATIVE__box2d_character_update(double character, double seconds, double throttle)
    {
        return __EXT_JNI__box2d_character_update(character, seconds, throttle);
    }
    public double __EXT_NATIVE__box2d_character_jump(double character)
    {
        return __EXT_JNI__box2d_character_jump(character);
    }
    public double __EXT_NATIVE__box2d_character_cut_jump(double character, double factor)
    {
        return __EXT_JNI__box2d_character_cut_jump(character, factor);
    }
    public double __EXT_NATIVE__box2d_character_drop(double character, double seconds)
    {
        return __EXT_JNI__box2d_character_drop(character, seconds);
    }
    public double __EXT_NATIVE__box2d_character_move(double character, double dx, double dy)
    {
        return __EXT_JNI__box2d_character_move(character, dx, dy);
    }
    public double __EXT_NATIVE__box2d_character_teleport(double character, double x, double y)
    {
        return __EXT_JNI__box2d_character_teleport(character, x, y);
    }
    public double __EXT_NATIVE__box2d_character_get(double character, double param)
    {
        return __EXT_JNI__box2d_character_get(character, param);
    }
    public double __EXT_NATIVE__box2d_character_set(double character, double param, double value)
    {
        return __EXT_JNI__box2d_character_set(character, param, value);
    }
    public double __EXT_NATIVE__box2d_world_cast_mover(double world, double x1, double y1, double x2, double y2, double radius, double dx, double dy, double category, double mask)
    {
        return __EXT_JNI__box2d_world_cast_mover(world, x1, y1, x2, y2, radius, dx, dy, category, mask);
    }
    public double __EXT_NATIVE__box2d_world_collide_mover(ByteBuffer __arg_buffer, double __arg_buffer_length)
    {
        return __EXT_JNI__box2d_world_collide_mover(__arg_buffer, __arg_buffer_length);
    }
    public double __EXT_NATIVE__box2d_solve_planes(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__box2d_solve_planes(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
    }
    public double __EXT_NATIVE__box2d_clip_vector(ByteBuffer __arg_buffer, double __arg_buffer_length, ByteBuffer __ret_buffer, double __ret_buffer_length)
    {
        return __EXT_JNI__box2d_clip_vector(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
    }
}