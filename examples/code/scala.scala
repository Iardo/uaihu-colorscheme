// comment
/** Scaladoc comment @param name the name */
package example

import scala.collection.mutable
import scala.concurrent.{Future, ExecutionContext}

val MAX_COUNT = 10

enum Color:
  case Red, Green
  case Custom(r: Int, g: Int, b: Int)

sealed trait Shape
case class Circle(radius: Double) extends Shape
case class Rectangle(width: Double, height: Double) extends Shape

trait Speaker:
  def speak(): String

abstract class Animal(val name: String, var age: Int = 0) extends Speaker:
  override def speak(): String = s"$name says hello ${age + 1}"

class Dog(name: String) extends Animal(name)

object Registry:
  private val items = mutable.ListBuffer.empty[Animal]
  def apply(name: String): Dog = new Dog(name)

extension (value: Int)
  def squared: Int = value * value

given Ordering[Animal] = Ordering.by(_.age)

def area(shape: Shape): Double = shape match
  case Circle(radius) => math.Pi * radius * radius
  case Rectangle(w, h) if w > 0 => w * h
  case _ => 0.0

def process[T <: AnyRef](items: List[Int])(using ec: ExecutionContext): Future[Int] =
  val evens = items.filter(_ % 2 == 0).map(n => n.squared)
  val text = """raw "string" """
  val letter = 'a'
  val ratio = 3.14e-2f
  val symbol = Symbol("name")
  lazy val lazy_value = evens.sum
  var counter = 0

  for
    item <- items
    if item > 2
  yield item * 2

  try
    while counter < MAX_COUNT do counter += 1
    if evens.nonEmpty && !text.isEmpty then Future.successful(lazy_value)
    else throw new IllegalStateException("bad")
  catch
    case e: IllegalStateException => Future.failed(e)
  finally
    println(s"done $letter $ratio $symbol")
