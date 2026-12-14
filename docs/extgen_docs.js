/**
 * @function_partial box2d_get_version
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial box2d_last_error_code
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_last_error
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial box2d_is_valid
 * @param {Real} handle
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial box2d_handle_kind
 * @param {Real} handle
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_destroy_all
 * @function_end
 */

/**
 * @function_partial box2d_world_create
 * @param {Real} gravity_x
 * @param {Real} gravity_y
 * @param {Real} pixels_per_metre
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_create_def
 * @param {Struct.Box2DWorldDef} def
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_destroy
 * @param {Real} world
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_get
 * @param {Real} world
 * @param {Real} param
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_set
 * @param {Real} world
 * @param {Real} param
 * @param {Real} value
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_step
 * @param {Real} world
 * @param {Real} seconds
 * @param {Real} sub_steps
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_update
 * @param {Real} world
 * @param {Real} seconds
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_update_begin
 * @param {Real} world
 * @param {Real} seconds
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_update_step
 * @param {Real} world
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_count_moves
 * @param {Real} world
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_read_moves
 * @param {Real} world
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_read_moves_ext
 * @param {Real} world
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_count_events
 * @param {Real} world
 * @param {Real} kinds
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_read_events
 * @param {Real} world
 * @param {Real} kinds
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_explode
 * @param {Real} world
 * @param {Real} x
 * @param {Real} y
 * @param {Real} radius
 * @param {Real} falloff
 * @param {Real} impulse_per_length
 * @param {Real} mask
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_get_bounds
 * @param {Real} world
 * @returns {Struct.Box2DRect}
 * @function_end
 */

/**
 * @function_partial box2d_world_get_profile
 * @param {Real} world
 * @returns {Struct.Box2DProfile}
 * @function_end
 */

/**
 * @function_partial box2d_world_get_hash
 * @param {Real} world
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial box2d_world_rebuild_static_tree
 * @param {Real} world
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_cast_ray
 * @param {Real} world
 * @param {Real} x1
 * @param {Real} y1
 * @param {Real} x2
 * @param {Real} y2
 * @param {Real} category
 * @param {Real} mask
 * @returns {Struct.Box2DHit}
 * @function_end
 */

