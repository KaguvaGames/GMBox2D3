// GMBox2D3: shared state and helpers. Everything outside this folder's functions is in pixels, GameMaker degrees and
// y down; everything inside Box2D is in metres and radians. Box2D has no up vector, so y is not flipped: only the sign of
// angles changes (a positive Box2D angle turns clockwise on a screen with y down).
#pragma once

#include "GMBox2D3_native.h"

#include "box2d/box2d.h"
#include "box2d/math_functions.h"

#include <cfloat>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <memory>
#include <string>
#include <vector>

extern "C" {
#include "gmb2_internal.h"
}

namespace gmb2
{

using gm::wire::GMBuffer;

constexpr int kNoone = -4; // GameMaker's noone: the default user value
constexpr double kRadToDeg = 57.295779513082320876798154814105;
constexpr double kDegToRad = 0.01745329251994329576923690768489;

enum Err { Ok = 0, InvalidHandle = -1, InvalidArgument = -2, BufferTooSmall = -3, InvalidData = -4, NotSupported = -5, LimitReached = -6 };
enum Kind { KNone = 0, KWorld, KBody, KShape, KJoint, KChain, KContact, KCharacter };

// ---------------------------------------------------------------------------------------------------------------------
// Per world state
// ---------------------------------------------------------------------------------------------------------------------

struct Quad
{
    float w, h, ox, oy, u1, v1, u2, v2;
    std::uint32_t color;
    std::int32_t on;
};

// What we keep about a body next to Box2D, by body index. Plain data: snapshots store it as it is
struct BodyX
{
    std::int32_t gen;   // generation of the body this belongs to, -1 = none
    std::int32_t user;
    b2Transform prev;   // transform before the last step, for interpolation
    b2Transform cur;
    std::uint8_t inList;  // in World::moving
    std::uint8_t moved;   // by the last step
    std::uint8_t settled; // stopped: reported once more, then dropped from the list
    std::uint8_t dead;    // destroyed (user stays readable for end events)
    Quad quad;
};

struct ShapeX
{
    std::int32_t gen;
    std::int32_t user;
    std::int32_t body, bodyGen; // its body (BodyX outlives it, so end events still know the user value)
    b2Vec2 oneWay;      // in the body's frame; zero = off
};

struct JointX
{
    std::int32_t gen;
    std::int32_t user;
};

struct Character
{
    std::int32_t gen;
    std::int32_t alive;
    b2Vec2 pos, prev, vel;
    float pogoVel;
    std::int32_t onGround;
    b2BodyId ground;
    b2Vec2 groundNormal;
    b2Vec2 carry;       // velocity of the ground under it
    std::int32_t wallL, wallR, ceiling;
    float coyote, buffer, drop; // seconds left
    float rayLength, rayFraction;
    // tuning, metres
    float radius, height, step;
    float maxSpeed, jumpSpeed, accelerate, friction, stopSpeed, airSteer, gravity, maxFall, minGroundNormal, pushForce;
    float coyoteTime, bufferTime;
    std::int32_t push;
    std::uint64_t category, mask;
};

// One record of box2d_world_read_events
struct Event
{
    std::int32_t kind, step;
    double a, b, contact;
    std::int32_t userA, userB;
    float x, y, nx, ny, speed;
    std::int32_t zero;
};
static_assert(sizeof(Event) == 64, "event records are 64 bytes");

struct Vertex
{
    float x, y;
    std::uint32_t color;
};

struct World
{
    b2WorldId id = b2_nullWorldId;
    int index = 0;          // world0
    double scale = 32;      // pixels per metre
    double inv = 1.0 / 32;

    double hz = 60;
    int subSteps = 4, maxSteps = 8;
    double acc = 0;         // seconds not simulated yet
    double time = 0;
    std::uint32_t steps = 0;
    int stepInPhase = 0;    // steps of the current world_step / world_update so far
    int pending = 0;        // steps box2d_world_update_step still has to run
    float dt = 1.0f / 60;   // length of the last step
    bool interp = false;    // positions are read interpolated (box2d_world_update)
    int maxWorkers = 1;
    int frictionMix = 0, restitutionMix = 0;
    bool preSolve = false;  // the one-way callback is installed
    bool replay = false;    // belongs to a replay

    std::vector<BodyX> bodies;
    std::vector<ShapeX> shapes;
    std::vector<JointX> joints;
    std::vector<int> moving; // body indices box2d_world_read_moves reports
    std::vector<Event> events;
    std::vector<Character> characters;
    int quads = 0;          // bodies with a quad (upper bound hint)
    b2Recording* recording = nullptr;
    bool isRecording = false;

