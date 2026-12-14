// Debug drawing as two vertex lists, and textured quads for a whole world in one vertex_submit
#include "gmb2_common.h"

using namespace gmb2;

namespace gmb2
{

static std::vector<Vertex> s_triangles, s_lines;
static World* s_world = nullptr; // only during box2d_world_debug_build

void clearDebugDraw()
{
    s_triangles.clear();
    s_triangles.shrink_to_fit();
    s_lines.clear();
    s_lines.shrink_to_fit();
}

// alpha 0 - 255, rgb as 0xRRGGBB. GameMaker's vertex colours are the bytes R G B A
static std::uint32_t argb(std::uint32_t rgb, std::uint32_t alpha) { return swapRB(rgb) | alpha << 24; }
static Vertex vertex(b2Vec2 p, std::uint32_t c) { return {(float)s_world->out(p.x), (float)s_world->out(p.y), c}; }

static void line(b2Vec2 a, b2Vec2 b, std::uint32_t c)
{
    s_lines.push_back(vertex(a, c));
    s_lines.push_back(vertex(b, c));
}

static void outline(const b2Vec2* p, int n, std::uint32_t c)
{
    for (int i = 0; i < n; ++i) line(p[i], p[(i + 1) % n], c);
}

static void fan(const b2Vec2* p, int n, std::uint32_t c)
{
    for (int i = 2; i < n; ++i)
    {
        s_triangles.push_back(vertex(p[0], c));
        s_triangles.push_back(vertex(p[i - 1], c));
        s_triangles.push_back(vertex(p[i], c));
    }
}

// The outline of a convex shape grown by a radius: an arc around every corner. n = 1 circle, 2 capsule
static int rounded(const b2Vec2* p, int n, float radius, b2Vec2* out)
{
    constexpr int kArc = 16; // per full turn
    static b2Vec2 turn[kArc];
    static bool ready = false;
    if (!ready)
    {
        for (int i = 0; i < kArc; ++i)
        {
            const b2Rot q = rotIn(-360.0 * i / kArc);
            turn[i] = {q.c, q.s};
        }
        ready = true;
    }
    if (radius <= 0.0f)
    {
        for (int i = 0; i < n; ++i) out[i] = p[i];
        return n;
    }
    // Walk the directions once around; each one belongs to the corner that is farthest that way
    int count = 0, last = -1;
    for (int i = 0; i < kArc; ++i)
    {
        int best = 0;
        for (int k = 1; k < n; ++k) if (b2Dot(p[k], turn[i]) > b2Dot(p[best], turn[i]) + 1.0e-6f) best = k;
        if (last >= 0 && best != last && count < 40) out[count++] = b2MulAdd(p[best], radius, turn[(i + kArc - 1) % kArc]);
        out[count++] = b2MulAdd(p[best], radius, turn[i]);
        last = best;
    }
    return count;
}

static void shapeBody(b2Transform t, const b2Vec2* local, int n, float radius, std::uint32_t rgb, bool fill)
{
    b2Vec2 p[B2_MAX_POLYGON_VERTICES], edge[48];
    for (int i = 0; i < n; ++i) p[i] = b2TransformPoint(t, local[i]);
    const int count = rounded(p, n, radius, edge);
    if (fill) fan(edge, count, argb(rgb, 110));
    outline(edge, count, argb(rgb, 255));
}

static std::uint32_t shapeColor(b2ShapeId id, b2BodyId body)
{
    const std::uint32_t custom = b2Shape_GetSurfaceMaterial(id).customColor;
    if (custom != 0) return custom & 0xFFFFFF;
    if (b2Shape_IsSensor(id)) return 0xF5DEB3;
    if (!b2Body_IsEnabled(body)) return 0x708090;
    const b2BodyType type = b2Body_GetType(body);
    if (type == b2_staticBody) return 0x98FB98;
    if (type == b2_kinematicBody) return 0x4169E1;
    if (!b2Body_IsAwake(body)) return 0x8A93A6;
    return b2Body_IsBullet(body) ? 0x40E0D0 : 0xFFC0CB;
}

struct DrawContext
{
    int flags;
};

static bool drawShape(b2ShapeId id, void* context)
{
    const int flags = ((DrawContext*)context)->flags;
    const b2BodyId body = b2Shape_GetBody(id);
    const b2Transform t = flags & 4096 ? renderTransform(*s_world, bodyX(*s_world, body)) : b2Body_GetTransform(body);
    const std::uint32_t rgb = shapeColor(id, body);
    const bool fill = (flags & 1) != 0;
    switch (b2Shape_GetType(id))
    {
    case b2_circleShape:
    {
        const b2Circle c = b2Shape_GetCircle(id);
        shapeBody(t, &c.center, 1, c.radius, rgb, fill);
        line(b2TransformPoint(t, c.center), b2TransformPoint(t, {c.center.x + c.radius, c.center.y}), argb(rgb, 255));
        break;
    }
    case b2_capsuleShape:
    {
        const b2Capsule c = b2Shape_GetCapsule(id);
        const b2Vec2 p[2] = {c.center1, c.center2};
        shapeBody(t, p, 2, c.radius, rgb, fill);
        break;
    }
    case b2_polygonShape:
    {
        const b2Polygon p = b2Shape_GetPolygon(id);
        shapeBody(t, p.vertices, p.count, p.radius, rgb, fill);
        break;
    }
    case b2_segmentShape:
    {
        const b2Segment s = b2Shape_GetSegment(id);
        line(b2TransformPoint(t, s.point1), b2TransformPoint(t, s.point2), argb(rgb, 255));
        break;
    }
    case b2_chainSegmentShape:
    {
        const b2Segment s = b2Shape_GetChainSegment(id).segment;
        line(b2TransformPoint(t, s.point1), b2TransformPoint(t, s.point2), argb(rgb, 255));
        break;
    }
    default: break;
    }
    return true;
}

// Box2D's own drawing: everything but the shapes
static void cbPolygon(b2WorldTransform t, const b2Vec2* v, int n, b2HexColor c, void*)
{
    for (int i = 0; i < n; ++i) line(b2TransformPoint(t, v[i]), b2TransformPoint(t, v[(i + 1) % n]), argb((std::uint32_t)c, 255));
}
static void cbSolidPolygon(b2WorldTransform t, const b2Vec2* v, int n, float radius, b2HexColor c, void*)
{
    shapeBody(t, v, n < B2_MAX_POLYGON_VERTICES ? n : B2_MAX_POLYGON_VERTICES, radius, (std::uint32_t)c, true);
}
static void cbCircle(b2Pos p, float radius, b2HexColor c, void*) { shapeBody(b2Transform_identity, &p, 1, radius, (std::uint32_t)c, false); }
static void cbSolidCircle(b2WorldTransform t, b2Vec2 center, float radius, b2HexColor c, void*) { shapeBody(t, &center, 1, radius, (std::uint32_t)c, true); }
static void cbCapsule(b2Pos a, b2Pos b, float radius, b2HexColor c, void*)
{
    const b2Vec2 p[2] = {a, b};
    shapeBody(b2Transform_identity, p, 2, radius, (std::uint32_t)c, true);
}
static void cbLine(b2Pos a, b2Pos b, b2HexColor c, void*) { line(a, b, argb((std::uint32_t)c, 255)); }
static void cbTransform(b2WorldTransform t, void*)
{
    line(t.p, b2MulAdd(t.p, 0.2f, b2Rot_GetXAxis(t.q)), argb(0xFF0000, 255));
    line(t.p, b2MulAdd(t.p, 0.2f, b2Rot_GetYAxis(t.q)), argb(0x00FF00, 255));
}
static void cbPoint(b2Pos p, float size, b2HexColor c, void*)
{
    const float h = s_world->in((double)size * 0.5); // Box2D gives the size in pixels
    const b2Vec2 q[4] = {{p.x - h, p.y - h}, {p.x + h, p.y - h}, {p.x + h, p.y + h}, {p.x - h, p.y + h}};
    fan(q, 4, argb((std::uint32_t)c, 255));
}
static void cbString(b2Pos, const char*, b2HexColor, void*) {}
static void cbBounds(b2AABB a, b2HexColor c, void*)
{
    const b2Vec2 q[4] = {a.lowerBound, {a.upperBound.x, a.lowerBound.y}, a.upperBound, {a.lowerBound.x, a.upperBound.y}};
    outline(q, 4, argb((std::uint32_t)c, 255));
}

static void drawCharacters(const World& w, bool interpolated)
{
    for (const Character& c : w.characters)
    {
        if (!c.alive) continue;
        const b2Vec2 pos = interpolated && w.interp ? b2Lerp(c.prev, c.pos, (float)w.alpha()) : c.pos;
        const float half = b2MaxFloat(0.5f * (c.height - 2 * c.radius), 0.0f);
        const b2Vec2 p[2] = {{0, -half}, {0, half}};
        const std::uint32_t rgb = c.onGround ? 0xFFA500 : 0x7FFFD4;
        shapeBody({pos, b2Rot_identity}, p, half > 0 ? 2 : 1, c.radius, rgb, true);
        const b2Vec2 foot = {pos.x, pos.y + half};
        line(foot, {foot.x, foot.y + c.rayLength * c.rayFraction}, argb(0xD3D3D3, 255));
        line(pos, b2MulAdd(pos, 0.1f, c.vel), argb(0xFFFF00, 255));
    }
}

static int readVertices(const std::vector<Vertex>& v, const GMBuffer& buffer, int offset, int group, const char* who)
{
    Records out(buffer, offset, sizeof(Vertex));
    if (out.bad()) { fail(InvalidArgument, who, "offset is outside the buffer"); return 0; }
    // only whole triangles / lines
    const std::size_t room = (std::size_t)(out.capacity() - out.capacity() % group);
    const std::size_t n = v.size() < room ? v.size() : room;
    if (n > 0) std::memcpy((std::uint8_t*)buffer.data() + offset, v.data(), n * sizeof(Vertex));
    written((std::uint8_t*)buffer.data() + offset, n * sizeof(Vertex));
    if (n < v.size()) fail(BufferTooSmall, who, "%d vertices of 12 bytes are needed", (int)v.size());
    else ok();
    return (int)n;
}

} // namespace gmb2

