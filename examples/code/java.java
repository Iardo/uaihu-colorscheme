// comment
/** Javadoc comment. @see Object */
package example;

import java.util.List;
import java.util.stream.Collectors;

@FunctionalInterface
interface Speaker {
    String speak();
}

enum Color { RED, GREEN, BLUE }

record Point(double x, double y) {}

public abstract class Animal implements Speaker {
    public static final int MAX_COUNT = 10;
    protected final String name;
    private int age;

    public Animal(String name, int age) {
        this.name = name;
        this.age = age;
    }

    @Override
    public String speak() {
        return String.format("%s says hello", name);
    }

    public <T extends Comparable<T>> T max(List<T> items) {
        return items.stream().max(T::compareTo).orElseThrow();
    }

    public static void main(String[] args) throws Exception {
        var numbers = List.of(1, 2, 3, 4);
        var evens = numbers.stream()
            .filter(n -> n % 2 == 0)
            .map(n -> n * n)
            .collect(Collectors.toList());
        String text = """
            text block "quoted"
            """;
        char letter = 'a';
        long big = 0xDEADBEEFL;
        double ratio = 3.14e-2;
        Object object = null;

        try {
            for (int i = 0; i < MAX_COUNT; i++) {
                if (i % 2 == 0 && object == null) continue;
            }
            if (object instanceof String value && !value.isEmpty()) {
                System.out.println(value);
            }
        } catch (IllegalStateException | NullPointerException e) {
            throw new RuntimeException(e);
        } finally {
            System.out.println(text + evens + letter + big + ratio);
        }

        switch (args.length) {
            case 0 -> System.out.println("none");
            default -> System.out.println("some");
        }
        synchronized (numbers) { assert numbers != null; }
    }
}
