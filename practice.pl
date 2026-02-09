
model(['entity-1', 'entity-2', 'entity-3'], 
[f(0, 'the-wolf', 'entity-3'),
f(0, 'marsellus', 'entity-1'),
f(0, 'butch', 'entity-2'),
f(1, 'boxer', ['entity-1', 'entity-2']),
f(1, 'problem-solver', ['entity-2']),
f(2, 'works-for', [('entity-3', 'entity-2'), ('entity-2', 'entity-1')])]
)

