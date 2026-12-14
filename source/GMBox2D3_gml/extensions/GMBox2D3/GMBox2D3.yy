{
  "$GMExtension": "",
  "%Name": "GMBox2D3",
  "androidactivityinject": null,
  "androidclassname": "GMBox2D3",
  "androidcodeinjection": "",
  "androidinject": null,
  "androidmanifestinject": null,
  "androidPermissions": [],
  "androidProps": true,
  "androidsourcedir": "",
  "author": "",
  "classname": "GMBox2D3",
  "copyToTargets": -1,
  "description": "Box2D v3 physics",
  "exportToGame": true,
  "extensionVersion": "1.0.0",
  "files": [
    {
      "$GMExtensionFile": "v1",
      "%Name": "",
      "constants": [],
      "copyToTargets": -1,
      "filename": "GMBox2D3.ext",
      "final": "box2d_destroy_all",
      "functions": [
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_get_version",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__box2d_get_version",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_get_version",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_last_error_code",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_last_error_code",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_last_error_code",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_last_error",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {String}",
          "externalName": "__EXT_NATIVE__box2d_last_error",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_last_error",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_is_valid",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} handle\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_is_valid",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_is_valid",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_handle_kind",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} handle\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_handle_kind",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_handle_kind",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_destroy_all",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_destroy_all",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_destroy_all",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_create",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} gravity_x\n@param {Real} gravity_y\n@param {Real} pixels_per_metre\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_create",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_create",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_create_def",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_create_def",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_create_def",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_destroy",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} world\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_destroy",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_destroy",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_get",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} world\n@param {Real} param\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_get",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_get",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_set",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} world\n@param {Real} param\n@param {Real} value\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_set",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_set",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_step",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} world\n@param {Real} seconds\n@param {Real} sub_steps\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_step",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_step",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_update",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} world\n@param {Real} seconds\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_update",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_update",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_update_begin",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} world\n@param {Real} seconds\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_update_begin",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_update_begin",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_update_step",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} world\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_update_step",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_update_step",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_count_moves",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} world\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_count_moves",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_count_moves",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_read_moves",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_read_moves",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_read_moves",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_read_moves_ext",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_read_moves_ext",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_read_moves_ext",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_count_events",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} world\n@param {Real} kinds\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_count_events",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_count_events",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_read_events",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_read_events",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_read_events",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_explode",
          "argCount": 7,
          "args": [
            2,
            2,
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} world\n@param {Real} x\n@param {Real} y\n@param {Real} radius\n@param {Real} falloff\n@param {Real} impulse_per_length\n@param {Real} mask\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_explode",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_explode",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_get_bounds",
          "argCount": 3,
          "args": [
            2,
            1,
            2
          ],
          "documentation": "@param {Real} world\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_get_bounds",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_get_bounds",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_get_profile",
          "argCount": 3,
          "args": [
            2,
            1,
            2
          ],
          "documentation": "@param {Real} world\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_get_profile",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_get_profile",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_get_hash",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} world\n@returns {String}",
          "externalName": "__EXT_NATIVE__box2d_world_get_hash",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_get_hash",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_rebuild_static_tree",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} world\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_rebuild_static_tree",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_rebuild_static_tree",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_cast_ray",
          "argCount": 4,
          "args": [
            1,
            2,
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_cast_ray",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_cast_ray",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_cast_ray_all",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_cast_ray_all",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_cast_ray_all",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_cast_rays",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_cast_rays",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_cast_rays",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_cast_circle",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_cast_circle",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_cast_circle",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_cast_capsule",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_cast_capsule",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_cast_capsule",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_cast_box",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_cast_box",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_cast_box",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_cast_polygon",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_cast_polygon",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_cast_polygon",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_overlap_point",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_overlap_point",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_overlap_point",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_overlap_rect",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_overlap_rect",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_overlap_rect",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_overlap_circle",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_overlap_circle",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_overlap_circle",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_overlap_capsule",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_overlap_capsule",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_overlap_capsule",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_overlap_box",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_overlap_box",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_overlap_box",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_overlap_polygon",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_overlap_polygon",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_overlap_polygon",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_debug_build",
          "argCount": 6,
          "args": [
            2,
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} world\n@param {Real} flags\n@param {Real} x1\n@param {Real} y1\n@param {Real} x2\n@param {Real} y2\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_debug_build",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_debug_build",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_debug_count_lines",
          "argCount": 0,
          "args": [],
          "documentation": "@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_debug_count_lines",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_debug_count_lines",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_debug_read_triangles",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_debug_read_triangles",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_debug_read_triangles",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_debug_read_lines",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_debug_read_lines",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_debug_read_lines",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_set_quad",
          "argCount": 11,
          "args": [
            2,
            2,
            2,
            2,
            2,
            2,
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} width\n@param {Real} height\n@param {Real} origin_x\n@param {Real} origin_y\n@param {Real} u1\n@param {Real} v1\n@param {Real} u2\n@param {Real} v2\n@param {Real} color\n@param {Real} alpha\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_set_quad",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_set_quad",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_clear_quad",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} body\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_clear_quad",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_clear_quad",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_count_quads",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} world\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_count_quads",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_count_quads",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_read_quads",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_read_quads",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_read_quads",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_snapshot_size",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} world\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_snapshot_size",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_snapshot_size",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_snapshot_save",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_snapshot_save",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_snapshot_save",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_snapshot_restore",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_snapshot_restore",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_snapshot_restore",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_create_from_snapshot",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_create_from_snapshot",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_create_from_snapshot",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_record_start",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} world\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_record_start",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_record_start",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_record_stop",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} world\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_record_stop",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_record_stop",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_record_save",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_record_save",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_record_save",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_replay_create",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_replay_create",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_replay_create",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_replay_step",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} replay\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_replay_step",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_replay_step",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_replay_seek",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} replay\n@param {Real} frame\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_replay_seek",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_replay_seek",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_replay_get_info",
          "argCount": 3,
          "args": [
            2,
            1,
            2
          ],
          "documentation": "@param {Real} replay\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_replay_get_info",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_replay_get_info",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_replay_destroy",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} replay\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_replay_destroy",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_replay_destroy",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_create",
          "argCount": 5,
          "args": [
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} world\n@param {Real} type\n@param {Real} x\n@param {Real} y\n@param {Real} angle\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_create",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_create",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_body_create_def",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_create_def",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_body_create_def",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_destroy",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} body\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_destroy",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_destroy",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_get",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} param\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_get",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_get",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_set",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} param\n@param {Real} value\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_set",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_set",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_get_x",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} body\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_get_x",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_get_x",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_get_y",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} body\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_get_y",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_get_y",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_get_angle",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} body\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_get_angle",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_get_angle",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_get_velocity_x",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} body\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_get_velocity_x",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_get_velocity_x",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_get_velocity_y",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} body\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_get_velocity_y",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_get_velocity_y",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_get_angular_velocity",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} body\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_get_angular_velocity",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_get_angular_velocity",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_set_transform",
          "argCount": 4,
          "args": [
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} x\n@param {Real} y\n@param {Real} angle\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_set_transform",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_set_transform",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_set_target",
          "argCount": 6,
          "args": [
            2,
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} x\n@param {Real} y\n@param {Real} angle\n@param {Real} seconds\n@param {Real} wake\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_set_target",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_set_target",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_set_velocity",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} velocity_x\n@param {Real} velocity_y\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_set_velocity",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_set_velocity",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_set_angular_velocity",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} degrees\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_set_angular_velocity",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_set_angular_velocity",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_apply_force",
          "argCount": 6,
          "args": [
            2,
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} force_x\n@param {Real} force_y\n@param {Real} x\n@param {Real} y\n@param {Real} wake\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_apply_force",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_apply_force",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_apply_force_center",
          "argCount": 4,
          "args": [
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} force_x\n@param {Real} force_y\n@param {Real} wake\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_apply_force_center",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_apply_force_center",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_apply_torque",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} torque\n@param {Real} wake\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_apply_torque",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_apply_torque",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_apply_impulse",
          "argCount": 6,
          "args": [
            2,
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} impulse_x\n@param {Real} impulse_y\n@param {Real} x\n@param {Real} y\n@param {Real} wake\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_apply_impulse",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_apply_impulse",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_apply_impulse_center",
          "argCount": 4,
          "args": [
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} impulse_x\n@param {Real} impulse_y\n@param {Real} wake\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_apply_impulse_center",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_apply_impulse_center",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_apply_angular_impulse",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} impulse\n@param {Real} wake\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_apply_angular_impulse",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_apply_angular_impulse",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_clear_forces",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} body\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_clear_forces",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_clear_forces",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_set_mass",
          "argCount": 5,
          "args": [
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} mass\n@param {Real} center_x\n@param {Real} center_y\n@param {Real} inertia\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_set_mass",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_set_mass",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_update_mass",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} body\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_update_mass",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_update_mass",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_wake_touching",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} body\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_wake_touching",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_wake_touching",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_set_name",
          "argCount": 2,
          "args": [
            2,
            1
          ],
          "documentation": "@param {Real} body\n@param {String} name\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_set_name",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_set_name",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_body_get_name",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} body\n@returns {String}",
          "externalName": "__EXT_NATIVE__box2d_body_get_name",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_body_get_name",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 1
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_body_to_world",
          "argCount": 4,
          "args": [
            1,
            2,
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_to_world",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_body_to_world",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_body_to_local",
          "argCount": 4,
          "args": [
            1,
            2,
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_to_local",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_body_to_local",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_body_point_velocity",
          "argCount": 4,
          "args": [
            1,
            2,
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_point_velocity",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_body_point_velocity",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_body_get_bounds",
          "argCount": 3,
          "args": [
            2,
            1,
            2
          ],
          "documentation": "@param {Real} body\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_get_bounds",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_body_get_bounds",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_body_read_shapes",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_read_shapes",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_body_read_shapes",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_body_read_joints",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_read_joints",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_body_read_joints",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_body_read_contacts",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_body_read_contacts",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_body_read_contacts",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_shape_def_create",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_def_create",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_shape_def_create",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_shape_def_destroy",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} definition\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_def_destroy",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_shape_def_destroy",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_shape_create_circle",
          "argCount": 5,
          "args": [
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} definition\n@param {Real} x\n@param {Real} y\n@param {Real} radius\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_create_circle",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_shape_create_circle",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_shape_create_capsule",
          "argCount": 7,
          "args": [
            2,
            2,
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} definition\n@param {Real} x1\n@param {Real} y1\n@param {Real} x2\n@param {Real} y2\n@param {Real} radius\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_create_capsule",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_shape_create_capsule",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_shape_create_box",
          "argCount": 8,
          "args": [
            2,
            2,
            2,
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} definition\n@param {Real} width\n@param {Real} height\n@param {Real} x\n@param {Real} y\n@param {Real} angle\n@param {Real} radius\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_create_box",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_shape_create_box",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_shape_create_polygon",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_create_polygon",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_shape_create_polygon",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_shape_create_segment",
          "argCount": 6,
          "args": [
            2,
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} definition\n@param {Real} x1\n@param {Real} y1\n@param {Real} x2\n@param {Real} y2\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_create_segment",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_shape_create_segment",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_shape_create_chain_segment",
          "argCount": 10,
          "args": [
            2,
            2,
            2,
            2,
            2,
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body\n@param {Real} definition\n@param {Real} ghost_x1\n@param {Real} ghost_y1\n@param {Real} x1\n@param {Real} y1\n@param {Real} x2\n@param {Real} y2\n@param {Real} ghost_x2\n@param {Real} ghost_y2\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_create_chain_segment",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_shape_create_chain_segment",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_shape_destroy",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} shape\n@param {Real} update_mass\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_destroy",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_shape_destroy",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_shape_get",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} shape\n@param {Real} param\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_get",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_shape_get",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_shape_set",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} shape\n@param {Real} param\n@param {Real} value\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_set",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_shape_set",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_shape_set_filter",
          "argCount": 4,
          "args": [
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} shape\n@param {Real} category\n@param {Real} mask\n@param {Real} group\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_set_filter",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_shape_set_filter",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_shape_set_one_way",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} shape\n@param {Real} normal_x\n@param {Real} normal_y\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_set_one_way",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_shape_set_one_way",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_shape_set_circle",
          "argCount": 4,
          "args": [
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} shape\n@param {Real} x\n@param {Real} y\n@param {Real} radius\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_set_circle",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_shape_set_circle",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_shape_set_capsule",
          "argCount": 6,
          "args": [
            2,
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} shape\n@param {Real} x1\n@param {Real} y1\n@param {Real} x2\n@param {Real} y2\n@param {Real} radius\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_set_capsule",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_shape_set_capsule",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_shape_set_box",
          "argCount": 7,
          "args": [
            2,
            2,
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} shape\n@param {Real} width\n@param {Real} height\n@param {Real} x\n@param {Real} y\n@param {Real} angle\n@param {Real} radius\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_set_box",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_shape_set_box",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_shape_set_polygon",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_set_polygon",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_shape_set_polygon",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_shape_set_segment",
          "argCount": 5,
          "args": [
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} shape\n@param {Real} x1\n@param {Real} y1\n@param {Real} x2\n@param {Real} y2\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_set_segment",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_shape_set_segment",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_shape_read_geometry",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_read_geometry",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_shape_read_geometry",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_shape_test_point",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} shape\n@param {Real} x\n@param {Real} y\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_test_point",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_shape_test_point",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_shape_cast_ray",
          "argCount": 4,
          "args": [
            1,
            2,
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_cast_ray",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_shape_cast_ray",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_shape_closest_point",
          "argCount": 4,
          "args": [
            1,
            2,
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_closest_point",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_shape_closest_point",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_shape_get_bounds",
          "argCount": 3,
          "args": [
            2,
            1,
            2
          ],
          "documentation": "@param {Real} shape\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_get_bounds",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_shape_get_bounds",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_shape_apply_wind",
          "argCount": 6,
          "args": [
            2,
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} shape\n@param {Real} wind_x\n@param {Real} wind_y\n@param {Real} drag\n@param {Real} lift\n@param {Real} wake\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_apply_wind",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_shape_apply_wind",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_shape_read_contacts",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_read_contacts",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_shape_read_contacts",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_shape_read_overlaps",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_read_overlaps",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_shape_read_overlaps",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_shape_distance",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} shape_a\n@param {Real} shape_b\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_shape_distance",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_shape_distance",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_contact_read",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_contact_read",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_contact_read",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_chain_create",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_chain_create",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_chain_create",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_chain_destroy",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} chain\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_chain_destroy",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_chain_destroy",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_chain_count",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} chain\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_chain_count",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_chain_count",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_chain_read_segments",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_chain_read_segments",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_chain_read_segments",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_chain_set_material",
          "argCount": 7,
          "args": [
            2,
            2,
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} chain\n@param {Real} segment\n@param {Real} friction\n@param {Real} restitution\n@param {Real} rolling_resistance\n@param {Real} tangent_speed\n@param {Real} material\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_chain_set_material",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_chain_set_material",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_joint_create_def",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_joint_create_def",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_joint_create_def",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_joint_create_distance",
          "argCount": 6,
          "args": [
            2,
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body_a\n@param {Real} body_b\n@param {Real} x1\n@param {Real} y1\n@param {Real} x2\n@param {Real} y2\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_joint_create_distance",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_joint_create_distance",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_joint_create_revolute",
          "argCount": 4,
          "args": [
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body_a\n@param {Real} body_b\n@param {Real} x\n@param {Real} y\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_joint_create_revolute",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_joint_create_revolute",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_joint_create_prismatic",
          "argCount": 5,
          "args": [
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body_a\n@param {Real} body_b\n@param {Real} x\n@param {Real} y\n@param {Real} axis\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_joint_create_prismatic",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_joint_create_prismatic",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_joint_create_wheel",
          "argCount": 5,
          "args": [
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body_a\n@param {Real} body_b\n@param {Real} x\n@param {Real} y\n@param {Real} axis\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_joint_create_wheel",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_joint_create_wheel",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_joint_create_weld",
          "argCount": 4,
          "args": [
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} body_a\n@param {Real} body_b\n@param {Real} x\n@param {Real} y\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_joint_create_weld",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_joint_create_weld",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_joint_create_motor",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} body_a\n@param {Real} body_b\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_joint_create_motor",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_joint_create_motor",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_joint_create_filter",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} body_a\n@param {Real} body_b\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_joint_create_filter",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_joint_create_filter",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_joint_destroy",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} joint\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_joint_destroy",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_joint_destroy",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_joint_get",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} joint\n@param {Real} param\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_joint_get",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_joint_get",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_joint_set",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} joint\n@param {Real} param\n@param {Real} value\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_joint_set",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_joint_set",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_joint_set_limits",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} joint\n@param {Real} lower\n@param {Real} upper\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_joint_set_limits",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_joint_set_limits",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_joint_set_frame_a",
          "argCount": 4,
          "args": [
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} joint\n@param {Real} x\n@param {Real} y\n@param {Real} angle\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_joint_set_frame_a",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_joint_set_frame_a",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_joint_set_frame_b",
          "argCount": 4,
          "args": [
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} joint\n@param {Real} x\n@param {Real} y\n@param {Real} angle\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_joint_set_frame_b",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_joint_set_frame_b",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_joint_wake",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} joint\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_joint_wake",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_joint_wake",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_character_create",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_character_create",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_character_create",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_character_destroy",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} character\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_character_destroy",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_character_destroy",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_character_update",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} character\n@param {Real} seconds\n@param {Real} throttle\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_character_update",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_character_update",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_character_jump",
          "argCount": 1,
          "args": [
            2
          ],
          "documentation": "@param {Real} character\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_character_jump",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_character_jump",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_character_cut_jump",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} character\n@param {Real} factor\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_character_cut_jump",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_character_cut_jump",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_character_drop",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} character\n@param {Real} seconds\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_character_drop",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_character_drop",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_character_move",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} character\n@param {Real} dx\n@param {Real} dy\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_character_move",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_character_move",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_character_teleport",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} character\n@param {Real} x\n@param {Real} y\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_character_teleport",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_character_teleport",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_character_get",
          "argCount": 2,
          "args": [
            2,
            2
          ],
          "documentation": "@param {Real} character\n@param {Real} param\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_character_get",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_character_get",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_character_set",
          "argCount": 3,
          "args": [
            2,
            2,
            2
          ],
          "documentation": "@param {Real} character\n@param {Real} param\n@param {Real} value\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_character_set",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_character_set",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "box2d_world_cast_mover",
          "argCount": 10,
          "args": [
            2,
            2,
            2,
            2,
            2,
            2,
            2,
            2,
            2,
            2
          ],
          "documentation": "@param {Real} world\n@param {Real} x1\n@param {Real} y1\n@param {Real} x2\n@param {Real} y2\n@param {Real} radius\n@param {Real} dx\n@param {Real} dy\n@param {Real} category\n@param {Real} mask\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_cast_mover",
          "help": "",
          "hidden": false,
          "kind": 4,
          "name": "box2d_world_cast_mover",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_world_collide_mover",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_world_collide_mover",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_world_collide_mover",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_solve_planes",
          "argCount": 4,
          "args": [
            1,
            2,
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_solve_planes",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_solve_planes",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__box2d_clip_vector",
          "argCount": 4,
          "args": [
            1,
            2,
            1,
            2
          ],
          "documentation": "@param {Pointer} _arg_buffer\n@param {Real} _arg_buffer_length\n@param {Pointer} _ret_buffer\n@param {Real} _ret_buffer_length\n@returns {Real}",
          "externalName": "__EXT_NATIVE__box2d_clip_vector",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__box2d_clip_vector",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        },
        {
          "$GMExtensionFunction": "",
          "%Name": "__GMBox2D3_queue_buffer",
          "argCount": 2,
          "args": [
            1,
            2
          ],
          "documentation": "@param {Pointer} _buffer_ptr\n@param {Real} _buffer_size",
          "externalName": "__EXT_NATIVE__GMBox2D3_queue_buffer",
          "help": "",
          "hidden": true,
          "kind": 4,
          "name": "__GMBox2D3_queue_buffer",
          "resourceType": "GMExtensionFunction",
          "resourceVersion": "2.0",
          "returnType": 2
        }
      ],
      "init": "",
      "kind": 4,
      "name": "",
      "origname": "",
      "ProxyFiles": [
        {
          "$GMProxyFile": "",
          "%Name": "GMBox2D3.js",
          "name": "GMBox2D3.js",
          "resourceType": "GMProxyFile",
          "resourceVersion": "2.0",
          "TargetMask": 5
        },
        {
          "$GMProxyFile": "",
          "%Name": "GMBox2D3.dll",
          "name": "GMBox2D3.dll",
          "resourceType": "GMProxyFile",
          "resourceVersion": "2.0",
          "TargetMask": 6
        },
        {
          "$GMProxyFile": "",
          "%Name": "libGMBox2D3.dylib",
          "name": "libGMBox2D3.dylib",
          "resourceType": "GMProxyFile",
          "resourceVersion": "2.0",
          "TargetMask": 1
        },
        {
          "$GMProxyFile": "",
          "%Name": "libGMBox2D3.so",
          "name": "libGMBox2D3.so",
          "resourceType": "GMProxyFile",
          "resourceVersion": "2.0",
          "TargetMask": 7
        }
      ],
      "resourceType": "GMExtensionFile",
      "resourceVersion": "2.0",
      "uncompress": false,
      "usesRunnerInterface": false
    }
  ],
  "gradleinject": null,
  "hasConvertedCodeInjection": true,
  "helpfile": "",
  "HTML5CodeInjection": "",
  "html5Props": false,
  "IncludedResources": [],
  "installdir": "",
  "iosCocoaPodDependencies": "",
  "iosCocoaPods": "",
  "ioscodeinjection": "",
  "iosdelegatename": "",
  "iosplistinject": "",
  "iosProps": true,
  "iosSystemFrameworkEntries": [],
  "iosThirdPartyFrameworkEntries": [
    {
      "$GMExtensionFrameworkEntry": "",
      "%Name": "GMBox2D3.xcframework",
      "embed": 0,
      "name": "GMBox2D3.xcframework",
      "resourceType": "GMExtensionFrameworkEntry",
      "resourceVersion": "2.0",
      "weakReference": false
    }
  ],
  "license": "Zlib",
  "maccompilerflags": "",
  "maclinkerflags": "-ObjC",
  "macsourcedir": "",
  "name": "GMBox2D3",
  "options": [],
  "optionsFile": "options.json",
  "packageId": "",
  "parent": {
    "name": "GMBox2D3",
    "path": "folders/GMBox2D3.yy"
  },
  "productId": "",
  "resourceType": "GMExtension",
  "resourceVersion": "2.0",
  "sourcedir": "",
  "supportedTargets": -1,
  "tvosclassname": null,
  "tvosCocoaPodDependencies": "",
  "tvosCocoaPods": "",
  "tvoscodeinjection": "",
  "tvosdelegatename": null,
  "tvosmaccompilerflags": "",
  "tvosmaclinkerflags": "",
  "tvosplistinject": null,
  "tvosProps": false,
  "tvosSystemFrameworkEntries": [],
  "tvosThirdPartyFrameworkEntries": []
}