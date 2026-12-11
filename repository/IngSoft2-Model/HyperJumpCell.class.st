"
I am a cell that moves the ship that lands on me forward by a distance in parsecs or light years. I use my distances one after the other, in a cycle.
"
Class {
	#name : 'HyperJumpCell',
	#superclass : 'Cell',
	#instVars : [
		'lengths'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
HyperJumpCell class >> withLengths: aCollectionOfLenghts [

	^ self new initializeWith: aCollectionOfLenghts
]

{ #category : 'as yet unclassified' }
HyperJumpCell >> applyEffectTo: aShip in: aBoard [

	| anAmountToMove |
	anAmountToMove := lengths first.
	lengths removeFirst.
	lengths addLast: anAmountToMove.

	aShip move: (anAmountToMove toCellsOf: aBoard) in: aBoard
]

{ #category : 'initialization' }
HyperJumpCell >> initializeWith: someLengths [

	lengths := someLengths.
	^ self
]
