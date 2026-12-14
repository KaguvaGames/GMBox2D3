// Quick check of the native layer without GameMaker: tools/native_test/run_mac.sh builds and runs it on the Mac.
// The real test is the autotest of the GameMaker project.
#include "GMBox2D3_native.h"
#include <cmath>
#include <cstdio>
#include <cstring>
#include <vector>
#include <chrono>
using B = gm::wire::GMBuffer;
static int bad = 0, good = 0;
#define CHECK(c) do { if (c) ++good; else { ++bad; std::printf("FAIL line %d: %s   [%s]\n", __LINE__, #c, box2d_last_error().c_str()); } } while (0)
#define NEAR(a, b, e) do { double x_ = (a), y_ = (b); if (std::fabs(x_ - y_) <= (e)) ++good; else { ++bad; std::printf("FAIL line %d: %s = %.6f, expected %.6f\n", __LINE__, #a, x_, y_); } } while (0)
static std::vector<unsigned char> mem(1 << 22);
static B buf() { return B(mem.data(), mem.size()); }
template <typename T> T at(int o) { T v; std::memcpy(&v, mem.data() + o, sizeof(T)); return v; }
template <typename T> void put(int o, T v) { std::memcpy(mem.data() + o, &v, sizeof(T)); }
enum { BT = 2 };
using CP = gm_enums::Box2DCharacterParam; using BP = gm_enums::Box2DBodyParam; using WP = gm_enums::Box2DWorldParam; using JP = gm_enums::Box2DJointParam;

static std::string pyramid(int workers, int steps)
{
    gm_structs::Box2DWorldDef wd; wd.workers = workers;
    double w = box2d_world_create_def(wd);
    double g = box2d_body_create(w, 0, 640, 700, 0);
    box2d_shape_create_box(g, 0, 4000, 20, 0, 10, 0, 0);
    for (int r = 0; r < 20; ++r) for (int i = 0; i < 20 - r; ++i)
    {
        double b = box2d_body_create(w, 2, 300 + i * 33 + r * 16.5, 700 - 16 - r * 32.5, 0);
        box2d_shape_create_box(b, 0, 32, 32, 0, 0, 0, 0);
    }
    for (int i = 0; i < steps; ++i) box2d_world_step(w, 1.0 / 60, 4);
    std::string h = box2d_world_get_hash(w);
    box2d_world_destroy(w);
    return h;
}

