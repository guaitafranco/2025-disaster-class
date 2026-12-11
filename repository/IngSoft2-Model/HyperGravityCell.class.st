"
I am a cell with a required roll. The ship that lands on me can only move again when it rolls at least that number.
"
Class {
	#name : 'HyperGravityCell',
	#superclass : 'Cell',
	#instVars : [
		'requiredRoll'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
HyperGravityCell class >> requiringMinimumRoll: aNumber [

	^ self new initializeWithRequiredRoll: aNumber
]

{ #category : 'as yet unclassified' }
HyperGravityCell >> applyEffectTo: aShip in: aBoard [

	aShip changeRequiredRollTo: requiredRoll
]

{ #category : 'as yet unclassified' }
HyperGravityCell >> initializeWithRequiredRoll: aNumber [

	super initialize.
	requiredRoll := aNumber
]