/**
 * @function_partial box2d_world_cast_ray_all
 * @param {Real} world
 * @param {Real} x1
 * @param {Real} y1
 * @param {Real} x2
 * @param {Real} y2
 * @param {Real} category
 * @param {Real} mask
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_cast_rays
 * @param {Real} world
 * @param {Buffer} rays
 * @param {Real} rays_offset
 * @param {Real} count
 * @param {Real} category
 * @param {Real} mask
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_cast_circle
 * @param {Real} world
 * @param {Real} x
 * @param {Real} y
 * @param {Real} radius
 * @param {Real} dx
 * @param {Real} dy
 * @param {Real} category
 * @param {Real} mask
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_cast_capsule
 * @param {Real} world
 * @param {Real} x1
 * @param {Real} y1
 * @param {Real} x2
 * @param {Real} y2
 * @param {Real} radius
 * @param {Real} dx
 * @param {Real} dy
 * @param {Real} category
 * @param {Real} mask
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_cast_box
 * @param {Real} world
 * @param {Real} x
 * @param {Real} y
 * @param {Real} width
 * @param {Real} height
 * @param {Real} angle
 * @param {Real} dx
 * @param {Real} dy
 * @param {Real} category
 * @param {Real} mask
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_cast_polygon
 * @param {Real} world
 * @param {Buffer} points
 * @param {Real} points_offset
 * @param {Real} count
 * @param {Real} radius
 * @param {Real} dx
 * @param {Real} dy
 * @param {Real} category
 * @param {Real} mask
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_overlap_point
 * @param {Real} world
 * @param {Real} x
 * @param {Real} y
 * @param {Real} category
 * @param {Real} mask
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_overlap_rect
 * @param {Real} world
 * @param {Real} x1
 * @param {Real} y1
 * @param {Real} x2
 * @param {Real} y2
 * @param {Real} category
 * @param {Real} mask
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_overlap_circle
 * @param {Real} world
 * @param {Real} x
 * @param {Real} y
 * @param {Real} radius
 * @param {Real} category
 * @param {Real} mask
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_overlap_capsule
 * @param {Real} world
 * @param {Real} x1
 * @param {Real} y1
 * @param {Real} x2
 * @param {Real} y2
 * @param {Real} radius
 * @param {Real} category
 * @param {Real} mask
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_overlap_box
 * @param {Real} world
 * @param {Real} x
 * @param {Real} y
 * @param {Real} width
 * @param {Real} height
 * @param {Real} angle
 * @param {Real} category
 * @param {Real} mask
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_overlap_polygon
 * @param {Real} world
 * @param {Buffer} points
 * @param {Real} points_offset
 * @param {Real} count
 * @param {Real} radius
 * @param {Real} category
 * @param {Real} mask
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_debug_build
 * @param {Real} world
 * @param {Real} flags
 * @param {Real} x1
 * @param {Real} y1
 * @param {Real} x2
 * @param {Real} y2
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_debug_count_lines
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_debug_read_triangles
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_debug_read_lines
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_set_quad
 * @param {Real} body
 * @param {Real} width
 * @param {Real} height
 * @param {Real} origin_x
 * @param {Real} origin_y
 * @param {Real} u1
 * @param {Real} v1
 * @param {Real} u2
 * @param {Real} v2
 * @param {Real} color
 * @param {Real} alpha
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_clear_quad
 * @param {Real} body
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_count_quads
 * @param {Real} world
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_read_quads
 * @param {Real} world
 * @param {Buffer} buffer
 * @param {Real} offset
 * @param {Real} depth
 * @param {Real} x1
 * @param {Real} y1
 * @param {Real} x2
 * @param {Real} y2
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_snapshot_size
 * @param {Real} world
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_snapshot_save
 * @param {Real} world
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_snapshot_restore
 * @param {Real} world
 * @param {Buffer} buffer
 * @param {Real} offset
 * @param {Real} size
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_create_from_snapshot
 * @param {Buffer} buffer
 * @param {Real} offset
 * @param {Real} size
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_record_start
 * @param {Real} world
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_record_stop
 * @param {Real} world
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_record_save
 * @param {Real} world
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_replay_create
 * @param {Buffer} buffer
 * @param {Real} offset
 * @param {Real} size
 * @param {Real} pixels_per_metre
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_replay_step
 * @param {Real} replay
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial box2d_replay_seek
 * @param {Real} replay
 * @param {Real} frame
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_replay_get_info
 * @param {Real} replay
 * @returns {Struct.Box2DReplayInfo}
 * @function_end
 */