std::int32_t box2d_world_debug_build(double world, std::int32_t flags, double x1, double y1, double x2, double y2)
{
    s_triangles.clear();
    s_lines.clear();
    World* w = getWorld(world);
    if (w == nullptr) return 0;
    GMB2_FINITE_0(x1, y1, x2, y2);
    const b2Vec2 a = w->in(x1, y1), b = w->in(x2, y2);
    const b2AABB view = {b2Min(a, b), b2Max(a, b)};
    s_world = w;
    if (flags & 3)
    {
        DrawContext context = {flags};
        b2World_OverlapAABB(w->id, {0, 0}, view, {UINT64_MAX, UINT64_MAX}, drawShape, &context);
    }
    if (flags & (4 | 8 | 16 | 32 | 64 | 128 | 256 | 512 | 1024))
    {
        b2DebugDraw d = b2DefaultDebugDraw();
        d.DrawPolygonFcn = cbPolygon;
        d.DrawSolidPolygonFcn = cbSolidPolygon;
        d.DrawCircleFcn = cbCircle;
        d.DrawSolidCircleFcn = cbSolidCircle;
        d.DrawSolidCapsuleFcn = cbCapsule;
        d.DrawLineFcn = cbLine;
        d.DrawTransformFcn = cbTransform;
        d.DrawPointFcn = cbPoint;
        d.DrawStringFcn = cbString;
        d.DrawBoundsFcn = cbBounds;
        d.drawingBounds = view;
        d.drawShapes = false;
        d.drawJoints = (flags & 4) != 0;
        d.drawJointExtras = (flags & 8) != 0;
        d.drawBounds = (flags & 16) != 0;
        d.drawMass = (flags & 32) != 0;
        d.drawContacts = (flags & 64) != 0;
        d.drawContactNormals = (flags & 128) != 0;
        d.drawContactForces = (flags & 256) != 0;
        d.drawFrictionForces = (flags & 512) != 0;
        d.drawIslands = (flags & 1024) != 0;
        b2World_Draw(w->id, &d);
    }
    if (flags & 2048) drawCharacters(*w, (flags & 4096) != 0);
    s_world = nullptr;
    ok();
    return (int)s_triangles.size();
}

