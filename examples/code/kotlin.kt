// comment
/** KDoc comment @param name the name */
package example

import kotlinx.coroutines.*
import java.util.Date

const val MAX_COUNT = 10

enum class Color { RED, GREEN, BLUE }

sealed class Result {
    data class Success(val value: Int) : Result()
    data class Failure(val message: String) : Result()
}

interface Speaker {
    fun speak(): String
}

abstract class Animal(val name: String, var age: Int = 0) : Speaker {
    override fun speak(): String = "$name says ${name.uppercase()} ${age + 1}"
}

class Dog(name: String) : Animal(name) {
    companion object {
        fun create(name: String) = Dog(name)
    }
}

object Registry {
    private val items = mutableListOf<Animal>()
}

inline fun <reified T> List<*>.count_of(): Int = filterIsInstance<T>().size

fun square(value: Int): Int = value * value

suspend fun fetch_value(input: String?): Int {
    val numbers = listOf(1, 2, 3, 4)
    val map = mapOf("key" to 1, "other" to 2)
    val text = """raw "string" ${numbers.size}"""
    val letter = 'a'
    val ratio = 3.14f
    lateinit var lazy: String

    try {
        delay(100L)
        for (item in numbers.filter { it % 2 == 0 }) {
            if (item > 2 && input != null) continue
        }
    } catch (e: IllegalStateException) {
        println(e.message ?: "unknown")
    } finally {
        println(text + letter + ratio + map)
    }

    return when (numbers.size) {
        0 -> -1
        in 1..5 -> square(numbers.first())
        else -> throw IllegalArgumentException("big")
    }
}