    double alpha() const { return interp ? b2ClampFloat((float)(acc * hz), 0.0f, 1.0f) : 1.0; }
    b2Vec2 in(double x, double y) const { return {(float)(x * inv), (float)(y * inv)}; }
    float in(double v) const { return (float)(v * inv); }
    double out(float v) const { return (double)v * scale; }
};

extern std::unique_ptr<World> g_worlds[B2_MAX_WORLDS];

// ---------------------------------------------------------------------------------------------------------------------
// Errors
// ---------------------------------------------------------------------------------------------------------------------

int ok();
int fail(int code, const char* who, const char* format, ...); // who: the function, or nullptr
int lastErrorCode();
const std::string& lastErrorText();

template <typename... T> inline bool allFinite(T... v) { return (std::isfinite((double)v) && ...); }

// ---------------------------------------------------------------------------------------------------------------------
// Handles: kind (3 bits), world (7), generation (16; contacts 19), index1 (27; contacts 24) in the 53 bits of a double
// ---------------------------------------------------------------------------------------------------------------------

inline double pack(Kind kind, int world0, std::uint32_t gen, int index1)
{
    return (double)((std::uint64_t)kind | (std::uint64_t)(world0 & 127) << 3 | (std::uint64_t)(gen & 0xFFFFu) << 10 | (std::uint64_t)index1 << 26);
}
inline double pack(b2BodyId id) { return B2_IS_NULL(id) ? 0.0 : pack(KBody, id.world0, id.generation, id.index1); }
inline double pack(b2ShapeId id) { return B2_IS_NULL(id) ? 0.0 : pack(KShape, id.world0, id.generation, id.index1); }
inline double pack(b2JointId id) { return B2_IS_NULL(id) ? 0.0 : pack(KJoint, id.world0, id.generation, id.index1); }
inline double pack(b2ChainId id) { return B2_IS_NULL(id) ? 0.0 : pack(KChain, id.world0, id.generation, id.index1); }
inline double pack(b2ContactId id)
{
    if (B2_IS_NULL(id)) return 0.0;
    return (double)((std::uint64_t)KContact | (std::uint64_t)(id.world0 & 127) << 3 | (std::uint64_t)(id.generation & 0x7FFFFu) << 10 |
                    (std::uint64_t)(id.index1 & 0xFFFFFF) << 29);
}
inline double packWorld(const World& w) { return pack(KWorld, w.index, w.id.generation, 1); }

bool unpack(double handle, std::uint64_t& bits); // false when it can't be a handle
int kindOf(double handle);

// These set the last error when the handle is bad and clear it when it is good
World* getWorld(double handle);
World* getBody(double handle, b2BodyId& id);
World* getShape(double handle, b2ShapeId& id);
World* getJoint(double handle, b2JointId& id);
World* getChain(double handle, b2ChainId& id);
World* getContact(double handle, b2ContactId& id);
World* getCharacter(double handle, Character*& c);

inline World* worldOf(int world0) { return world0 < B2_MAX_WORLDS ? g_worlds[world0].get() : nullptr; }

BodyX& bodyX(World& w, b2BodyId id);
ShapeX& shapeX(World& w, b2ShapeId id);
JointX& jointX(World& w, b2JointId id);
int userOfShape(World& w, b2ShapeId id); // user value of its body, also after both were destroyed
void touchTransform(World& w, b2BodyId id); // after a teleport: report it and do not interpolate

World* adoptWorld(b2WorldId id, double scale);
void dropWorld(int index);
void beginPhase(World& w);
void collectStep(World& w, float dt);
void resync(World& w); // after a snapshot or a replay jump: takes every transform from Box2D
void ensurePreSolve(World& w);
b2Transform renderTransform(const World& w, const BodyX& x);

// ---------------------------------------------------------------------------------------------------------------------
// Conversions
// ---------------------------------------------------------------------------------------------------------------------

b2Rot rotIn(double degrees);
double angleOut(b2Rot q); // -180 - 180
inline float radIn(double degrees) { return (float)(-degrees * kDegToRad); }
inline double degOut(float radians) { double d = -(double)radians * kRadToDeg; return d == 0 ? 0.0 : d; }
// category / mask bits: a double holds 53 bits exactly; negative = every bit
inline std::uint64_t bitsIn(double v) { return v < 0 ? UINT64_MAX : v >= 18446744073709551615.0 ? UINT64_MAX : (std::uint64_t)v; }
inline double bitsOut(std::uint64_t v) { return v == UINT64_MAX ? -1.0 : (double)v; }
inline b2QueryFilter filterIn(double category, double mask) { return {bitsIn(category), bitsIn(mask)}; }
// GameMaker colours are 0xBBGGRR; Box2D's are 0xRRGGBB. Bit 24 marks "set", so black works
inline std::uint32_t swapRB(std::uint32_t c) { return (c & 0xFF) << 16 | (c & 0xFF00) | (c >> 16 & 0xFF); }

// ---------------------------------------------------------------------------------------------------------------------
// Buffers
// ---------------------------------------------------------------------------------------------------------------------

// HTML5: GameMaker's buffers live outside WebAssembly's memory, so the glue (tools/web/bridge.js) copies only what these
// calls name: reading() before the first look at a buffer, written() after the last write. Nothing on other platforms
#ifdef __EMSCRIPTEN__
extern "C" void gmb2_reading(const void* p, int bytes);
inline void reading(const void* p, std::size_t bytes) { if (bytes) gmb2_reading(p, (int)bytes); }
extern "C" void gmb2_written(const void* p, int bytes);
inline void written(const void* p, std::size_t bytes) { if (bytes) gmb2_written(p, (int)bytes); }
#else
inline void reading(const void*, std::size_t) {}
inline void written(const void*, std::size_t) {}
#endif

// Writes fixed-size records at an offset, as many as fit
class Records
{
public:
    Records(const GMBuffer& b, int offset, int stride)
    {
        if (offset < 0 || (std::uint64_t)offset > b.length() || b.data() == nullptr) { bad_ = true; return; }
        base_ = (std::uint8_t*)b.data() + offset;
        stride_ = stride;
        cap_ = (int)((b.length() - (std::uint64_t)offset) / (std::uint64_t)stride);
    }
    bool bad() const { return bad_; }
    int capacity() const { return cap_; }
    template <typename T> bool push(const T& record)
    {
        if (n_ >= cap_) { over_ = true; return false; }
        std::memcpy(base_ + (std::size_t)n_ * stride_, &record, stride_);
        ++n_;
        return true;
    }
    // The count, and BufferTooSmall as the last error when some were left out
    int finish(const char* what)
    {
        written(base_, (std::size_t)n_ * stride_);
        if (over_) fail(BufferTooSmall, what, "the buffer is too small, %d records fit", cap_);
        return n_;
    }

private:
    std::uint8_t* base_ = nullptr;
    int stride_ = 1, cap_ = 0, n_ = 0;
    bool bad_ = false, over_ = false;
};

#define GMB2_RECORDS(name, buffer, offset, stride)                                                                     \
    Records name(buffer, offset, stride);                                                                              \
    if (name.bad()) { fail(InvalidArgument, __func__, "offset is outside the buffer"); return 0; }

// Reads count points of f32 x, y
bool readPoints(const World& w, const GMBuffer& b, int offset, int count, int maxCount, std::vector<b2Vec2>& out, const char* what);

struct HitRecord
{
    double shape;
    float x, y, nx, ny, fraction;
    std::int32_t user;
};
static_assert(sizeof(HitRecord) == 32, "hit records are 32 bytes");
struct OverlapRecord
{
    double shape;
    std::int32_t user, zero;
};
static_assert(sizeof(OverlapRecord) == 16, "overlap records are 16 bytes");
struct ContactPoint
{
    float x, y, separation, normalImpulse, tangentImpulse, normalVelocity;
};
struct ContactRecord
{
    double contact, shapeA, shapeB;
    float nx, ny;
    std::int32_t points, zero;
    ContactPoint p[2];
};
static_assert(sizeof(ContactRecord) == 88, "contact records are 88 bytes");
ContactRecord contactRecord(const World& w, const b2ContactData& d);

void destroyReplays();
void clearDebugDraw();
void clearShapeDefs();

inline gm_structs::Box2DRect rectOut(const World& w, b2AABB a)
{
    return {w.out(a.lowerBound.x), w.out(a.lowerBound.y), w.out(a.upperBound.x), w.out(a.upperBound.y)};
}
inline bool param(double v) { return std::isfinite(v); }

// Returns the last error from a function that changes something when a value is not a finite number
#define GMB2_FINITE(...)                                                                                               \
    if (!gmb2::allFinite(__VA_ARGS__)) return fail(InvalidArgument, __func__, "a value is not a finite number")
#define GMB2_FINITE_0(...)                                                                                             \
    if (!gmb2::allFinite(__VA_ARGS__)) { fail(InvalidArgument, __func__, "a value is not a finite number"); return {}; }

} // namespace gmb2
