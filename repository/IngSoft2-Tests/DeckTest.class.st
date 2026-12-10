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

{ #category : 'tests' }
DeckTest >> test007DeckIsCreatedWithAFixedAmountOfCards [

	| aDeck |
	aDeck := Deck
		         withCardCount: 30
		         andDistribution: {
				         { 0.5. [ Cancellation new ] }.
				         { 0.5. [ Repeat new ] } }.

	self assert: aDeck numberOfCards equals: 30
]

{ #category : 'tests' }
DeckTest >> test008WhenACardHasProbabilityOneAllTheCardsAreOfThatKind [

	| aDeck |
	aDeck := Deck
		         withCardCount: 10
		         andDistribution: { { 1. [ Overload new ] } }.

	10 timesRepeat: [ self assert: (aDeck drawCard isKindOf: Overload) ]
]

{ #category : 'tests' }
DeckTest >> test009ErrorWhenProbabilitiesDoNotSumOne [

	self
		should: [
			Deck
				withCardCount: 10
				andDistribution: {
						{ 0.5. [ Cancellation new ] }.
						{ 0.3. [ Repeat new ] } } ]
		raise: Error
		withMessageText: 'probabilities should sum one in total'
]

{ #category : 'tests' }
DeckTest >> test010CardsAreCreatedFollowingTheirProbabilities [

	| aDeck counts aCard |
	aDeck := Deck
		         withCardCount: 1000
		         andDistribution: {
				         { 0.5. [ Cancellation new ] }.
				         { 0.3. [ Repeat new ] }.
				         { 0.2. [ Overload new ] } }.

	counts := Dictionary new.
	1000 timesRepeat: [
		aCard := aDeck drawCard.
		counts
			at: aCard class
			put: (counts at: aCard class ifAbsent: [ 0 ]) + 1 ].

	self assert: ((counts at: Cancellation) between: 430 and: 570).
	self assert: ((counts at: Repeat) between: 240 and: 360).
	self assert: ((counts at: Overload) between: 140 and: 260)
]