/**
 * @function_partial box2d_replay_destroy
 * @param {Real} replay
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_create
 * @param {Real} world
 * @param {Real} type
 * @param {Real} x
 * @param {Real} y
 * @param {Real} angle
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_create_def
 * @param {Real} world
 * @param {Struct.Box2DBodyDef} def
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_destroy
 * @param {Real} body
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_get
 * @param {Real} body
 * @param {Real} param
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_set
 * @param {Real} body
 * @param {Real} param
 * @param {Real} value
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_get_x
 * @param {Real} body
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_get_y
 * @param {Real} body
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_get_angle
 * @param {Real} body
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_get_velocity_x
 * @param {Real} body
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_get_velocity_y
 * @param {Real} body
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_get_angular_velocity
 * @param {Real} body
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_set_transform
 * @param {Real} body
 * @param {Real} x
 * @param {Real} y
 * @param {Real} angle
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_set_target
 * @param {Real} body
 * @param {Real} x
 * @param {Real} y
 * @param {Real} angle
 * @param {Real} seconds
 * @param {Bool} wake
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_set_velocity
 * @param {Real} body
 * @param {Real} velocity_x
 * @param {Real} velocity_y
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_set_angular_velocity
 * @param {Real} body
 * @param {Real} degrees
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_apply_force
 * @param {Real} body
 * @param {Real} force_x
 * @param {Real} force_y
 * @param {Real} x
 * @param {Real} y
 * @param {Bool} wake
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_apply_force_center
 * @param {Real} body
 * @param {Real} force_x
 * @param {Real} force_y
 * @param {Bool} wake
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_apply_torque
 * @param {Real} body
 * @param {Real} torque
 * @param {Bool} wake
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_apply_impulse
 * @param {Real} body
 * @param {Real} impulse_x
 * @param {Real} impulse_y
 * @param {Real} x
 * @param {Real} y
 * @param {Bool} wake
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_apply_impulse_center
 * @param {Real} body
 * @param {Real} impulse_x
 * @param {Real} impulse_y
 * @param {Bool} wake
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_apply_angular_impulse
 * @param {Real} body
 * @param {Real} impulse
 * @param {Bool} wake
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_clear_forces
 * @param {Real} body
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_set_mass
 * @param {Real} body
 * @param {Real} mass
 * @param {Real} center_x
 * @param {Real} center_y
 * @param {Real} inertia
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_update_mass
 * @param {Real} body
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_wake_touching
 * @param {Real} body
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_set_name
 * @param {Real} body
 * @param {String} name
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_get_name
 * @param {Real} body
 * @returns {String}
 * @function_end
 */

/**
 * @function_partial box2d_body_to_world
 * @param {Real} body
 * @param {Real} x
 * @param {Real} y
 * @returns {Struct.Box2DVec2}
 * @function_end
 */

/**
 * @function_partial box2d_body_to_local
 * @param {Real} body
 * @param {Real} x
 * @param {Real} y
 * @returns {Struct.Box2DVec2}
 * @function_end
 */

/**
 * @function_partial box2d_body_point_velocity
 * @param {Real} body
 * @param {Real} x
 * @param {Real} y
 * @returns {Struct.Box2DVec2}
 * @function_end
 */

/**
 * @function_partial box2d_body_get_bounds
 * @param {Real} body
 * @returns {Struct.Box2DRect}
 * @function_end
 */

/**
 * @function_partial box2d_body_read_shapes
 * @param {Real} body
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_read_joints
 * @param {Real} body
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_body_read_contacts
 * @param {Real} body
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_def_create
 * @param {Struct.Box2DShapeDef} def
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_def_destroy
 * @param {Real} definition
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_create_circle
 * @param {Real} body
 * @param {Real} definition
 * @param {Real} x
 * @param {Real} y
 * @param {Real} radius
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_create_capsule
 * @param {Real} body
 * @param {Real} definition
 * @param {Real} x1
 * @param {Real} y1
 * @param {Real} x2
 * @param {Real} y2
 * @param {Real} radius
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_create_box
 * @param {Real} body
 * @param {Real} definition
 * @param {Real} width
 * @param {Real} height
 * @param {Real} x
 * @param {Real} y
 * @param {Real} angle
 * @param {Real} radius
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_create_polygon
 * @param {Real} body
 * @param {Real} definition
 * @param {Buffer} points
 * @param {Real} offset
 * @param {Real} count
 * @param {Real} radius
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_create_segment
 * @param {Real} body
 * @param {Real} definition
 * @param {Real} x1
 * @param {Real} y1
 * @param {Real} x2
 * @param {Real} y2
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_create_chain_segment
 * @param {Real} body
 * @param {Real} definition
 * @param {Real} ghost_x1
 * @param {Real} ghost_y1
 * @param {Real} x1
 * @param {Real} y1
 * @param {Real} x2
 * @param {Real} y2
 * @param {Real} ghost_x2
 * @param {Real} ghost_y2
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_destroy
 * @param {Real} shape
 * @param {Bool} update_mass
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_get
 * @param {Real} shape
 * @param {Real} param
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_set
 * @param {Real} shape
 * @param {Real} param
 * @param {Real} value
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_set_filter
 * @param {Real} shape
 * @param {Real} category
 * @param {Real} mask
 * @param {Real} group
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_set_one_way
 * @param {Real} shape
 * @param {Real} normal_x
 * @param {Real} normal_y
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_set_circle
 * @param {Real} shape
 * @param {Real} x
 * @param {Real} y
 * @param {Real} radius
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_set_capsule
 * @param {Real} shape
 * @param {Real} x1
 * @param {Real} y1
 * @param {Real} x2
 * @param {Real} y2
 * @param {Real} radius
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_set_box
 * @param {Real} shape
 * @param {Real} width
 * @param {Real} height
 * @param {Real} x
 * @param {Real} y
 * @param {Real} angle
 * @param {Real} radius
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_set_polygon
 * @param {Real} shape
 * @param {Buffer} points
 * @param {Real} offset
 * @param {Real} count
 * @param {Real} radius
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_set_segment
 * @param {Real} shape
 * @param {Real} x1
 * @param {Real} y1
 * @param {Real} x2
 * @param {Real} y2
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_read_geometry
 * @param {Real} shape
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_test_point
 * @param {Real} shape
 * @param {Real} x
 * @param {Real} y
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial box2d_shape_cast_ray
 * @param {Real} shape
 * @param {Real} x1
 * @param {Real} y1
 * @param {Real} x2
 * @param {Real} y2
 * @returns {Struct.Box2DHit}
 * @function_end
 */