std::int32_t box2d_debug_count_lines()
{
    ok();
    return (int)s_lines.size();
}

std::int32_t box2d_debug_read_triangles(GMBuffer buffer, std::int32_t offset) { return readVertices(s_triangles, buffer, offset, 3, __func__); }
std::int32_t box2d_debug_read_lines(GMBuffer buffer, std::int32_t offset) { return readVertices(s_lines, buffer, offset, 2, __func__); }

// ---------------------------------------------------------------------------------------------------------------------
// Quads
// ---------------------------------------------------------------------------------------------------------------------

std::int32_t box2d_body_set_quad(double body, double width, double height, double origin_x, double origin_y, double u1, double v1, double u2,
                                 double v2, double color, double alpha)
{
    b2BodyId id;
    World* w = getBody(body, id);
    if (w == nullptr) return lastErrorCode();
    GMB2_FINITE(width, height, origin_x, origin_y, u1, v1, u2, v2, color, alpha);
    Quad& q = bodyX(*w, id).quad;
    w->quads += q.on ? 0 : 1;
    const std::uint32_t a = (std::uint32_t)(b2ClampFloat((float)alpha, 0, 1) * 255.0f + 0.5f);
    q = {(float)width, (float)height, (float)origin_x, (float)origin_y, (float)u1, (float)v1, (float)u2, (float)v2,
         ((std::uint32_t)(color < 0 ? 0xFFFFFF : color) & 0xFFFFFF) | a << 24, 1};
    return Ok;
}

