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
Deck class >> randomCardFrom: aDistribution [

	| aRandomNumber accumulatedProbability |
	aRandomNumber := Random new next.
	accumulatedProbability := 0.
	aDistribution do: [ :eachProbability |
		accumulatedProbability := accumulatedProbability
		                          + eachProbability first.
		aRandomNumber < accumulatedProbability ifTrue: [
			^ eachProbability second value ] ].
	^ aDistribution last second value
]

{ #category : 'validation' }
Deck class >> verifyValidityOf: aDistribution [

	| probabilitiesSum |
	probabilitiesSum := aDistribution sum: [ :eachProbability |
		                    eachProbability first ].
	(probabilitiesSum closeTo: 1) ifFalse: [
		Error signal: 'probabilities should sum one in total' ]
]

{ #category : 'instance creation' }
Deck class >> withCardCount: anAmountOfCards andDistribution: aDistribution [

	| someCards |
	self verifyValidityOf: aDistribution.
	someCards := OrderedCollection new.
	anAmountOfCards timesRepeat: [
		someCards add: (self randomCardFrom: aDistribution) ].
	^ self withCards: someCards
]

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

{ #category : 'drawing' }
Deck >> giveCardTo: aShip [

	self hasCards ifTrue: [ aShip giveCard: self drawCard ]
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
