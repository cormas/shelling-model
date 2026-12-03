Class {
	#name : 'ShellingModel',
	#superclass : 'CMModel',
	#instVars : [
		'numberOfRows',
		'numberOfColumns',
		'density'
	],
	#classInstVars : [
		'density',
		'numberOfRows',
		'numberOfColumns'
	],
	#category : 'Shelling-Model',
	#package : 'Shelling-Model'
}

{ #category : 'accessing' }
ShellingModel class >> modelName [
	
	^ 'Shelling'
]

{ #category : 'tests - printing' }
ShellingModel class >> prefix [

	^ 'Shelling'
]

{ #category : 'charts' }
ShellingModel >> chartHappiness [
	"How many agents are happy with their neighbours, turtles and frogs alike?"

	<chart>
	^ CMChart new
		  title: 'Happy agents';
		  yTitle: 'Number of agents';
		  add: (CMLineSeries new x: #currentTimeStep y: #numberOfHappyAgents;
				   label: 'Happy agents';
				   color: (Color fromHexString: 'C2C200');
				   yourself);
		  add: (CMLineSeries new x: #currentTimeStep y: #numberOfHappyTurtles;
				   label: 'Happy turtles';
				   color: Color red;
				   yourself);
		  add: (CMLineSeries new x: #currentTimeStep y: #numberOfHappyFrogs;
				   label: 'Happy frogs';
				   color: (Color fromHexString: '00B44C');
				   yourself);
		  yourself
]

{ #category : 'parameters' }
ShellingModel >> density [
	<parameterFloatMin: 0 max: 1 default: 0.95>
	^ density
]

{ #category : 'parameters' }
ShellingModel >> density: anObject [

	density := anObject
]

{ #category : 'init' }
ShellingModel >> init [

	<init>
	self
		createGridNumberOfRows: numberOfRows
		numberOfColumns: numberOfColumns
		neighbourhood: 8
		closed: false.
		
	self
		create: (self numberOfAgents / 2) asInteger
		randomlyLocatedAloneEntitiesOfClass: ShellingTurtle.
		
	self
		create: (self numberOfAgents / 2) asInteger
		randomlyLocatedAloneEntitiesOfClass: ShellingFrog
]

{ #category : 'as yet unclassified' }
ShellingModel >> numberOfAgents [

	^ (density * numberOfRows * numberOfColumns) asInteger
]

{ #category : 'parameters' }
ShellingModel >> numberOfColumns [
	<parameterIntegerMin: 1 max: 300 default: 27>
	^ numberOfColumns
]

{ #category : 'parameters' }
ShellingModel >> numberOfColumns: anObject [

	numberOfColumns := anObject
]

{ #category : 'probes' }
ShellingModel >> numberOfHappyAgents [

	<probe>
	^ self numberOfHappyTurtles + self numberOfHappyFrogs 
]

{ #category : 'probes' }
ShellingModel >> numberOfHappyFrogs [

	<probe>
	^ (self @@ ShellingFrog) count: [ :each | each isHappy ]
]

{ #category : 'probes' }
ShellingModel >> numberOfHappyTurtles [

	<probe>
	^ (self @@ ShellingTurtle) count: [ :each | each isHappy ]
]

{ #category : 'parameters' }
ShellingModel >> numberOfRows [
	<parameterIntegerMin: 1 max: 300 default: 27>
	^ numberOfRows
]

{ #category : 'parameters' }
ShellingModel >> numberOfRows: anObject [

	numberOfRows := anObject
]

{ #category : 'control' }
ShellingModel >> step [

	<control>
	self askAll: self agents toDo: #step
]