/**
 * @function_partial box2d_shape_closest_point
 * @param {Real} shape
 * @param {Real} x
 * @param {Real} y
 * @returns {Struct.Box2DVec2}
 * @function_end
 */

/**
 * @function_partial box2d_shape_get_bounds
 * @param {Real} shape
 * @returns {Struct.Box2DRect}
 * @function_end
 */

/**
 * @function_partial box2d_shape_apply_wind
 * @param {Real} shape
 * @param {Real} wind_x
 * @param {Real} wind_y
 * @param {Real} drag
 * @param {Real} lift
 * @param {Bool} wake
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_read_contacts
 * @param {Real} shape
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_read_overlaps
 * @param {Real} shape
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_shape_distance
 * @param {Real} shape_a
 * @param {Real} shape_b
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_contact_read
 * @param {Real} contact
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_chain_create
 * @param {Real} body
 * @param {Real} definition
 * @param {Buffer} points
 * @param {Real} offset
 * @param {Real} count
 * @param {Bool} loop
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_chain_destroy
 * @param {Real} chain
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_chain_count
 * @param {Real} chain
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_chain_read_segments
 * @param {Real} chain
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_chain_set_material
 * @param {Real} chain
 * @param {Real} segment
 * @param {Real} friction
 * @param {Real} restitution
 * @param {Real} rolling_resistance
 * @param {Real} tangent_speed
 * @param {Real} material
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_joint_create_def
 * @param {Struct.Box2DJointDef} def
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_joint_create_distance
 * @param {Real} body_a
 * @param {Real} body_b
 * @param {Real} x1
 * @param {Real} y1
 * @param {Real} x2
 * @param {Real} y2
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_joint_create_revolute
 * @param {Real} body_a
 * @param {Real} body_b
 * @param {Real} x
 * @param {Real} y
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_joint_create_prismatic
 * @param {Real} body_a
 * @param {Real} body_b
 * @param {Real} x
 * @param {Real} y
 * @param {Real} axis
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_joint_create_wheel
 * @param {Real} body_a
 * @param {Real} body_b
 * @param {Real} x
 * @param {Real} y
 * @param {Real} axis
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_joint_create_weld
 * @param {Real} body_a
 * @param {Real} body_b
 * @param {Real} x
 * @param {Real} y
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_joint_create_motor
 * @param {Real} body_a
 * @param {Real} body_b
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_joint_create_filter
 * @param {Real} body_a
 * @param {Real} body_b
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_joint_destroy
 * @param {Real} joint
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_joint_get
 * @param {Real} joint
 * @param {Real} param
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_joint_set
 * @param {Real} joint
 * @param {Real} param
 * @param {Real} value
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_joint_set_limits
 * @param {Real} joint
 * @param {Real} lower
 * @param {Real} upper
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_joint_set_frame_a
 * @param {Real} joint
 * @param {Real} x
 * @param {Real} y
 * @param {Real} angle
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_joint_set_frame_b
 * @param {Real} joint
 * @param {Real} x
 * @param {Real} y
 * @param {Real} angle
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_joint_wake
 * @param {Real} joint
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_character_create
 * @param {Real} world
 * @param {Struct.Box2DCharacterDef} def
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_character_destroy
 * @param {Real} character
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_character_update
 * @param {Real} character
 * @param {Real} seconds
 * @param {Real} throttle
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_character_jump
 * @param {Real} character
 * @returns {Bool}
 * @function_end
 */

