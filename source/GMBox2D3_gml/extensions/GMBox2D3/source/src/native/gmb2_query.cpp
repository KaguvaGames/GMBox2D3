// Rays, shape casts and overlap queries. Casts pass through sensors, overlap queries find them
#include "gmb2_common.h"

#include <algorithm>

using namespace gmb2;

namespace gmb2
{

struct Hit
{
    b2ShapeId shape;
    b2Vec2 point, normal;
    float fraction;
};
static std::vector<Hit> s_hits;

static float castAll(b2ShapeId id, b2Pos point, b2Vec2 normal, float fraction, void*)
{
    if (!b2Shape_IsSensor(id)) s_hits.push_back({id, point, normal, fraction});
    return 1.0f;
}

struct Closest
{
    Hit hit;
    bool any;
};

static float castClosest(b2ShapeId id, b2Pos point, b2Vec2 normal, float fraction, void* context)
{
    if (b2Shape_IsSensor(id)) return -1.0f;
    Closest& c = *(Closest*)context;
    c.hit = {id, point, normal, fraction};
    c.any = true;
    return fraction;
}

static HitRecord hitRecord(World& w, const Hit& h)
{
    return {pack(h.shape), (float)w.out(h.point.x), (float)w.out(h.point.y), h.normal.x, h.normal.y, h.fraction, userOfShape(w, h.shape)};
}

static int writeHits(World& w, const GMBuffer& buffer, int offset, const char* who)
{
    Records out(buffer, offset, sizeof(HitRecord));
    if (out.bad()) { fail(InvalidArgument, who, "offset is outside the buffer"); return 0; }
    // nearest first, and the same order on every platform
    std::sort(s_hits.begin(), s_hits.end(), [](const Hit& a, const Hit& b) {
        return a.fraction != b.fraction ? a.fraction < b.fraction : a.shape.index1 < b.shape.index1;
    });
    for (const Hit& h : s_hits) if (!out.push(hitRecord(w, h))) break;
    return out.finish(who);
}

static std::vector<b2ShapeId> s_found;

static bool overlap(b2ShapeId id, void*)
{
    s_found.push_back(id);
    return true;
}

static int writeFound(World& w, const GMBuffer& buffer, int offset, const char* who)
{
    Records out(buffer, offset, sizeof(OverlapRecord));
    if (out.bad()) { fail(InvalidArgument, who, "offset is outside the buffer"); return 0; }
    std::sort(s_found.begin(), s_found.end(), [](b2ShapeId a, b2ShapeId b) { return a.index1 < b.index1; });
    for (const b2ShapeId id : s_found) if (!out.push(OverlapRecord{pack(id), userOfShape(w, id), 0})) break;
    return out.finish(who);
}

// A query shape: points around an origin, which keeps them precise far from (0, 0)
struct Probe
{
    b2Vec2 origin = {0, 0};
    b2ShapeProxy proxy = {};
    bool good = false;

    void set(const b2Vec2* points, int count, float radius)
    {
        origin = points[0];
        b2Vec2 local[B2_MAX_POLYGON_VERTICES];
        for (int i = 0; i < count; ++i) local[i] = b2Sub(points[i], origin);
        proxy = b2MakeProxy(local, count, radius);
        good = true;
    }
};

static bool goodRadius(double radius, const char* who)
{
    if (allFinite(radius) && radius >= 0) return true;
    fail(InvalidArgument, who, "radius is %g (0 or more needed)", radius);
    return false;
}

static Probe capsuleProbe(const World& w, double x1, double y1, double x2, double y2, double radius, const char* who)
{
    Probe p;
    if (!allFinite(x1, y1, x2, y2)) { fail(InvalidArgument, who, "a value is not a finite number"); return p; }
    if (!goodRadius(radius, who)) return p;
    const b2Vec2 points[2] = {w.in(x1, y1), w.in(x2, y2)};
    p.set(points, x1 == x2 && y1 == y2 ? 1 : 2, w.in(radius));
    return p;
}

static Probe boxProbe(const World& w, double x, double y, double width, double height, double angle, const char* who)
{
    Probe p;
    if (!allFinite(x, y, width, height, angle) || width <= 0 || height <= 0) { fail(InvalidArgument, who, "the size is %g x %g (more than 0 needed)", width, height); return p; }
    const b2Polygon box = b2MakeOffsetBox(w.in(width * 0.5), w.in(height * 0.5), w.in(x, y), rotIn(angle));
    p.set(box.vertices, 4, 0);
    return p;
}

static Probe polygonProbe(const World& w, const GMBuffer& b, int offset, int count, double radius, const char* who)
{
    Probe p;
    static std::vector<b2Vec2> points;
    if (!goodRadius(radius, who) || !readPoints(w, b, offset, count, B2_MAX_POLYGON_VERTICES, points, who)) return p;
    p.set(points.data(), count, w.in(radius));
    return p;
}

static int castProbe(World& w, const Probe& p, double dx, double dy, double category, double mask, const GMBuffer& buffer, int offset, const char* who)
{
    if (!p.good) return 0;
    if (!allFinite(dx, dy, category, mask)) { fail(InvalidArgument, who, "a value is not a finite number"); return 0; }
    s_hits.clear();
    b2World_CastShape(w.id, p.origin, &p.proxy, w.in(dx, dy), filterIn(category, mask), castAll, nullptr);
    return writeHits(w, buffer, offset, who);
}

static int overlapProbe(World& w, const Probe& p, double category, double mask, const GMBuffer& buffer, int offset, const char* who)
{
    if (!p.good) return 0;
    if (!allFinite(category, mask)) { fail(InvalidArgument, who, "a value is not a finite number"); return 0; }
    s_found.clear();
    b2World_OverlapShape(w.id, p.origin, &p.proxy, filterIn(category, mask), overlap, nullptr);
    return writeFound(w, buffer, offset, who);
}

} // namespace gmb2

