// comment
/* block comment */
/** Doc comment */
using GLib;
using Gtk;

namespace Example {
    public const int MAX_COUNT = 10;

    public enum Color {
        RED,
        GREEN,
        BLUE;

        public string to_label() {
            return this.to_string().down();
        }
    }

    public interface Speaker : Object {
        public abstract string speak();
    }

    public delegate int Operation(int a, int b);

    public errordomain AppError {
        BAD_INPUT,
        NOT_FOUND
    }

    public struct Point {
        public double x;
        public double y;
    }

    public abstract class Animal : Object, Speaker {
        public string name { get; construct set; }
        public int age { get; set; default = 0; }
        private static int count = 0;

        signal void renamed(string old_name);

        construct {
            count++;
        }

        public Animal(string name) {
            Object(name: name);
        }

        public virtual string speak() {
            return "%s says hello %d".printf(this.name, this.age + 1);
        }
    }

    public int square(int value) {
        return value * value;
    }

    public async void fetch_value(string? input) throws AppError {
        var numbers = new GLib.List<int>();
        string text = """triple "quoted" """;
        char letter = 'a';
        double ratio = 3.14e-2;
        int hex = 0xFF;
        string interpolated = @"Value: $(MAX_COUNT) ${hex}";
        unowned string weak_text = text;

        try {
            foreach (var item in new int[] {1, 2, 3, 4}) {
                if (item > 2 && input != null) {
                    continue;
                } else if (item == 3 || weak_text == null) {
                    break;
                }
                numbers.append(square(item));
            }
            yield;
        } catch (AppError e) {
            stderr.printf("%s\n", e.message);
        } finally {
            print("%s %c %f\n", interpolated, letter, ratio);
        }
        assert(numbers != null);
    }

    public static int main(string[] args) {
        var app = new Gtk.Application("org.example.app", ApplicationFlags.FLAGS_NONE);
        return app.run(args);
    }
}