/**
 * @function_partial box2d_character_cut_jump
 * @param {Real} character
 * @param {Real} factor
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_character_drop
 * @param {Real} character
 * @param {Real} seconds
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_character_move
 * @param {Real} character
 * @param {Real} dx
 * @param {Real} dy
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_character_teleport
 * @param {Real} character
 * @param {Real} x
 * @param {Real} y
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_character_get
 * @param {Real} character
 * @param {Real} param
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_character_set
 * @param {Real} character
 * @param {Real} param
 * @param {Real} value
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_cast_mover
 * @param {Real} world
 * @param {Real} x1
 * @param {Real} y1
 * @param {Real} x2
 * @param {Real} y2
 * @param {Real} radius
 * @param {Real} dx
 * @param {Real} dy
 * @param {Real} category
 * @param {Real} mask
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_world_collide_mover
 * @param {Real} world
 * @param {Real} x1
 * @param {Real} y1
 * @param {Real} x2
 * @param {Real} y2
 * @param {Real} radius
 * @param {Real} category
 * @param {Real} mask
 * @param {Buffer} buffer
 * @param {Real} offset
 * @returns {Real}
 * @function_end
 */

/**
 * @function_partial box2d_solve_planes
 * @param {Real} dx
 * @param {Real} dy
 * @param {Buffer} planes
 * @param {Real} offset
 * @param {Real} count
 * @returns {Struct.Box2DVec2}
 * @function_end
 */

/**
 * @function_partial box2d_clip_vector
 * @param {Real} x
 * @param {Real} y
 * @param {Buffer} planes
 * @param {Real} offset
 * @param {Real} count
 * @returns {Struct.Box2DVec2}
 * @function_end
 */

/**
 * @struct_partial Box2DWorldDef
 * @member {Real} [gravity_x]
 * @member {Real} [gravity_y]
 * @member {Real} [pixels_per_metre]
 * @member {Real} [fixed_hz]
 * @member {Real} [sub_steps]
 * @member {Real} [max_steps]
 * @member {Real} [workers]
 * @member {Bool} [sleeping]
 * @member {Bool} [continuous]
 * @member {Real} [restitution_threshold]
 * @member {Real} [hit_event_threshold]
 * @member {Real} [contact_hertz]
 * @member {Real} [contact_damping]
 * @member {Real} [contact_push_speed]
 * @member {Real} [max_linear_speed]
 * @member {Real} [body_capacity]
 * @member {Real} [shape_capacity]
 * @member {Real} [contact_capacity]
 * @struct_end
 */

/**
 * @struct_partial Box2DBodyDef
 * @member {Real} [type]
 * @member {Real} [x]
 * @member {Real} [y]
 * @member {Real} [angle]
 * @member {Real} [velocity_x]
 * @member {Real} [velocity_y]
 * @member {Real} [angular_velocity]
 * @member {Real} [linear_damping]
 * @member {Real} [angular_damping]
 * @member {Real} [gravity_scale]
 * @member {Real} [sleep_threshold]
 * @member {Bool} [allow_sleep]
 * @member {Bool} [awake]
 * @member {Bool} [enabled]
 * @member {Bool} [bullet]
 * @member {Bool} [lock_x]
 * @member {Bool} [lock_y]
 * @member {Bool} [lock_angle]
 * @member {Bool} [allow_fast_rotation]
 * @member {Bool} [contact_recycling]
 * @member {Real} [user]
 * @member {String} [name]
 * @struct_end
 */

