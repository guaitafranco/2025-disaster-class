"
I am a reward that a ship gets when it rolls the maximum possible result.
"
Class {
	#name : 'Reward',
	#superclass : 'Object',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'operations' }
Reward >> applyTo: aSpaceship [ 
	self subclassResponsibility 
]
