Class {
	#name : 'DeckTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
DeckTest >> should: anErrorBlock raise: anErrorClass withMessageText: errorMessage [

	self
		should: anErrorBlock
		raise: anErrorClass
		withExceptionDo: [ :error |
		self assert: error messageText equals: errorMessage ]
]

{ #category : 'tests' }
DeckTest >> test001DeckIsCreatedWithTheGivenCards [

	| aDeck |
	aDeck := Deck withCards: {
			         Cancellation new.
			         Repeat new.
			         Overload new }.

	self assert: aDeck numberOfCards equals: 3
]

{ #category : 'tests' }
DeckTest >> test002DrawingACardTakesTheFirstCardOfTheDeck [

	| aCancellationCard aDeck aCard |
	aCancellationCard := Cancellation new.
	aDeck := Deck withCards: {
			         aCancellationCard.
			         Repeat new }.

	aCard := aDeck drawCard.

	self assert: aCard equals: aCancellationCard.
	self assert: aDeck numberOfCards equals: 1
]

{ #category : 'tests' }
DeckTest >> test003ErrorWhenDrawingAndThereAreNoCardsLeft [

	| aDeck |
	aDeck := Deck withCards: { Repeat new }.
	aDeck drawCard.

	self
		should: [ aDeck drawCard ]
		raise: Error
		withMessageText: 'There are no cards left in the deck'
]

{ #category : 'tests' }
DeckTest >> test004DiscardedCardsGoToTheDiscardPile [

	| aDeck aCard |
	aDeck := Deck withCards: {
			         Cancellation new.
			         Repeat new }.

	aCard := aDeck drawCard.
	aDeck discard: aCard.

	self assert: aDeck numberOfCards equals: 1.
	self assert: aDeck numberOfDiscardedCards equals: 1
]

{ #category : 'tests' }
DeckTest >> test005WhenTheDeckRunsOutTheDiscardPileIsShuffledIntoTheDeck [

	| aDeck aFirstCard aSecondCard aCard |
	aDeck := Deck withCards: {
			         Cancellation new.
			         Repeat new }.
	aFirstCard := aDeck drawCard.
	aSecondCard := aDeck drawCard.
	aDeck discard: aFirstCard.
	aDeck discard: aSecondCard.

	aCard := aDeck drawCard.

	self assert: ({ aFirstCard. aSecondCard } includes: aCard).
	self assert: aDeck numberOfCards equals: 1.
	self assert: aDeck numberOfDiscardedCards equals: 0
]

{ #category : 'tests' }
DeckTest >> test006WhenThereAreNoCardsLeftItHasToWaitUntilACardIsDiscarded [

	| aDeck aCard |
	aDeck := Deck withCards: { Cancellation new }.
	aCard := aDeck drawCard.

	self deny: aDeck hasCards.

	aDeck discard: aCard.

	self assert: aDeck hasCards.
	self assert: aDeck drawCard equals: aCard
]
