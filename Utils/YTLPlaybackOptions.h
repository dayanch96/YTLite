#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

// The saved "autoSpeedIndex" / "speedIndex" / quality settings are positions in these lists: only append.
NSArray<NSString *> *YTLSpeeds(void);
NSArray<NSString *> *YTLFixedQualities(void);

// index: 0 = YouTube's default, 1 = best available, 2+ = YTLFixedQualities()[index - 2].
// Returns nil when the quality must be left alone.
NSString *_Nullable YTLQualityLabel(NSInteger index, NSString *_Nullable bestLabel, NSArray<NSString *> *availableLabels);

NS_ASSUME_NONNULL_END
