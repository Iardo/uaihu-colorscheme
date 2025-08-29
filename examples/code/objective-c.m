// comment
/* block comment */
#import <Foundation/Foundation.h>
#import "Local.h"

#define MAX_COUNT 10

typedef NS_ENUM(NSInteger, Color) {
    ColorRed,
    ColorGreen,
};

@protocol Speaker <NSObject>
- (NSString *)speak;
@end

@interface Animal : NSObject <Speaker>
@property (nonatomic, copy) NSString *name;
@property (nonatomic, assign) NSInteger age;
+ (instancetype)animalWithName:(NSString *)name;
@end

@implementation Animal

+ (instancetype)animalWithName:(NSString *)name {
    Animal *animal = [[Animal alloc] init];
    animal.name = name;
    return animal;
}

- (NSString *)speak {
    return [NSString stringWithFormat:@"%@ says hello %ld", self.name, (long)self.age];
}

@end

int main(int argc, const char *argv[]) {
    @autoreleasepool {
        Animal *animal = [Animal animalWithName:@"Rex"];
        NSArray<NSNumber *> *numbers = @[@1, @2, @3.5, @YES];
        NSDictionary *map = @{@"key": @"value"};
        char letter = 'a';
        __weak typeof(animal) weak_animal = animal;
        void (^block)(NSInteger) = ^(NSInteger value) {
            NSLog(@"%ld", (long)value * 2);
        };

        @try {
            for (NSNumber *item in numbers) {
                if ([item integerValue] > 2 && weak_animal != nil) continue;
            }
            block(MAX_COUNT);
        } @catch (NSException *exception) {
            NSLog(@"%@", exception.reason);
        } @finally {
            NSLog(@"%@ %@", [animal speak], map);
        }
    }
    return 0;
}
