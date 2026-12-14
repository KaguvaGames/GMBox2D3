// The few things GMBox2D3 needs that Box2D 3.2.0 keeps internal. Implemented in gmb2_internal.c, which includes Box2D's
// private headers: check it when Box2D is updated.
#pragma once

#include "box2d/box2d.h"

// Highest body / shape slots in use: for (i = 0; i < count; ++i) gmb2_ShapeAt(...)
int gmb2_BodySlots( b2WorldId worldId );
b2BodyId gmb2_BodyAt( b2WorldId worldId, int slot );
int gmb2_ShapeSlots( b2WorldId worldId );
b2ShapeId gmb2_ShapeAt( b2WorldId worldId, int slot );

// The whole contact id from its low 19 generation bits. Null when the contact is gone
b2ContactId gmb2_ContactFromHandle( int world0, int index1, unsigned generation19 );

int gmb2_SimdWidth( b2WorldId worldId );

// b2World_CastMover with a filter callback: return false to pass through a shape
typedef bool gmb2_MoverFilterFcn( b2ShapeId shapeId, void* context );
float gmb2_CastMover( b2WorldId worldId, b2Pos origin, const b2Capsule* mover, b2Vec2 translation, b2QueryFilter filter,
					  gmb2_MoverFilterFcn* fcn, void* context );

// Velocity of a body along a direction. Safe in the pre-solve callback (Box2D's own getters are not: the world is locked)
float gmb2_SpeedAlong( b2WorldId worldId, int bodyIndex, b2Vec2 direction );
b2Rot gmb2_BodyRotation( b2WorldId worldId, int bodyIndex );