std::int32_t box2d_body_clear_quad(double body)
{
    b2BodyId id;
    World* w = getBody(body, id);
    if (w == nullptr) return lastErrorCode();
    Quad& q = bodyX(*w, id).quad;
    if (q.on) w->quads -= 1;
    q.on = 0;
    return Ok;
}

std::int32_t box2d_world_count_quads(double world)
{
    World* w = getWorld(world);
    return w == nullptr ? 0 : w->quads;
}

std::int32_t box2d_world_read_quads(double world, GMBuffer buffer, std::int32_t offset, double depth, double x1, double y1, double x2, double y2)
{
    World* w = getWorld(world);
    if (w == nullptr) return 0;
    GMB2_FINITE_0(depth, x1, y1, x2, y2);
    struct Corner
    {
        float x, y, z;
        std::uint32_t color;
        float u, v;
    };
    struct Six
    {
        Corner c[6];
    };
    static_assert(sizeof(Six) == 144, "a quad is 6 vertices of 24 bytes");
    GMB2_RECORDS(out, buffer, offset, sizeof(Six));
    const float left = (float)(x1 < x2 ? x1 : x2), right = (float)(x1 < x2 ? x2 : x1);
    const float top = (float)(y1 < y2 ? y1 : y2), bottom = (float)(y1 < y2 ? y2 : y1);
    int seen = 0;
    for (std::size_t i = 0; i < w->bodies.size() && seen < w->quads; ++i)
    {
        const BodyX& b = w->bodies[i];
        if (!b.quad.on || b.dead || b.gen < 0) continue;
        ++seen;
        const Quad& q = b.quad;
        const b2Transform t = renderTransform(*w, b);
        const float px = (float)w->out(t.p.x), py = (float)w->out(t.p.y);
        const float reach = b2AbsFloat(q.w) + b2AbsFloat(q.h) + b2AbsFloat(q.ox) + b2AbsFloat(q.oy);
        if (px + reach < left || px - reach > right || py + reach < top || py - reach > bottom) continue;
        const float l = -q.ox, r = q.w - q.ox, u = -q.oy, d = q.h - q.oy;
        const auto corner = [&](float x, float y, float tu, float tv) {
            return Corner{px + t.q.c * x - t.q.s * y, py + t.q.s * x + t.q.c * y, (float)depth, q.color, tu, tv};
        };
        const Corner a = corner(l, u, q.u1, q.v1), e = corner(r, u, q.u2, q.v1), f = corner(r, d, q.u2, q.v2), g = corner(l, d, q.u1, q.v2);
        if (!out.push(Six{{a, e, f, a, f, g}})) break;
    }
    return out.finish(__func__) * 6;
}