/**
 * @struct_partial Box2DShapeDef
 * @member {Real} [density]
 * @member {Real} [friction]
 * @member {Real} [restitution]
 * @member {Real} [rolling_resistance]
 * @member {Real} [tangent_speed]
 * @member {Real} [material]
 * @member {Real} [color]
 * @member {Real} [category]
 * @member {Real} [mask]
 * @member {Real} [group]
 * @member {Bool} [sensor]
 * @member {Bool} [sensor_events]
 * @member {Bool} [contact_events]
 * @member {Bool} [hit_events]
 * @member {Bool} [contact_creation]
 * @member {Bool} [update_mass]
 * @member {Real} [user]
 * @struct_end
 */

/**
 * @struct_partial Box2DJointDef
 * @member {Real} [type]
 * @member {Real} [body_a]
 * @member {Real} [body_b]
 * @member {Real} [x]
 * @member {Real} [y]
 * @member {Real} [x2]
 * @member {Real} [y2]
 * @member {Real} [axis]
 * @member {Real} [local_ax]
 * @member {Real} [local_ay]
 * @member {Real} [local_a_angle]
 * @member {Real} [local_bx]
 * @member {Real} [local_by]
 * @member {Real} [local_b_angle]
 * @member {Bool} [collide_connected]
 * @member {Real} [force_threshold]
 * @member {Real} [torque_threshold]
 * @member {Bool} [enable_spring]
 * @member {Real} [spring_hertz]
 * @member {Real} [spring_damping]
 * @member {Bool} [enable_limit]
 * @member {Real} [lower_limit]
 * @member {Real} [upper_limit]
 * @member {Bool} [enable_motor]
 * @member {Real} [motor_speed]
 * @member {Real} [max_motor_force]
 * @member {Real} [max_motor_torque]
 * @member {Real} [length]
 * @member {Real} [min_spring_force]
 * @member {Real} [max_spring_force]
 * @member {Real} [target]
 * @member {Real} [velocity_x]
 * @member {Real} [velocity_y]
 * @member {Real} [angular_velocity]
 * @member {Real} [max_force_x]
 * @member {Real} [max_force_y]
 * @member {Real} [max_torque]
 * @member {Real} [linear_hertz]
 * @member {Real} [linear_damping]
 * @member {Real} [angular_hertz]
 * @member {Real} [angular_damping]
 * @member {Real} [max_spring_torque]
 * @member {Real} [normal_x]
 * @member {Real} [normal_y]
 * @member {Real} [max_tension]
 * @member {Real} [max_compression]
 * @member {Real} [impulse]
 * @member {Real} [pogo_speed]
 * @member {Real} [user]
 * @struct_end
 */

/**
 * @struct_partial Box2DCharacterDef
 * @member {Real} [x]
 * @member {Real} [y]
 * @member {Real} [radius]
 * @member {Real} [height]
 * @member {Real} [max_speed]
 * @member {Real} [jump_speed]
 * @member {Real} [accelerate]
 * @member {Real} [friction]
 * @member {Real} [stop_speed]
 * @member {Real} [air_steer]
 * @member {Real} [gravity]
 * @member {Real} [max_fall_speed]
 * @member {Real} [step_height]
 * @member {Real} [max_slope]
 * @member {Bool} [push]
 * @member {Real} [push_force]
 * @member {Real} [coyote_time]
 * @member {Real} [jump_buffer]
 * @member {Real} [category]
 * @member {Real} [mask]
 * @struct_end
 */