#define GMB2_WORLD_0(world)                                                                                            \
    World* w = getWorld(world);                                                                                        \
    if (w == nullptr) return {}

gm_structs::Box2DHit box2d_world_cast_ray(double world, double x1, double y1, double x2, double y2, double category, double mask)
{
    GMB2_WORLD_0(world);
    GMB2_FINITE_0(x1, y1, x2, y2, category, mask);
    Closest c = {};
    const b2Vec2 from = w->in(x1, y1);
    b2World_CastRay(w->id, from, b2Sub(w->in(x2, y2), from), filterIn(category, mask), castClosest, &c);
    if (!c.any) return {};
    return {true, pack(c.hit.shape), pack(b2Shape_GetBody(c.hit.shape)), userOfShape(*w, c.hit.shape), w->out(c.hit.point.x), w->out(c.hit.point.y),
            (double)c.hit.normal.x, (double)c.hit.normal.y, (double)c.hit.fraction};
}

std::int32_t box2d_world_cast_ray_all(double world, double x1, double y1, double x2, double y2, double category, double mask, GMBuffer buffer,
                                      std::int32_t offset)
{
    GMB2_WORLD_0(world);
    GMB2_FINITE_0(x1, y1, x2, y2, category, mask);
    s_hits.clear();
    const b2Vec2 from = w->in(x1, y1);
    b2World_CastRay(w->id, from, b2Sub(w->in(x2, y2), from), filterIn(category, mask), castAll, nullptr);
    return writeHits(*w, buffer, offset, __func__);
}

std::int32_t box2d_world_cast_rays(double world, GMBuffer rays, std::int32_t rays_offset, std::int32_t count, double category, double mask,
                                   GMBuffer buffer, std::int32_t offset)
{
    GMB2_WORLD_0(world);
    GMB2_FINITE_0(category, mask);
    if (count < 0 || rays_offset < 0 || rays.data() == nullptr || (std::uint64_t)rays_offset + (std::uint64_t)count * 16 > rays.length())
    {
        fail(InvalidArgument, __func__, "the rays buffer is too small for %d rays at offset %d", count, rays_offset);
        return 0;
    }
    GMB2_RECORDS(out, buffer, offset, sizeof(HitRecord));
    const b2QueryFilter filter = filterIn(category, mask);
    const std::uint8_t* p = (const std::uint8_t*)rays.data() + rays_offset;
    reading(p, (std::size_t)count * 16);
    int hits = 0;
    for (int i = 0; i < count; ++i)
    {
        float v[4];
        std::memcpy(v, p + (std::size_t)i * 16, 16);
        HitRecord r = {};
        r.user = kNoone;
        r.fraction = 1;
        if (allFinite(v[0], v[1], v[2], v[3]))
        {
            Closest c = {};
            const b2Vec2 from = w->in((double)v[0], (double)v[1]);
            b2World_CastRay(w->id, from, b2Sub(w->in((double)v[2], (double)v[3]), from), filter, castClosest, &c);
            if (c.any) { r = hitRecord(*w, c.hit); ++hits; }
        }
        if (!out.push(r)) break;
    }
    out.finish(__func__);
    return hits;
}

