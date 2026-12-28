#import "YTLPlaybackOptions.h"

NSArray<NSString *> *YTLSpeeds(void) {
    return @[@"0.25", @"0.5", @"0.75", @"1.0", @"1.25", @"1.5", @"1.75", @"2.0", @"3.0", @"4.0", @"5.0"];
}

NSArray<NSString *> *YTLFixedQualities(void) {
    return @[@"2160p60", @"2160p", @"1440p60", @"1440p", @"1080p60", @"1080p", @"720p60", @"720p", @"480p", @"360p"];
}

NSString *YTLQualityLabel(NSInteger index, NSString *bestLabel, NSArray<NSString *> *availableLabels) {
    if (index <= 0 || !bestLabel) return nil;
    if (index == 1) return bestLabel;

    NSString *wanted = YTLFixedQualities()[index - 2];
    if ([availableLabels containsObject:wanted]) return wanted;

    // integerValue reads the digits before the "p": 1080 for "1080p60"
    NSString *closest = bestLabel;
    NSInteger smallestDifference = NSIntegerMax;
    for (NSString *label in availableLabels) {
        NSInteger difference = labs(label.integerValue - wanted.integerValue);
        if (difference < smallestDifference) {
            smallestDifference = difference;
            closest = label;
        }
    }
    return closest;
}