/**
 * @struct_partial Box2DHit
 * @member {Bool} hit
 * @member {Real} shape
 * @member {Real} body
 * @member {Real} user
 * @member {Real} x
 * @member {Real} y
 * @member {Real} normal_x
 * @member {Real} normal_y
 * @member {Real} fraction
 * @struct_end
 */

/**
 * @struct_partial Box2DVec2
 * @member {Real} x
 * @member {Real} y
 * @struct_end
 */

/**
 * @struct_partial Box2DRect
 * @member {Real} x1
 * @member {Real} y1
 * @member {Real} x2
 * @member {Real} y2
 * @struct_end
 */

/**
 * @struct_partial Box2DReplayInfo
 * @member {Real} world
 * @member {Real} frame
 * @member {Real} frame_count
 * @member {Bool} at_end
 * @member {Bool} diverged
 * @member {Real} diverge_frame
 * @member {Real} time_step
 * @struct_end
 */

/**
 * @struct_partial Box2DProfile
 * @member {Real} step
 * @member {Real} pairs
 * @member {Real} collide
 * @member {Real} solve
 * @member {Real} solver_setup
 * @member {Real} constraints
 * @member {Real} prepare_constraints
 * @member {Real} integrate_velocities
 * @member {Real} warm_start
 * @member {Real} solve_impulses
 * @member {Real} integrate_positions
 * @member {Real} relax_impulses
 * @member {Real} restitution
 * @member {Real} store_impulses
 * @member {Real} split_islands
 * @member {Real} transforms
 * @member {Real} sensor_hits
 * @member {Real} joint_events
 * @member {Real} hit_events
 * @member {Real} refit
 * @member {Real} bullets
 * @member {Real} sleep_islands
 * @member {Real} sensors
 * @struct_end
 */

/**
 * @enum_partial Box2DError
 * @member Ok
 * @member InvalidHandle
 * @member InvalidArgument
 * @member BufferTooSmall
 * @member InvalidData
 * @member NotSupported
 * @member LimitReached
 * @enum_end
 */

/**
 * @enum_partial Box2DKind
 * @member None
 * @member World
 * @member Body
 * @member Shape
 * @member Joint
 * @member Chain
 * @member Contact
 * @member Character
 * @enum_end
 */

/**
 * @enum_partial Box2DBodyType
 * @member Static
 * @member Kinematic
 * @member Dynamic
 * @enum_end
 */

/**
 * @enum_partial Box2DShapeType
 * @member Circle
 * @member Capsule
 * @member Segment
 * @member Polygon
 * @member ChainSegment
 * @enum_end
 */

/**
 * @enum_partial Box2DJointType
 * @member Distance
 * @member Filter
 * @member Motor
 * @member Mover
 * @member Pogo
 * @member Prismatic
 * @member Revolute
 * @member Weld
 * @member Wheel
 * @enum_end
 */

/**
 * @enum_partial Box2DMix
 * @member Default
 * @member Minimum
 * @member Maximum
 * @member Average
 * @member Multiply
 * @enum_end
 */

/**
 * @enum_partial Box2DEvent
 * @member ContactBegin
 * @member ContactEnd
 * @member ContactHit
 * @member SensorBegin
 * @member SensorEnd
 * @member Joint
 * @member BodySleep
 * @member All
 * @enum_end
 */

/**
 * @enum_partial Box2DDebug
 * @member Shapes
 * @member Outlines
 * @member Joints
 * @member JointExtras
 * @member Bounds
 * @member Mass
 * @member Contacts
 * @member ContactNormals
 * @member ContactForces
 * @member FrictionForces
 * @member Islands
 * @member Characters
 * @member Interpolated
 * @member Standard
 * @enum_end
 */

