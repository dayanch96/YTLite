// Run on a Mac from the repo root:
// clang -fobjc-arc -framework Foundation Utils/YTLPlaybackOptions.m Tests/YTLPlaybackOptionsTest.m -o /tmp/ytltest && /tmp/ytltest
#import "../Utils/YTLPlaybackOptions.h"

static void check(NSString *name, NSString *got, NSString *want) {
    if (got == want || [got isEqualToString:want]) return;
    NSLog(@"FAIL %@: got %@, want %@", name, got, want);
    exit(1);
}

int main(void) {
    @autoreleasepool {
        NSArray *labels = @[@"144p", @"360p", @"720p60", @"1080p60"];
        check(@"default leaves quality alone", YTLQualityLabel(0, @"1080p60", labels), nil);
        check(@"nothing loaded yet", YTLQualityLabel(1, nil, @[]), nil);
        check(@"nothing loaded yet, fixed quality", YTLQualityLabel(11, nil, @[]), nil);
        check(@"best", YTLQualityLabel(1, @"1080p60", labels), @"1080p60");
        check(@"exact match", YTLQualityLabel(11, @"1080p60", labels), @"360p");
        check(@"same height, other frame rate", YTLQualityLabel(9, @"1080p60", labels), @"720p60");
        check(@"above the best", YTLQualityLabel(2, @"1080p60", labels), @"1080p60");
        check(@"closest", YTLQualityLabel(10, @"1080p60", labels), @"360p");
        NSLog(@"OK");
    }
    return 0;
}
