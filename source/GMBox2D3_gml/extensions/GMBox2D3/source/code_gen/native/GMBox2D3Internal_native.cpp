// ##### extgen :: Auto-generated file do not edit!! #####

#include "GMBox2D3Internal_native.h"
#include "GMBox2D3Internal_exports.h"

using namespace gm_structs;
using namespace gm::wire::codec;

static std::queue<gm::wire::GMBuffer> __buffer_queue;

// Internal function used for queueing buffers to native code
GMEXPORT double __EXT_NATIVE__GMBox2D3_queue_buffer(char* __arg_buffer, double __arg_buffer_length)
{
    gm::wire::GMBuffer __buff{__arg_buffer, static_cast<uint64_t>(__arg_buffer_length)};
    __buffer_queue.push(__buff);

    return 1.0;
}

GMEXPORT char* __EXT_NATIVE__box2d_get_version()
{
    static std::string __result;
    __result = box2d_get_version();
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__box2d_last_error_code()
{
    auto&& __result = box2d_last_error_code();
    return static_cast<double>(__result);
}

GMEXPORT char* __EXT_NATIVE__box2d_last_error()
{
    static std::string __result;
    __result = box2d_last_error();
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__box2d_is_valid(double handle)
{
    auto&& __result = box2d_is_valid(static_cast<double>(handle));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_handle_kind(double handle)
{
    auto&& __result = box2d_handle_kind(static_cast<double>(handle));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_destroy_all()
{
    box2d_destroy_all();
    return 0;
}

GMEXPORT double __EXT_NATIVE__box2d_world_create(double gravity_x, double gravity_y, double pixels_per_metre)
{
    auto&& __result = box2d_world_create(static_cast<double>(gravity_x), static_cast<double>(gravity_y), static_cast<double>(pixels_per_metre));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_create_def(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: def, type: struct Box2DWorldDef
    gm_structs::Box2DWorldDef def = gm::wire::codec::readValue<gm_structs::Box2DWorldDef>(__br);

    auto&& __result = box2d_world_create_def(def);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_destroy(double world)
{
    auto&& __result = box2d_world_destroy(static_cast<double>(world));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_get(double world, double param)
{
    auto&& __result = box2d_world_get(static_cast<double>(world), static_cast<std::int32_t>(param));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_set(double world, double param, double value)
{
    auto&& __result = box2d_world_set(static_cast<double>(world), static_cast<std::int32_t>(param), static_cast<double>(value));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_step(double world, double seconds, double sub_steps)
{
    auto&& __result = box2d_world_step(static_cast<double>(world), static_cast<double>(seconds), static_cast<std::int32_t>(sub_steps));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_update(double world, double seconds)
{
    auto&& __result = box2d_world_update(static_cast<double>(world), static_cast<double>(seconds));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_update_begin(double world, double seconds)
{
    auto&& __result = box2d_world_update_begin(static_cast<double>(world), static_cast<double>(seconds));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_update_step(double world)
{
    auto&& __result = box2d_world_update_step(static_cast<double>(world));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_count_moves(double world)
{
    auto&& __result = box2d_world_count_moves(static_cast<double>(world));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_read_moves(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_read_moves(world, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_read_moves_ext(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_read_moves_ext(world, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_count_events(double world, double kinds)
{
    auto&& __result = box2d_world_count_events(static_cast<double>(world), static_cast<std::int32_t>(kinds));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_read_events(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: kinds, type: Int32
    std::int32_t kinds = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_read_events(world, kinds, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_explode(double world, double x, double y, double radius, double falloff, double impulse_per_length, double mask)
{
    auto&& __result = box2d_world_explode(static_cast<double>(world), static_cast<double>(x), static_cast<double>(y), static_cast<double>(radius), static_cast<double>(falloff), static_cast<double>(impulse_per_length), static_cast<double>(mask));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_get_bounds(double world, char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = box2d_world_get_bounds(static_cast<double>(world));
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct Box2DRect
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__box2d_world_get_profile(double world, char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = box2d_world_get_profile(static_cast<double>(world));
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct Box2DProfile
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT char* __EXT_NATIVE__box2d_world_get_hash(double world)
{
    static std::string __result;
    __result = box2d_world_get_hash(static_cast<double>(world));
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__box2d_world_rebuild_static_tree(double world)
{
    auto&& __result = box2d_world_rebuild_static_tree(static_cast<double>(world));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_cast_ray(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: x1, type: Float64
    double x1 = gm::wire::codec::readValue<double>(__br);

    // field: y1, type: Float64
    double y1 = gm::wire::codec::readValue<double>(__br);

    // field: x2, type: Float64
    double x2 = gm::wire::codec::readValue<double>(__br);

    // field: y2, type: Float64
    double y2 = gm::wire::codec::readValue<double>(__br);

    // field: category, type: Float64
    double category = gm::wire::codec::readValue<double>(__br);

    // field: mask, type: Float64
    double mask = gm::wire::codec::readValue<double>(__br);

    auto&& __result = box2d_world_cast_ray(world, x1, y1, x2, y2, category, mask);
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct Box2DHit
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__box2d_world_cast_ray_all(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: x1, type: Float64
    double x1 = gm::wire::codec::readValue<double>(__br);

    // field: y1, type: Float64
    double y1 = gm::wire::codec::readValue<double>(__br);

    // field: x2, type: Float64
    double x2 = gm::wire::codec::readValue<double>(__br);

    // field: y2, type: Float64
    double y2 = gm::wire::codec::readValue<double>(__br);

    // field: category, type: Float64
    double category = gm::wire::codec::readValue<double>(__br);

    // field: mask, type: Float64
    double mask = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_cast_ray_all(world, x1, y1, x2, y2, category, mask, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_cast_rays(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: rays, type: Buffer
    gm::wire::GMBuffer rays = __buffer_queue.front();
    __buffer_queue.pop();

    // field: rays_offset, type: Int32
    std::int32_t rays_offset = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: count, type: Int32
    std::int32_t count = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: category, type: Float64
    double category = gm::wire::codec::readValue<double>(__br);

    // field: mask, type: Float64
    double mask = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_cast_rays(world, rays, rays_offset, count, category, mask, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_cast_circle(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: x, type: Float64
    double x = gm::wire::codec::readValue<double>(__br);

    // field: y, type: Float64
    double y = gm::wire::codec::readValue<double>(__br);

    // field: radius, type: Float64
    double radius = gm::wire::codec::readValue<double>(__br);

    // field: dx, type: Float64
    double dx = gm::wire::codec::readValue<double>(__br);

    // field: dy, type: Float64
    double dy = gm::wire::codec::readValue<double>(__br);

    // field: category, type: Float64
    double category = gm::wire::codec::readValue<double>(__br);

    // field: mask, type: Float64
    double mask = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_cast_circle(world, x, y, radius, dx, dy, category, mask, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_cast_capsule(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: x1, type: Float64
    double x1 = gm::wire::codec::readValue<double>(__br);

    // field: y1, type: Float64
    double y1 = gm::wire::codec::readValue<double>(__br);

    // field: x2, type: Float64
    double x2 = gm::wire::codec::readValue<double>(__br);

    // field: y2, type: Float64
    double y2 = gm::wire::codec::readValue<double>(__br);

    // field: radius, type: Float64
    double radius = gm::wire::codec::readValue<double>(__br);

    // field: dx, type: Float64
    double dx = gm::wire::codec::readValue<double>(__br);

    // field: dy, type: Float64
    double dy = gm::wire::codec::readValue<double>(__br);

    // field: category, type: Float64
    double category = gm::wire::codec::readValue<double>(__br);

    // field: mask, type: Float64
    double mask = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_cast_capsule(world, x1, y1, x2, y2, radius, dx, dy, category, mask, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_cast_box(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: x, type: Float64
    double x = gm::wire::codec::readValue<double>(__br);

    // field: y, type: Float64
    double y = gm::wire::codec::readValue<double>(__br);

    // field: width, type: Float64
    double width = gm::wire::codec::readValue<double>(__br);

    // field: height, type: Float64
    double height = gm::wire::codec::readValue<double>(__br);

    // field: angle, type: Float64
    double angle = gm::wire::codec::readValue<double>(__br);

    // field: dx, type: Float64
    double dx = gm::wire::codec::readValue<double>(__br);

    // field: dy, type: Float64
    double dy = gm::wire::codec::readValue<double>(__br);

    // field: category, type: Float64
    double category = gm::wire::codec::readValue<double>(__br);

    // field: mask, type: Float64
    double mask = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_cast_box(world, x, y, width, height, angle, dx, dy, category, mask, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_cast_polygon(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: points, type: Buffer
    gm::wire::GMBuffer points = __buffer_queue.front();
    __buffer_queue.pop();

    // field: points_offset, type: Int32
    std::int32_t points_offset = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: count, type: Int32
    std::int32_t count = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: radius, type: Float64
    double radius = gm::wire::codec::readValue<double>(__br);

    // field: dx, type: Float64
    double dx = gm::wire::codec::readValue<double>(__br);

    // field: dy, type: Float64
    double dy = gm::wire::codec::readValue<double>(__br);

    // field: category, type: Float64
    double category = gm::wire::codec::readValue<double>(__br);

    // field: mask, type: Float64
    double mask = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_cast_polygon(world, points, points_offset, count, radius, dx, dy, category, mask, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_overlap_point(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: x, type: Float64
    double x = gm::wire::codec::readValue<double>(__br);

    // field: y, type: Float64
    double y = gm::wire::codec::readValue<double>(__br);

    // field: category, type: Float64
    double category = gm::wire::codec::readValue<double>(__br);

    // field: mask, type: Float64
    double mask = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_overlap_point(world, x, y, category, mask, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_overlap_rect(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: x1, type: Float64
    double x1 = gm::wire::codec::readValue<double>(__br);

    // field: y1, type: Float64
    double y1 = gm::wire::codec::readValue<double>(__br);

    // field: x2, type: Float64
    double x2 = gm::wire::codec::readValue<double>(__br);

    // field: y2, type: Float64
    double y2 = gm::wire::codec::readValue<double>(__br);

    // field: category, type: Float64
    double category = gm::wire::codec::readValue<double>(__br);

    // field: mask, type: Float64
    double mask = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_overlap_rect(world, x1, y1, x2, y2, category, mask, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_overlap_circle(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: x, type: Float64
    double x = gm::wire::codec::readValue<double>(__br);

    // field: y, type: Float64
    double y = gm::wire::codec::readValue<double>(__br);

    // field: radius, type: Float64
    double radius = gm::wire::codec::readValue<double>(__br);

    // field: category, type: Float64
    double category = gm::wire::codec::readValue<double>(__br);

    // field: mask, type: Float64
    double mask = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_overlap_circle(world, x, y, radius, category, mask, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_overlap_capsule(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: x1, type: Float64
    double x1 = gm::wire::codec::readValue<double>(__br);

    // field: y1, type: Float64
    double y1 = gm::wire::codec::readValue<double>(__br);

    // field: x2, type: Float64
    double x2 = gm::wire::codec::readValue<double>(__br);

    // field: y2, type: Float64
    double y2 = gm::wire::codec::readValue<double>(__br);

    // field: radius, type: Float64
    double radius = gm::wire::codec::readValue<double>(__br);

    // field: category, type: Float64
    double category = gm::wire::codec::readValue<double>(__br);

    // field: mask, type: Float64
    double mask = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_overlap_capsule(world, x1, y1, x2, y2, radius, category, mask, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_overlap_box(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: x, type: Float64
    double x = gm::wire::codec::readValue<double>(__br);

    // field: y, type: Float64
    double y = gm::wire::codec::readValue<double>(__br);

    // field: width, type: Float64
    double width = gm::wire::codec::readValue<double>(__br);

    // field: height, type: Float64
    double height = gm::wire::codec::readValue<double>(__br);

    // field: angle, type: Float64
    double angle = gm::wire::codec::readValue<double>(__br);

    // field: category, type: Float64
    double category = gm::wire::codec::readValue<double>(__br);

    // field: mask, type: Float64
    double mask = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_overlap_box(world, x, y, width, height, angle, category, mask, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_overlap_polygon(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: points, type: Buffer
    gm::wire::GMBuffer points = __buffer_queue.front();
    __buffer_queue.pop();

    // field: points_offset, type: Int32
    std::int32_t points_offset = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: count, type: Int32
    std::int32_t count = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: radius, type: Float64
    double radius = gm::wire::codec::readValue<double>(__br);

    // field: category, type: Float64
    double category = gm::wire::codec::readValue<double>(__br);

    // field: mask, type: Float64
    double mask = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_overlap_polygon(world, points, points_offset, count, radius, category, mask, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_debug_build(double world, double flags, double x1, double y1, double x2, double y2)
{
    auto&& __result = box2d_world_debug_build(static_cast<double>(world), static_cast<std::int32_t>(flags), static_cast<double>(x1), static_cast<double>(y1), static_cast<double>(x2), static_cast<double>(y2));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_debug_count_lines()
{
    auto&& __result = box2d_debug_count_lines();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_debug_read_triangles(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_debug_read_triangles(buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_debug_read_lines(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_debug_read_lines(buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_set_quad(double body, double width, double height, double origin_x, double origin_y, double u1, double v1, double u2, double v2, double color, double alpha)
{
    auto&& __result = box2d_body_set_quad(static_cast<double>(body), static_cast<double>(width), static_cast<double>(height), static_cast<double>(origin_x), static_cast<double>(origin_y), static_cast<double>(u1), static_cast<double>(v1), static_cast<double>(u2), static_cast<double>(v2), static_cast<double>(color), static_cast<double>(alpha));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_clear_quad(double body)
{
    auto&& __result = box2d_body_clear_quad(static_cast<double>(body));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_count_quads(double world)
{
    auto&& __result = box2d_world_count_quads(static_cast<double>(world));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_read_quads(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: depth, type: Float64
    double depth = gm::wire::codec::readValue<double>(__br);

    // field: x1, type: Float64
    double x1 = gm::wire::codec::readValue<double>(__br);

    // field: y1, type: Float64
    double y1 = gm::wire::codec::readValue<double>(__br);

    // field: x2, type: Float64
    double x2 = gm::wire::codec::readValue<double>(__br);

    // field: y2, type: Float64
    double y2 = gm::wire::codec::readValue<double>(__br);

    auto&& __result = box2d_world_read_quads(world, buffer, offset, depth, x1, y1, x2, y2);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_snapshot_size(double world)
{
    auto&& __result = box2d_world_snapshot_size(static_cast<double>(world));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_snapshot_save(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_snapshot_save(world, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_snapshot_restore(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: size, type: Int32
    std::int32_t size = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_snapshot_restore(world, buffer, offset, size);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_create_from_snapshot(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: size, type: Int32
    std::int32_t size = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_create_from_snapshot(buffer, offset, size);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_record_start(double world)
{
    auto&& __result = box2d_world_record_start(static_cast<double>(world));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_record_stop(double world)
{
    auto&& __result = box2d_world_record_stop(static_cast<double>(world));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_record_save(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_record_save(world, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_replay_create(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: size, type: Int32
    std::int32_t size = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: pixels_per_metre, type: Float64
    double pixels_per_metre = gm::wire::codec::readValue<double>(__br);

    auto&& __result = box2d_replay_create(buffer, offset, size, pixels_per_metre);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_replay_step(double replay)
{
    auto&& __result = box2d_replay_step(static_cast<std::int32_t>(replay));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_replay_seek(double replay, double frame)
{
    auto&& __result = box2d_replay_seek(static_cast<std::int32_t>(replay), static_cast<std::int32_t>(frame));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_replay_get_info(double replay, char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = box2d_replay_get_info(static_cast<std::int32_t>(replay));
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct Box2DReplayInfo
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__box2d_replay_destroy(double replay)
{
    auto&& __result = box2d_replay_destroy(static_cast<std::int32_t>(replay));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_create(double world, double type, double x, double y, double angle)
{
    auto&& __result = box2d_body_create(static_cast<double>(world), static_cast<std::int32_t>(type), static_cast<double>(x), static_cast<double>(y), static_cast<double>(angle));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_create_def(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: def, type: struct Box2DBodyDef
    gm_structs::Box2DBodyDef def = gm::wire::codec::readValue<gm_structs::Box2DBodyDef>(__br);

    auto&& __result = box2d_body_create_def(world, def);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_destroy(double body)
{
    auto&& __result = box2d_body_destroy(static_cast<double>(body));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_get(double body, double param)
{
    auto&& __result = box2d_body_get(static_cast<double>(body), static_cast<std::int32_t>(param));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_set(double body, double param, double value)
{
    auto&& __result = box2d_body_set(static_cast<double>(body), static_cast<std::int32_t>(param), static_cast<double>(value));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_get_x(double body)
{
    auto&& __result = box2d_body_get_x(static_cast<double>(body));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_get_y(double body)
{
    auto&& __result = box2d_body_get_y(static_cast<double>(body));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_get_angle(double body)
{
    auto&& __result = box2d_body_get_angle(static_cast<double>(body));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_get_velocity_x(double body)
{
    auto&& __result = box2d_body_get_velocity_x(static_cast<double>(body));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_get_velocity_y(double body)
{
    auto&& __result = box2d_body_get_velocity_y(static_cast<double>(body));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_get_angular_velocity(double body)
{
    auto&& __result = box2d_body_get_angular_velocity(static_cast<double>(body));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_set_transform(double body, double x, double y, double angle)
{
    auto&& __result = box2d_body_set_transform(static_cast<double>(body), static_cast<double>(x), static_cast<double>(y), static_cast<double>(angle));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_set_target(double body, double x, double y, double angle, double seconds, double wake)
{
    auto&& __result = box2d_body_set_target(static_cast<double>(body), static_cast<double>(x), static_cast<double>(y), static_cast<double>(angle), static_cast<double>(seconds), static_cast<bool>(wake));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_set_velocity(double body, double velocity_x, double velocity_y)
{
    auto&& __result = box2d_body_set_velocity(static_cast<double>(body), static_cast<double>(velocity_x), static_cast<double>(velocity_y));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_set_angular_velocity(double body, double degrees)
{
    auto&& __result = box2d_body_set_angular_velocity(static_cast<double>(body), static_cast<double>(degrees));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_apply_force(double body, double force_x, double force_y, double x, double y, double wake)
{
    auto&& __result = box2d_body_apply_force(static_cast<double>(body), static_cast<double>(force_x), static_cast<double>(force_y), static_cast<double>(x), static_cast<double>(y), static_cast<bool>(wake));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_apply_force_center(double body, double force_x, double force_y, double wake)
{
    auto&& __result = box2d_body_apply_force_center(static_cast<double>(body), static_cast<double>(force_x), static_cast<double>(force_y), static_cast<bool>(wake));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_apply_torque(double body, double torque, double wake)
{
    auto&& __result = box2d_body_apply_torque(static_cast<double>(body), static_cast<double>(torque), static_cast<bool>(wake));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_apply_impulse(double body, double impulse_x, double impulse_y, double x, double y, double wake)
{
    auto&& __result = box2d_body_apply_impulse(static_cast<double>(body), static_cast<double>(impulse_x), static_cast<double>(impulse_y), static_cast<double>(x), static_cast<double>(y), static_cast<bool>(wake));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_apply_impulse_center(double body, double impulse_x, double impulse_y, double wake)
{
    auto&& __result = box2d_body_apply_impulse_center(static_cast<double>(body), static_cast<double>(impulse_x), static_cast<double>(impulse_y), static_cast<bool>(wake));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_apply_angular_impulse(double body, double impulse, double wake)
{
    auto&& __result = box2d_body_apply_angular_impulse(static_cast<double>(body), static_cast<double>(impulse), static_cast<bool>(wake));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_clear_forces(double body)
{
    auto&& __result = box2d_body_clear_forces(static_cast<double>(body));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_set_mass(double body, double mass, double center_x, double center_y, double inertia)
{
    auto&& __result = box2d_body_set_mass(static_cast<double>(body), static_cast<double>(mass), static_cast<double>(center_x), static_cast<double>(center_y), static_cast<double>(inertia));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_update_mass(double body)
{
    auto&& __result = box2d_body_update_mass(static_cast<double>(body));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_wake_touching(double body)
{
    auto&& __result = box2d_body_wake_touching(static_cast<double>(body));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_set_name(double body, char* name)
{
    auto&& __result = box2d_body_set_name(static_cast<double>(body), name);
    return static_cast<double>(__result);
}

GMEXPORT char* __EXT_NATIVE__box2d_body_get_name(double body)
{
    static std::string __result;
    __result = box2d_body_get_name(static_cast<double>(body));
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__box2d_body_to_world(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: body, type: Float64
    double body = gm::wire::codec::readValue<double>(__br);

    // field: x, type: Float64
    double x = gm::wire::codec::readValue<double>(__br);

    // field: y, type: Float64
    double y = gm::wire::codec::readValue<double>(__br);

    auto&& __result = box2d_body_to_world(body, x, y);
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct Box2DVec2
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__box2d_body_to_local(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: body, type: Float64
    double body = gm::wire::codec::readValue<double>(__br);

    // field: x, type: Float64
    double x = gm::wire::codec::readValue<double>(__br);

    // field: y, type: Float64
    double y = gm::wire::codec::readValue<double>(__br);

    auto&& __result = box2d_body_to_local(body, x, y);
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct Box2DVec2
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__box2d_body_point_velocity(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: body, type: Float64
    double body = gm::wire::codec::readValue<double>(__br);

    // field: x, type: Float64
    double x = gm::wire::codec::readValue<double>(__br);

    // field: y, type: Float64
    double y = gm::wire::codec::readValue<double>(__br);

    auto&& __result = box2d_body_point_velocity(body, x, y);
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct Box2DVec2
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__box2d_body_get_bounds(double body, char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = box2d_body_get_bounds(static_cast<double>(body));
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct Box2DRect
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__box2d_body_read_shapes(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: body, type: Float64
    double body = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_body_read_shapes(body, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_read_joints(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: body, type: Float64
    double body = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_body_read_joints(body, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_body_read_contacts(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: body, type: Float64
    double body = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_body_read_contacts(body, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_def_create(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: def, type: struct Box2DShapeDef
    gm_structs::Box2DShapeDef def = gm::wire::codec::readValue<gm_structs::Box2DShapeDef>(__br);

    auto&& __result = box2d_shape_def_create(def);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_def_destroy(double definition)
{
    auto&& __result = box2d_shape_def_destroy(static_cast<std::int32_t>(definition));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_create_circle(double body, double definition, double x, double y, double radius)
{
    auto&& __result = box2d_shape_create_circle(static_cast<double>(body), static_cast<std::int32_t>(definition), static_cast<double>(x), static_cast<double>(y), static_cast<double>(radius));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_create_capsule(double body, double definition, double x1, double y1, double x2, double y2, double radius)
{
    auto&& __result = box2d_shape_create_capsule(static_cast<double>(body), static_cast<std::int32_t>(definition), static_cast<double>(x1), static_cast<double>(y1), static_cast<double>(x2), static_cast<double>(y2), static_cast<double>(radius));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_create_box(double body, double definition, double width, double height, double x, double y, double angle, double radius)
{
    auto&& __result = box2d_shape_create_box(static_cast<double>(body), static_cast<std::int32_t>(definition), static_cast<double>(width), static_cast<double>(height), static_cast<double>(x), static_cast<double>(y), static_cast<double>(angle), static_cast<double>(radius));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_create_polygon(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: body, type: Float64
    double body = gm::wire::codec::readValue<double>(__br);

    // field: definition, type: Int32
    std::int32_t definition = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: points, type: Buffer
    gm::wire::GMBuffer points = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: count, type: Int32
    std::int32_t count = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: radius, type: Float64
    double radius = gm::wire::codec::readValue<double>(__br);

    auto&& __result = box2d_shape_create_polygon(body, definition, points, offset, count, radius);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_create_segment(double body, double definition, double x1, double y1, double x2, double y2)
{
    auto&& __result = box2d_shape_create_segment(static_cast<double>(body), static_cast<std::int32_t>(definition), static_cast<double>(x1), static_cast<double>(y1), static_cast<double>(x2), static_cast<double>(y2));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_create_chain_segment(double body, double definition, double ghost_x1, double ghost_y1, double x1, double y1, double x2, double y2, double ghost_x2, double ghost_y2)
{
    auto&& __result = box2d_shape_create_chain_segment(static_cast<double>(body), static_cast<std::int32_t>(definition), static_cast<double>(ghost_x1), static_cast<double>(ghost_y1), static_cast<double>(x1), static_cast<double>(y1), static_cast<double>(x2), static_cast<double>(y2), static_cast<double>(ghost_x2), static_cast<double>(ghost_y2));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_destroy(double shape, double update_mass)
{
    auto&& __result = box2d_shape_destroy(static_cast<double>(shape), static_cast<bool>(update_mass));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_get(double shape, double param)
{
    auto&& __result = box2d_shape_get(static_cast<double>(shape), static_cast<std::int32_t>(param));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_set(double shape, double param, double value)
{
    auto&& __result = box2d_shape_set(static_cast<double>(shape), static_cast<std::int32_t>(param), static_cast<double>(value));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_set_filter(double shape, double category, double mask, double group)
{
    auto&& __result = box2d_shape_set_filter(static_cast<double>(shape), static_cast<double>(category), static_cast<double>(mask), static_cast<std::int32_t>(group));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_set_one_way(double shape, double normal_x, double normal_y)
{
    auto&& __result = box2d_shape_set_one_way(static_cast<double>(shape), static_cast<double>(normal_x), static_cast<double>(normal_y));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_set_circle(double shape, double x, double y, double radius)
{
    auto&& __result = box2d_shape_set_circle(static_cast<double>(shape), static_cast<double>(x), static_cast<double>(y), static_cast<double>(radius));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_set_capsule(double shape, double x1, double y1, double x2, double y2, double radius)
{
    auto&& __result = box2d_shape_set_capsule(static_cast<double>(shape), static_cast<double>(x1), static_cast<double>(y1), static_cast<double>(x2), static_cast<double>(y2), static_cast<double>(radius));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_set_box(double shape, double width, double height, double x, double y, double angle, double radius)
{
    auto&& __result = box2d_shape_set_box(static_cast<double>(shape), static_cast<double>(width), static_cast<double>(height), static_cast<double>(x), static_cast<double>(y), static_cast<double>(angle), static_cast<double>(radius));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_set_polygon(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: shape, type: Float64
    double shape = gm::wire::codec::readValue<double>(__br);

    // field: points, type: Buffer
    gm::wire::GMBuffer points = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: count, type: Int32
    std::int32_t count = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: radius, type: Float64
    double radius = gm::wire::codec::readValue<double>(__br);

    auto&& __result = box2d_shape_set_polygon(shape, points, offset, count, radius);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_set_segment(double shape, double x1, double y1, double x2, double y2)
{
    auto&& __result = box2d_shape_set_segment(static_cast<double>(shape), static_cast<double>(x1), static_cast<double>(y1), static_cast<double>(x2), static_cast<double>(y2));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_read_geometry(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: shape, type: Float64
    double shape = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_shape_read_geometry(shape, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_test_point(double shape, double x, double y)
{
    auto&& __result = box2d_shape_test_point(static_cast<double>(shape), static_cast<double>(x), static_cast<double>(y));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_cast_ray(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: shape, type: Float64
    double shape = gm::wire::codec::readValue<double>(__br);

    // field: x1, type: Float64
    double x1 = gm::wire::codec::readValue<double>(__br);

    // field: y1, type: Float64
    double y1 = gm::wire::codec::readValue<double>(__br);

    // field: x2, type: Float64
    double x2 = gm::wire::codec::readValue<double>(__br);

    // field: y2, type: Float64
    double y2 = gm::wire::codec::readValue<double>(__br);

    auto&& __result = box2d_shape_cast_ray(shape, x1, y1, x2, y2);
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct Box2DHit
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__box2d_shape_closest_point(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: shape, type: Float64
    double shape = gm::wire::codec::readValue<double>(__br);

    // field: x, type: Float64
    double x = gm::wire::codec::readValue<double>(__br);

    // field: y, type: Float64
    double y = gm::wire::codec::readValue<double>(__br);

    auto&& __result = box2d_shape_closest_point(shape, x, y);
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct Box2DVec2
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__box2d_shape_get_bounds(double shape, char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = box2d_shape_get_bounds(static_cast<double>(shape));
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct Box2DRect
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__box2d_shape_apply_wind(double shape, double wind_x, double wind_y, double drag, double lift, double wake)
{
    auto&& __result = box2d_shape_apply_wind(static_cast<double>(shape), static_cast<double>(wind_x), static_cast<double>(wind_y), static_cast<double>(drag), static_cast<double>(lift), static_cast<bool>(wake));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_read_contacts(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: shape, type: Float64
    double shape = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_shape_read_contacts(shape, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_read_overlaps(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: shape, type: Float64
    double shape = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_shape_read_overlaps(shape, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_shape_distance(double shape_a, double shape_b)
{
    auto&& __result = box2d_shape_distance(static_cast<double>(shape_a), static_cast<double>(shape_b));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_contact_read(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: contact, type: Float64
    double contact = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_contact_read(contact, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_chain_create(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: body, type: Float64
    double body = gm::wire::codec::readValue<double>(__br);

    // field: definition, type: Int32
    std::int32_t definition = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: points, type: Buffer
    gm::wire::GMBuffer points = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: count, type: Int32
    std::int32_t count = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: loop, type: Bool
    bool loop = gm::wire::codec::readValue<bool>(__br);

    auto&& __result = box2d_chain_create(body, definition, points, offset, count, loop);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_chain_destroy(double chain)
{
    auto&& __result = box2d_chain_destroy(static_cast<double>(chain));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_chain_count(double chain)
{
    auto&& __result = box2d_chain_count(static_cast<double>(chain));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_chain_read_segments(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: chain, type: Float64
    double chain = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_chain_read_segments(chain, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_chain_set_material(double chain, double segment, double friction, double restitution, double rolling_resistance, double tangent_speed, double material)
{
    auto&& __result = box2d_chain_set_material(static_cast<double>(chain), static_cast<std::int32_t>(segment), static_cast<double>(friction), static_cast<double>(restitution), static_cast<double>(rolling_resistance), static_cast<double>(tangent_speed), static_cast<double>(material));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_joint_create_def(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: def, type: struct Box2DJointDef
    gm_structs::Box2DJointDef def = gm::wire::codec::readValue<gm_structs::Box2DJointDef>(__br);

    auto&& __result = box2d_joint_create_def(def);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_joint_create_distance(double body_a, double body_b, double x1, double y1, double x2, double y2)
{
    auto&& __result = box2d_joint_create_distance(static_cast<double>(body_a), static_cast<double>(body_b), static_cast<double>(x1), static_cast<double>(y1), static_cast<double>(x2), static_cast<double>(y2));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_joint_create_revolute(double body_a, double body_b, double x, double y)
{
    auto&& __result = box2d_joint_create_revolute(static_cast<double>(body_a), static_cast<double>(body_b), static_cast<double>(x), static_cast<double>(y));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_joint_create_prismatic(double body_a, double body_b, double x, double y, double axis)
{
    auto&& __result = box2d_joint_create_prismatic(static_cast<double>(body_a), static_cast<double>(body_b), static_cast<double>(x), static_cast<double>(y), static_cast<double>(axis));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_joint_create_wheel(double body_a, double body_b, double x, double y, double axis)
{
    auto&& __result = box2d_joint_create_wheel(static_cast<double>(body_a), static_cast<double>(body_b), static_cast<double>(x), static_cast<double>(y), static_cast<double>(axis));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_joint_create_weld(double body_a, double body_b, double x, double y)
{
    auto&& __result = box2d_joint_create_weld(static_cast<double>(body_a), static_cast<double>(body_b), static_cast<double>(x), static_cast<double>(y));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_joint_create_motor(double body_a, double body_b)
{
    auto&& __result = box2d_joint_create_motor(static_cast<double>(body_a), static_cast<double>(body_b));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_joint_create_filter(double body_a, double body_b)
{
    auto&& __result = box2d_joint_create_filter(static_cast<double>(body_a), static_cast<double>(body_b));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_joint_destroy(double joint)
{
    auto&& __result = box2d_joint_destroy(static_cast<double>(joint));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_joint_get(double joint, double param)
{
    auto&& __result = box2d_joint_get(static_cast<double>(joint), static_cast<std::int32_t>(param));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_joint_set(double joint, double param, double value)
{
    auto&& __result = box2d_joint_set(static_cast<double>(joint), static_cast<std::int32_t>(param), static_cast<double>(value));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_joint_set_limits(double joint, double lower, double upper)
{
    auto&& __result = box2d_joint_set_limits(static_cast<double>(joint), static_cast<double>(lower), static_cast<double>(upper));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_joint_set_frame_a(double joint, double x, double y, double angle)
{
    auto&& __result = box2d_joint_set_frame_a(static_cast<double>(joint), static_cast<double>(x), static_cast<double>(y), static_cast<double>(angle));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_joint_set_frame_b(double joint, double x, double y, double angle)
{
    auto&& __result = box2d_joint_set_frame_b(static_cast<double>(joint), static_cast<double>(x), static_cast<double>(y), static_cast<double>(angle));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_joint_wake(double joint)
{
    auto&& __result = box2d_joint_wake(static_cast<double>(joint));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_character_create(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: def, type: struct Box2DCharacterDef
    gm_structs::Box2DCharacterDef def = gm::wire::codec::readValue<gm_structs::Box2DCharacterDef>(__br);

    auto&& __result = box2d_character_create(world, def);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_character_destroy(double character)
{
    auto&& __result = box2d_character_destroy(static_cast<double>(character));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_character_update(double character, double seconds, double throttle)
{
    auto&& __result = box2d_character_update(static_cast<double>(character), static_cast<double>(seconds), static_cast<double>(throttle));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_character_jump(double character)
{
    auto&& __result = box2d_character_jump(static_cast<double>(character));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_character_cut_jump(double character, double factor)
{
    auto&& __result = box2d_character_cut_jump(static_cast<double>(character), static_cast<double>(factor));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_character_drop(double character, double seconds)
{
    auto&& __result = box2d_character_drop(static_cast<double>(character), static_cast<double>(seconds));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_character_move(double character, double dx, double dy)
{
    auto&& __result = box2d_character_move(static_cast<double>(character), static_cast<double>(dx), static_cast<double>(dy));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_character_teleport(double character, double x, double y)
{
    auto&& __result = box2d_character_teleport(static_cast<double>(character), static_cast<double>(x), static_cast<double>(y));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_character_get(double character, double param)
{
    auto&& __result = box2d_character_get(static_cast<double>(character), static_cast<std::int32_t>(param));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_character_set(double character, double param, double value)
{
    auto&& __result = box2d_character_set(static_cast<double>(character), static_cast<std::int32_t>(param), static_cast<double>(value));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_cast_mover(double world, double x1, double y1, double x2, double y2, double radius, double dx, double dy, double category, double mask)
{
    auto&& __result = box2d_world_cast_mover(static_cast<double>(world), static_cast<double>(x1), static_cast<double>(y1), static_cast<double>(x2), static_cast<double>(y2), static_cast<double>(radius), static_cast<double>(dx), static_cast<double>(dy), static_cast<double>(category), static_cast<double>(mask));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_world_collide_mover(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: world, type: Float64
    double world = gm::wire::codec::readValue<double>(__br);

    // field: x1, type: Float64
    double x1 = gm::wire::codec::readValue<double>(__br);

    // field: y1, type: Float64
    double y1 = gm::wire::codec::readValue<double>(__br);

    // field: x2, type: Float64
    double x2 = gm::wire::codec::readValue<double>(__br);

    // field: y2, type: Float64
    double y2 = gm::wire::codec::readValue<double>(__br);

    // field: radius, type: Float64
    double radius = gm::wire::codec::readValue<double>(__br);

    // field: category, type: Float64
    double category = gm::wire::codec::readValue<double>(__br);

    // field: mask, type: Float64
    double mask = gm::wire::codec::readValue<double>(__br);

    // field: buffer, type: Buffer
    gm::wire::GMBuffer buffer = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_world_collide_mover(world, x1, y1, x2, y2, radius, category, mask, buffer, offset);
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__box2d_solve_planes(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: dx, type: Float64
    double dx = gm::wire::codec::readValue<double>(__br);

    // field: dy, type: Float64
    double dy = gm::wire::codec::readValue<double>(__br);

    // field: planes, type: Buffer
    gm::wire::GMBuffer planes = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: count, type: Int32
    std::int32_t count = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_solve_planes(dx, dy, planes, offset, count);
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct Box2DVec2
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__box2d_clip_vector(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: x, type: Float64
    double x = gm::wire::codec::readValue<double>(__br);

    // field: y, type: Float64
    double y = gm::wire::codec::readValue<double>(__br);

    // field: planes, type: Buffer
    gm::wire::GMBuffer planes = __buffer_queue.front();
    __buffer_queue.pop();

    // field: offset, type: Int32
    std::int32_t offset = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: count, type: Int32
    std::int32_t count = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = box2d_clip_vector(x, y, planes, offset, count);
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct Box2DVec2
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