/**
 * @enum_partial Box2DWorldParam
 * @member GravityX
 * @member GravityY
 * @member PixelsPerMetre
 * @member FixedHz
 * @member SubSteps
 * @member MaxSteps
 * @member Alpha
 * @member Steps
 * @member Time
 * @member Sleeping
 * @member Continuous
 * @member WarmStarting
 * @member Simd
 * @member Workers
 * @member RestitutionThreshold
 * @member RestitutionIterations
 * @member RestitutionPropagation
 * @member HitEventThreshold
 * @member ContactHertz
 * @member ContactDamping
 * @member ContactPushSpeed
 * @member ContactRecycleDistance
 * @member MaxLinearSpeed
 * @member FrictionMix
 * @member RestitutionMix
 * @member BodyCount
 * @member AwakeBodyCount
 * @member ShapeCount
 * @member ContactCount
 * @member JointCount
 * @member IslandCount
 * @member ByteCount
 * @member StepMs
 * @enum_end
 */

/**
 * @enum_partial Box2DBodyParam
 * @member Type
 * @member User
 * @member LinearDamping
 * @member AngularDamping
 * @member GravityScale
 * @member Awake
 * @member Enabled
 * @member Bullet
 * @member AllowSleep
 * @member SleepThreshold
 * @member SafetyFactor
 * @member LockX
 * @member LockY
 * @member LockAngle
 * @member ContactRecycling
 * @member ContactEvents
 * @member HitEvents
 * @member Mass
 * @member Inertia
 * @member CenterX
 * @member CenterY
 * @member LocalCenterX
 * @member LocalCenterY
 * @member MinExtent
 * @member MaxExtent
 * @member World
 * @member ShapeCount
 * @member JointCount
 * @member ContactCapacity
 * @enum_end
 */

/**
 * @enum_partial Box2DShapeParam
 * @member Type
 * @member Body
 * @member Chain
 * @member Sensor
 * @member User
 * @member Density
 * @member Friction
 * @member Restitution
 * @member RollingResistance
 * @member TangentSpeed
 * @member Material
 * @member Color
 * @member Category
 * @member Mask
 * @member Group
 * @member ContactEvents
 * @member HitEvents
 * @member SensorEvents
 * @enum_end
 */

/**
 * @enum_partial Box2DJointParam
 * @member Type
 * @member BodyA
 * @member BodyB
 * @member User
 * @member CollideConnected
 * @member ForceThreshold
 * @member TorqueThreshold
 * @member ConstraintHertz
 * @member ConstraintDamping
 * @member ForceX
 * @member ForceY
 * @member Torque
 * @member LinearSeparation
 * @member AngularSeparation
 * @member EnableSpring
 * @member SpringHertz
 * @member SpringDamping
 * @member EnableLimit
 * @member LowerLimit
 * @member UpperLimit
 * @member EnableMotor
 * @member MotorSpeed
 * @member MaxMotorForce
 * @member MaxMotorTorque
 * @member MotorForce
 * @member MotorTorque
 * @member Length
 * @member CurrentLength
 * @member MinSpringForce
 * @member MaxSpringForce
 * @member SpringForce
 * @member Target
 * @member Translation
 * @member Speed
 * @member Angle
 * @member VelocityX
 * @member VelocityY
 * @member AngularVelocity
 * @member MaxForceX
 * @member MaxForceY
 * @member MaxTorque
 * @member LinearHertz
 * @member LinearDamping
 * @member AngularHertz
 * @member AngularDamping
 * @member MaxSpringTorque
 * @member Impulse
 * @enum_end
 */

/**
 * @enum_partial Box2DCharacterParam
 * @member X
 * @member Y
 * @member RenderX
 * @member RenderY
 * @member VelocityX
 * @member VelocityY
 * @member OnGround
 * @member GroundBody
 * @member GroundNormalX
 * @member GroundNormalY
 * @member WallLeft
 * @member WallRight
 * @member Ceiling
 * @member MaxSpeed
 * @member JumpSpeed
 * @member Accelerate
 * @member Friction
 * @member StopSpeed
 * @member AirSteer
 * @member Gravity
 * @member MaxFallSpeed
 * @member StepHeight
 * @member MaxSlope
 * @member PushForce
 * @member CoyoteTime
 * @member JumpBuffer
 * @member Category
 * @member Mask
 * @member Radius
 * @member Height
 * @enum_end
 */

