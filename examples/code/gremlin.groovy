// comment
/* block comment */
g = TinkerGraph.open().traversal()

g.addV('person').property('name', 'Ada').property('age', 36).as('ada').
  addV('person').property('name', 'Linus').property(single, 'age', 54).as('linus').
  addE('knows').from('ada').to('linus').property('since', 1999).iterate()

g.V().has('person', 'name', 'Ada').
  out('knows').
  hasLabel('person').
  has('age', gt(18).and(lt(100))).
  order().by('age', desc).
  limit(10).
  valueMap('name', 'age').
  toList()

g.V().hasLabel('person').
  where(__.out('knows').count().is(gte(1))).
  group().by('name').by(values('age').mean()).
  unfold()

g.V(1).repeat(out('knows').simplePath()).until(has('name', 'Grace').or().loops().is(3)).path().by('name')

g.V().match(
    __.as('a').out('knows').as('b'),
    __.as('b').has('age', between(20, 40))
  ).select('a', 'b').by('name')

g.V().coalesce(has('nickname'), constant("none")).fold()
g.V().choose(has('age', lt(30)), values('name'), constant('old'))
g.E().hasLabel('knows').has('since', 1999).drop().iterate()
g.V().project('name', 'friends').by('name').by(out('knows').count())
g.withSideEffect('x', [1, 2, 3]).V().where(within('x')).count()
