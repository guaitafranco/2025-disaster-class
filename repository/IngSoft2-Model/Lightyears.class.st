"
I am a distance in light years. I can convert myself to cells of a board (3 light years are 1 parsec).
"
Class {
	#name : 'Lightyears',
	#superclass : 'Object',
	#instVars : [
		'amount'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'accessing' }
Lightyears class >> amount: anAmount [

	^ self new initializeWith: anAmount
]

{ #category : 'initialization' }
Lightyears >> initializeWith: anAmount [

	amount := anAmount
]

{ #category : 'initialization' }
Lightyears >> toCellsOf: aBoard [

	| amountInParsecs |
	amountInParsecs := amount // 3.
	^ amountInParsecs * aBoard parsecsPerCell
]