std::int32_t box2d_world_cast_circle(double world, double x, double y, double radius, double dx, double dy, double category, double mask,
                                     GMBuffer buffer, std::int32_t offset)
{
    GMB2_WORLD_0(world);
    return castProbe(*w, capsuleProbe(*w, x, y, x, y, radius, __func__), dx, dy, category, mask, buffer, offset, __func__);
}

std::int32_t box2d_world_cast_capsule(double world, double x1, double y1, double x2, double y2, double radius, double dx, double dy, double category,
                                      double mask, GMBuffer buffer, std::int32_t offset)
{
    GMB2_WORLD_0(world);
    return castProbe(*w, capsuleProbe(*w, x1, y1, x2, y2, radius, __func__), dx, dy, category, mask, buffer, offset, __func__);
}

std::int32_t box2d_world_cast_box(double world, double x, double y, double width, double height, double angle, double dx, double dy, double category,
                                  double mask, GMBuffer buffer, std::int32_t offset)
{
    GMB2_WORLD_0(world);
    return castProbe(*w, boxProbe(*w, x, y, width, height, angle, __func__), dx, dy, category, mask, buffer, offset, __func__);
}

std::int32_t box2d_world_cast_polygon(double world, GMBuffer points, std::int32_t points_offset, std::int32_t count, double radius, double dx,
                                      double dy, double category, double mask, GMBuffer buffer, std::int32_t offset)
{
    GMB2_WORLD_0(world);
    return castProbe(*w, polygonProbe(*w, points, points_offset, count, radius, __func__), dx, dy, category, mask, buffer, offset, __func__);
}

std::int32_t box2d_world_overlap_point(double world, double x, double y, double category, double mask, GMBuffer buffer, std::int32_t offset)
{
    GMB2_WORLD_0(world);
    GMB2_FINITE_0(x, y, category, mask);
    s_found.clear();
    const b2Vec2 p = w->in(x, y);
    b2World_OverlapAABB(w->id, p, {{0, 0}, {0, 0}}, filterIn(category, mask), overlap, nullptr);
    // the boxes are only candidates
    s_found.erase(std::remove_if(s_found.begin(), s_found.end(), [p](b2ShapeId id) { return !b2Shape_TestPoint(id, p); }), s_found.end());
    return writeFound(*w, buffer, offset, __func__);
}

std::int32_t box2d_world_overlap_rect(double world, double x1, double y1, double x2, double y2, double category, double mask, GMBuffer buffer,
                                      std::int32_t offset)
{
    GMB2_WORLD_0(world);
    GMB2_FINITE_0(x1, y1, x2, y2, category, mask);
    s_found.clear();
    const b2Vec2 a = w->in(x1, y1), b = w->in(x2, y2);
    b2World_OverlapAABB(w->id, {0, 0}, {b2Min(a, b), b2Max(a, b)}, filterIn(category, mask), overlap, nullptr);
    return writeFound(*w, buffer, offset, __func__);
}

std::int32_t box2d_world_overlap_circle(double world, double x, double y, double radius, double category, double mask, GMBuffer buffer,
                                        std::int32_t offset)
{
    GMB2_WORLD_0(world);
    return overlapProbe(*w, capsuleProbe(*w, x, y, x, y, radius, __func__), category, mask, buffer, offset, __func__);
}

std::int32_t box2d_world_overlap_capsule(double world, double x1, double y1, double x2, double y2, double radius, double category, double mask,
                                         GMBuffer buffer, std::int32_t offset)
{
    GMB2_WORLD_0(world);
    return overlapProbe(*w, capsuleProbe(*w, x1, y1, x2, y2, radius, __func__), category, mask, buffer, offset, __func__);
}

std::int32_t box2d_world_overlap_box(double world, double x, double y, double width, double height, double angle, double category, double mask,
                                     GMBuffer buffer, std::int32_t offset)
{
    GMB2_WORLD_0(world);
    return overlapProbe(*w, boxProbe(*w, x, y, width, height, angle, __func__), category, mask, buffer, offset, __func__);
}

std::int32_t box2d_world_overlap_polygon(double world, GMBuffer points, std::int32_t points_offset, std::int32_t count, double radius,
                                         double category, double mask, GMBuffer buffer, std::int32_t offset)
{
    GMB2_WORLD_0(world);
    return overlapProbe(*w, polygonProbe(*w, points, points_offset, count, radius, __func__), category, mask, buffer, offset, __func__);
}
