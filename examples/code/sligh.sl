record Counter:
  name: Id(String)
  value: Int
end

record Budget:
  label: String
  amount: Int
end

process CounterApp:
  counters: Set(Counter)
  budgets: Set(Budget)

  def CreateCounter(name: String):
    counters := counters.append(Counter.new(name, 0))
  end

  def Increment(counter: Counter):
    counters := counters.update(counter, counter.value + 1)
  end

  def Reset(counter: Counter):
    counters := counters.update(counter, 0)
  end
end
