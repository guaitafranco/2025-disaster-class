"
I am the finite deck of cards of the game. Ships draw their cards from me, in order.
The cards that are used go to my discard pile. When I run out of cards, the discard pile is shuffled and becomes my cards again. If the discard pile is empty too, nobody can draw until a card is discarded.
"
Class {
	#name : 'Deck',
	#superclass : 'Object',
	#instVars : [
		'cards',
		'discardPile'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
Deck class >> withCards: someCards [

	^ self new initializeWithCards: someCards
]

{ #category : 'discarding' }
Deck >> discard: aCard [

	discardPile add: aCard
]

{ #category : 'drawing' }
Deck >> drawCard [

	self hasCards ifFalse: [
		Error signal: 'There are no cards left in the deck' ].
	cards isEmpty ifTrue: [ self shuffleDiscardPileIntoDeck ].
	^ cards removeFirst
]

{ #category : 'testing' }
Deck >> hasCards [

	^ cards notEmpty or: [ discardPile notEmpty ]
]

{ #category : 'initialization' }
Deck >> initializeWithCards: someCards [

	cards := OrderedCollection withAll: someCards.
	discardPile := OrderedCollection new
]

{ #category : 'accessing' }
Deck >> numberOfCards [

	^ cards size
]

{ #category : 'accessing' }
Deck >> numberOfDiscardedCards [

	^ discardPile size
]

{ #category : 'drawing' }
Deck >> shuffleDiscardPileIntoDeck [

	cards addAll: discardPile shuffled.
	discardPile := OrderedCollection new
]
