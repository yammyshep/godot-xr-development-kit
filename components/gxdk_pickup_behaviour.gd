#-------------------------------------------------------------------------------
# gxdk_pickup_behaviour.gd
#-------------------------------------------------------------------------------
# MIT License
#
# Copyright (c) 2026-present Bastiaan Olij, Malcolm A Nixon and contributors
#
# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this software and associated documentation files (the "Software"), to deal
# in the Software without restriction, including without limitation the rights
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
# copies of the Software, and to permit persons to whom the Software is
# furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included in all
# copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
# SOFTWARE.
#-------------------------------------------------------------------------------

class_name GXDKPickupBehaviour
extends Node

## Emitted when the object is grabbed by the first hand, ignoring other hands
signal picked_up

## Emitted when the last hand releases the object
signal dropped

## Emitted when a hand picks up this object
signal hand_grabbed(pickup: GXDKPickup)

## Emitted when a hand releases this object
signal hand_released(pickup: GXDKPickup)


func _grabbed(pickup: GXDKPickup, body: PhysicsBody3D) -> void:
	on_hand_grabbed(pickup)
	hand_grabbed.emit(pickup)
	
	# Check if this is the first hand to grab this object
	if GXDKPickup.picked_up_count(body) <= 1:
		on_picked_up()
		picked_up.emit()


func _released(pickup: GXDKPickup, body: PhysicsBody3D) -> void:
	on_hand_released(pickup)
	hand_released.emit(pickup)

	# Check if this is the last hand to release the object
	if GXDKPickup.picked_up_count(body) <= 0:
		on_dropped()
		dropped.emit()


## Called when the first hand grabs the object, ignoring any additional hands
func on_picked_up() -> void:
	pass


## Called when the last hand holding the object releases the object
func on_dropped() -> void:
	pass


## Called when a hand grabs the object
func on_hand_grabbed(pickup: GXDKPickup) -> void:
	pass


## Called when a hand releases the object
func on_hand_released(pickup: GXDKPickup) -> void:
	pass


static func object_grabbed(pickup: GXDKPickup, body: PhysicsBody3D) -> void:
	for child in body.get_children():
		if child is GXDKPickupBehaviour:
			child._grabbed(pickup, body)


static func object_released(pickup: GXDKPickup, body: PhysicsBody3D) -> void:
	for child in body.get_children():
		if child is GXDKPickupBehaviour:
			child._released(pickup, body)
