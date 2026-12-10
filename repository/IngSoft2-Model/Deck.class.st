"
I am the finite deck of cards of the game. Ships draw their cards from me, in order.
"
Class {
	#name : 'Deck',
	#superclass : 'Object',
	#instVars : [
		'cards'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
Deck class >> withCards: someCards [

	^ self new initializeWithCards: someCards
]

{ #category : 'drawing' }
Deck >> drawCard [

	cards isEmpty ifTrue: [
		Error signal: 'There are no cards left in the deck' ].
	^ cards removeFirst
]

{ #category : 'initialization' }
Deck >> initializeWithCards: someCards [

	cards := OrderedCollection withAll: someCards
]

{ #category : 'accessing' }
Deck >> numberOfCards [

	^ cards size
]