int main()
{
    std::printf("%s\n", box2d_get_version().c_str());
    double w = box2d_world_create(0, 320, 32);
    CHECK(w > 0); CHECK(box2d_is_valid(w)); CHECK(!box2d_is_valid(0)); CHECK(!box2d_is_valid(12345.5));
    for (double a : {0.0, 30.0, 45.0, 90.0, 180.0, 270.0, -90.0, 359.0, 123.456}) {
        double b = box2d_body_create(w, 0, 10, 20, a); double r = box2d_body_get_angle(b);
        NEAR(std::remainder(r - a, 360), 0, 2e-5); box2d_body_destroy(b); CHECK(!box2d_is_valid(b));
    }
    double ground = box2d_body_create(w, 0, 0, 400, 0);
    CHECK(box2d_shape_create_box(ground, 0, 4000, 40, 0, 20, 0, 0) > 0);
    gm_structs::Box2DShapeDef sd; sd.contact_events = true; sd.hit_events = true; sd.user = 5; sd.restitution = 0.1;
    int def = box2d_shape_def_create(sd); CHECK(def == 1);
    double box = box2d_body_create(w, 2, 100, 100, 0); box2d_body_set(box, (int)BP::User, 77);
    double bs = box2d_shape_create_box(box, def, 32, 32, 0, 0, 0, 0);
    NEAR(box2d_body_get(box, (int)BP::Mass), 1, 1e-5);
    // free fall: 1 s at 320 px/s2
    for (int i = 0; i < 30; ++i) box2d_world_step(w, 1.0 / 60, 4);
    NEAR(box2d_body_get_velocity_y(box), 160, 0.1); NEAR(box2d_body_get_y(box), 140, 2.0);
    CHECK(box2d_world_count_moves(w) == 1); CHECK(box2d_world_read_moves(w, buf(), 0) == 1);
    CHECK(at<int>(0) == 77); NEAR(at<float>(4), 100, 1e-3); NEAR(at<float>(8), box2d_body_get_y(box), 1e-3);
    int begins = 0, hits = 0, sleeps = 0; double contact = 0;
    for (int i = 0; i < 300; ++i) {
        box2d_world_step(w, 1.0 / 60, 4);
        int n = box2d_world_read_events(w, 127, buf(), 0);
        for (int k = 0; k < n; ++k) { int kind = at<int>(k * 64); if (kind == 1) { ++begins; contact = at<double>(k*64+24); NEAR(at<float>(k*64+44), 400, 3); } hits += kind == 4; sleeps += kind == 64; }
    }
    CHECK(begins >= 1); CHECK(hits >= 1); CHECK(sleeps == 1); (void)bs;
    NEAR(box2d_body_get_y(box), 384, 0.5); CHECK(box2d_world_count_moves(w) == 0);
    CHECK(box2d_body_read_contacts(box, buf(), 0) == 1); CHECK(at<int>(32) == 2);
    CHECK(box2d_contact_read(contact, buf(), 0) == 1);
    // queries
    auto hit = box2d_world_cast_ray(w, 100, 0, 100, 1000, 1, -1); CHECK(hit.hit); NEAR(hit.y, 368, 0.5); CHECK(hit.user == 77); NEAR(hit.normal_y, -1, 1e-3);
    CHECK(box2d_world_cast_ray_all(w, 100, 0, 100, 1000, 1, -1, buf(), 0) == 2);
    CHECK(box2d_world_overlap_point(w, 100, 384, 1, -1, buf(), 0) == 1); CHECK(box2d_world_overlap_circle(w, 100, 350, 30, 1, -1, buf(), 0) == 1);
    CHECK(box2d_world_cast_circle(w, 100, 0, 10, 0, 1000, 1, -1, buf(), 0) == 2);
    CHECK(box2d_world_overlap_rect(w, 90, 370, 110, 380, 1, -1, buf(), 0) >= 1);
    put<float>(0, 100); put<float>(4, 0); put<float>(8, 100); put<float>(12, 1000); CHECK(box2d_world_cast_rays(w, buf(), 0, 1, 1, -1, buf(), 16) == 1); 
    // forces
    double f = box2d_body_create(w, 2, 500, 0, 0); box2d_shape_create_circle(f, 0, 0, 0, 16); box2d_body_set(f, (int)BP::GravityScale, 0);
    double m = box2d_body_get(f, (int)BP::Mass); box2d_body_apply_impulse_center(f, m * 100, 0, true); NEAR(box2d_body_get_velocity_x(f), 100, 1e-2);
    box2d_body_apply_angular_impulse(f, box2d_body_get(f, (int)BP::Inertia) * 2, true); NEAR(box2d_body_get_angular_velocity(f), 2 * 57.29578, 0.01);
    box2d_world_step(w, 0.1, 4); CHECK(box2d_body_get_angle(f) > 0); box2d_body_destroy(f);
    // joints
    double a = box2d_body_create(w, 0, 800, 100, 0), b = box2d_body_create(w, 2, 900, 100, 0); box2d_shape_create_box(b, 0, 100, 10, 0, 0, 0, 0);
    double j = box2d_joint_create_revolute(a, b, 800, 100); CHECK(j > 0); CHECK(box2d_joint_set_limits(j, -30, 10) == 0);
    NEAR(box2d_joint_get(j, (int)JP::LowerLimit), -30, 1e-3); NEAR(box2d_joint_get(j, (int)JP::UpperLimit), 10, 1e-3);
    for (int i = 0; i < 300; ++i) box2d_world_step(w, 1.0 / 60, 4);
    NEAR(box2d_joint_get(j, (int)JP::Angle), -30, 1.0); NEAR(box2d_body_get_angle(b), -30, 1.0); CHECK(box2d_body_get_y(b) > 130);
    CHECK(box2d_joint_set(j, (int)JP::Translation, 1) == -5); box2d_body_destroy(b); CHECK(!box2d_is_valid(j));
    // one-way
    double p = box2d_body_create(w, 0, 1000, 300, 0); double ps = box2d_shape_create_box(p, 0, 200, 20, 0, 0, 0, 0); CHECK(box2d_shape_set_one_way(ps, 0, -1) == 0);
    double up = box2d_body_create(w, 2, 1000, 370, 0); box2d_shape_create_box(up, 0, 20, 20, 0, 0, 0, 0); box2d_body_set_velocity(up, 0, -330);
    double top = 1e9; for (int i = 0; i < 300; ++i) { box2d_world_step(w, 1.0 / 60, 4); double y = box2d_body_get_y(up); if (y < top) top = y; }
    CHECK(top < 260); NEAR(box2d_body_get_y(up), 280, 0.5);
    // snapshot
    int size = box2d_world_snapshot_size(w); CHECK(box2d_world_snapshot_save(w, buf(), 0) == size); std::string h0 = box2d_world_get_hash(w);
    double late = box2d_body_create(w, 2, 0, 0, 0); box2d_shape_create_circle(late, 0, 0, 0, 10);
    for (int i = 0; i < 60; ++i) box2d_world_step(w, 1.0 / 60, 4);
    std::string h1 = box2d_world_get_hash(w); CHECK(h1 != h0); CHECK(box2d_world_snapshot_restore(w, buf(), 0, size) == 0); CHECK(box2d_world_get_hash(w) == h0); CHECK(!box2d_is_valid(late));
    double copy = box2d_world_create_from_snapshot(buf(), 0, size); CHECK(copy > 0); CHECK(box2d_world_get_hash(copy) == h0); CHECK(box2d_world_destroy(copy) == 0);
    mem[200] ^= 1; CHECK(box2d_world_snapshot_restore(w, buf(), 0, size) == -4); CHECK(box2d_world_snapshot_restore(w, buf(), 0, size / 2) == -4);
    // character
    gm_structs::Box2DCharacterDef cd; cd.x = 200; cd.y = 300; double c = box2d_character_create(w, cd); CHECK(c > 0);
    auto cg = [&](CP q) { return box2d_character_get(c, (int)q); };
    for (int i = 0; i < 120; ++i) { box2d_character_update(c, 1.0 / 60, 0); box2d_world_step(w, 1.0 / 60, 4); }
    CHECK(cg(CP::OnGround) == 1); NEAR(cg(CP::Y), 400 - 25.6 - 12.8, 1.5);
    for (int i = 0; i < 60; ++i) { box2d_character_update(c, 1.0 / 60, 1); box2d_world_step(w, 1.0 / 60, 4); }
    NEAR(cg(CP::VelocityX), 192, 1); CHECK(cg(CP::X) > 330);
    CHECK(box2d_character_jump(c)); double high = 1e9;
    for (int i = 0; i < 90; ++i) { box2d_character_update(c, 1.0 / 60, 0); box2d_world_step(w, 1.0 / 60, 4); if (cg(CP::Y) < high) high = cg(CP::Y); }
    NEAR(high, 361.6 - 53, 4); CHECK(cg(CP::OnGround) == 1);
    // through the one-way platform and on top of it, then down again
    box2d_character_teleport(c, 1000, 361); box2d_character_set(c, (int)CP::JumpSpeed, 560); for (int i = 0; i < 30; ++i) { box2d_character_update(c, 1.0 / 60, 0); }
    box2d_body_destroy(up); box2d_character_jump(c); for (int i = 0; i < 180; ++i) { box2d_character_update(c, 1.0 / 60, 0); box2d_world_step(w, 1.0 / 60, 4); }
    NEAR(cg(CP::Y), 290 - 38.4, 1.5); CHECK(cg(CP::GroundBody) == p);
    box2d_character_drop(c, 0.3); for (int i = 0; i < 120; ++i) { box2d_character_update(c, 1.0 / 60, 0); box2d_world_step(w, 1.0 / 60, 4); } NEAR(cg(CP::Y), 361.6, 1.5);
    // moving platform carries it
    double mp = box2d_body_create(w, 1, 1500, 300, 0); box2d_shape_create_box(mp, 0, 200, 20, 0, 0, 0, 0); box2d_character_teleport(c, 1500, 240);
    for (int i = 0; i < 60; ++i) { box2d_character_update(c, 1.0 / 60, 0); box2d_world_step(w, 1.0 / 60, 4); } box2d_body_set_velocity(mp, 60, -30);
    for (int i = 0; i < 120; ++i) { box2d_character_update(c, 1.0 / 60, 0); box2d_world_step(w, 1.0 / 60, 4); }
    NEAR(cg(CP::X) - box2d_body_get_x(mp), 0, 2.5); NEAR(box2d_body_get_y(mp) - cg(CP::Y), 48.4, 3);
    // wall and pushing
    double wall = box2d_body_create(w, 0, -300, 300, 0); box2d_shape_create_box(wall, 0, 20, 200, 0, 0, 0, 0); box2d_character_teleport(c, -250, 361);
    for (int i = 0; i < 90; ++i) box2d_character_update(c, 1.0 / 60, -1); CHECK(cg(CP::WallLeft) == 1); NEAR(cg(CP::X), -290 + 9.6, 0.5); NEAR(cg(CP::VelocityX), 0, 1);
    double crate = box2d_body_create(w, 2, -150, 384, 0); box2d_shape_create_box(crate, 0, 32, 32, 0, 0, 0, 0);
    for (int i = 0; i < 90; ++i) { box2d_character_update(c, 1.0 / 60, 1); box2d_world_step(w, 1.0 / 60, 4); } CHECK(box2d_body_get_x(crate) > -130);
    // fixed steps: same at any frame rate
    std::string hash[3]; int fps[3] = {30, 60, 144};
    for (int k = 0; k < 3; ++k) { double q = box2d_world_create(0, 320, 32); double gr = box2d_body_create(q, 0, 0, 400, 0); box2d_shape_create_box(gr, 0, 800, 20, 0, 0, 0, 0);
        for (int i = 0; i < 10; ++i) { double o = box2d_body_create(q, 2, i * 3, 300 - i * 40, i * 7); box2d_shape_create_box(o, 0, 30, 30, 0, 0, 0, 0); }
        for (int i = 0; i < fps[k] * 5; ++i) box2d_world_update(q, 1.0 / fps[k]); CHECK(box2d_world_get(q, (int)WP::Steps) == 300); hash[k] = box2d_world_get_hash(q); box2d_world_destroy(q); }
    CHECK(hash[0] == hash[1]); CHECK(hash[1] == hash[2]);
    // recording
    double rw = box2d_world_create(0, 320, 32); double rb = box2d_body_create(rw, 2, 0, 0, 0); box2d_shape_create_box(rb, 0, 30, 30, 0, 0, 0, 0);
    CHECK(box2d_world_record_start(rw) == 0); for (int i = 0; i < 50; ++i) box2d_world_step(rw, 1.0 / 60, 4); int rs = box2d_world_record_stop(rw); CHECK(rs > 0);
    CHECK(box2d_world_record_save(rw, buf(), 0) == rs); int rp = box2d_replay_create(buf(), 0, rs, 32); CHECK(rp == 1); int n = 0; while (box2d_replay_step(rp)) ++n; CHECK(n == 50);
    auto info = box2d_replay_get_info(rp); CHECK(!info.diverged); CHECK(info.frame_count == 50); CHECK(box2d_replay_seek(rp, 20) == 0); CHECK(box2d_replay_get_info(rp).frame == 20); CHECK(box2d_replay_destroy(rp) == 0);
    CHECK(box2d_world_debug_build(w, 6149, -1000, -1000, 2000, 2000) > 0); CHECK(box2d_debug_read_triangles(buf(), 0) > 0); CHECK(box2d_debug_count_lines() > 0);
    std::string p1 = pyramid(1, 300), p4 = pyramid(4, 300); std::printf("pyramid %s %s\n", p1.c_str(), p4.c_str()); CHECK(p1 == p4);
    box2d_destroy_all(); CHECK(!box2d_is_valid(w));
    std::printf("%d good, %d bad\n", good, bad);
    return bad != 0;
}
