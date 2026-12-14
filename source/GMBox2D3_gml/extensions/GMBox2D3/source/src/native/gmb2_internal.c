#include "gmb2_internal.h"

// Box2D's private headers (third_party/box2d/src)
#include "aabb.h"
#include "body.h"
#include "broad_phase.h"
#include "contact.h"
#include "container.h"
#include "core.h"
#include "dynamic_tree.h"
#include "physics_world.h"
#include "shape.h"

#include "box2d/math_functions.h"

int gmb2_BodySlots( b2WorldId worldId )
{
	return b2GetWorldFromId( worldId )->bodies.count;
}

b2BodyId gmb2_BodyAt( b2WorldId worldId, int slot )
{
	b2World* world = b2GetWorldFromId( worldId );
	b2Body* body = world->bodies.data + slot;
	if ( body->setIndex == B2_NULL_INDEX || body->id != slot )
	{
		return b2_nullBodyId;
	}
	b2BodyId id = { slot + 1, world->worldId, body->generation };
	return id;
}

int gmb2_ShapeSlots( b2WorldId worldId )
{
	return b2GetWorldFromId( worldId )->shapes.count;
}

b2ShapeId gmb2_ShapeAt( b2WorldId worldId, int slot )
{
	b2World* world = b2GetWorldFromId( worldId );
	b2Shape* shape = world->shapes.data + slot;
	if ( shape->id != slot )
	{
		return b2_nullShapeId;
	}
	b2ShapeId id = { slot + 1, world->worldId, shape->generation };
	return id;
}

b2ContactId gmb2_ContactFromHandle( int world0, int index1, unsigned generation19 )
{
	b2ContactId none = { 0 };
	b2World* world = b2GetWorld( world0 );
	int index = index1 - 1;
	if ( world == NULL || index < 0 || index >= world->contacts.count )
	{
		return none;
	}
	b2Contact* contact = world->contacts.data + index;
	if ( contact->contactId != index || ( contact->generation & 0x7FFFFu ) != generation19 )
	{
		return none;
	}
	b2ContactId id = { index1, (uint16_t)world0, 0, contact->generation };
	return id;
}

int gmb2_SimdWidth( b2WorldId worldId )
{
	return b2GetWorldFromId( worldId )->simdWidth;
}

float gmb2_SpeedAlong( b2WorldId worldId, int bodyIndex, b2Vec2 direction )
{
	b2World* world = b2GetWorld( worldId.index1 - 1 );
	b2Body* body = world->bodies.data + bodyIndex;
	b2BodyState* state = b2GetBodyState( world, body );
	return state == NULL ? 0.0f : b2Dot( state->linearVelocity, direction );
}

b2Rot gmb2_BodyRotation( b2WorldId worldId, int bodyIndex )
{
	b2World* world = b2GetWorld( worldId.index1 - 1 );
	return b2GetBodyTransformQuick( world, world->bodies.data + bodyIndex ).q;
}

typedef struct MoverCastContext
{
	b2World* world;
	b2QueryFilter filter;
	float fraction;
	b2Pos origin;
	b2ShapeCastInput input;
	gmb2_MoverFilterFcn* fcn;
	void* context;
} MoverCastContext;

static float MoverCast( const b2BoxCastInput* input, int proxyId, uint64_t userData, void* context )
{
	(void)proxyId;
	MoverCastContext* c = context;
	b2World* world = c->world;
	b2Shape* shape = world->shapes.data + (int)userData;
	if ( ( shape->filter.categoryBits & c->filter.maskBits ) == 0 || ( shape->filter.maskBits & c->filter.categoryBits ) == 0 )
	{
		return c->fraction;
	}
	b2ShapeId shapeId = { shape->id + 1, world->worldId, shape->generation };
	if ( shape->sensorIndex != B2_NULL_INDEX || c->fcn( shapeId, c->context ) == false )
	{
		return c->fraction;
	}

	b2ShapeCastInput local = c->input;
	local.maxFraction = input->maxFraction;
	b2WorldTransform bodyTransform = b2GetBodyTransformQuick( world, world->bodies.data + shape->bodyId );
	b2CastOutput output = b2ShapeCastShape( &local, shape, b2ToRelativeTransform( bodyTransform, c->origin ) );
	if ( output.fraction == 0.0f )
	{
		return c->fraction; // already overlapping: the planes handle it
	}
	c->fraction = output.fraction;
	return output.fraction;
}

float gmb2_CastMover( b2WorldId worldId, b2Pos origin, const b2Capsule* mover, b2Vec2 translation, b2QueryFilter filter,
					  gmb2_MoverFilterFcn* fcn, void* context )
{
	b2World* world = b2GetWorldFromId( worldId );
	if ( world->locked )
	{
		return 1.0f;
	}
	MoverCastContext c = { 0 };
	c.world = world;
	c.filter = filter;
	c.fraction = 1.0f;
	c.origin = origin;
	c.input.proxy.points[0] = mover->center1;
	c.input.proxy.points[1] = mover->center2;
	c.input.proxy.count = 2;
	c.input.proxy.radius = mover->radius;
	c.input.translation = translation;
	c.input.maxFraction = 1.0f;
	c.input.canEncroach = true;
	c.fcn = fcn;
	c.context = context;

	b2Vec2 centers[2] = { mover->center1, mover->center2 };
	b2AABB box = b2OffsetAABB( b2MakeAABB( centers, 2, mover->radius ), origin );
	b2BoxCastInput treeInput = { box, translation, 1.0f };
	for ( int i = 0; i < b2_bodyTypeCount && c.fraction > 0.0f; ++i )
	{
		b2DynamicTree_CastBox( world->broadPhase.trees + i, &treeInput, filter.maskBits, MoverCast, &c );
		treeInput.maxFraction = c.fraction;
	}
	return c.fraction;
}
