#import "URLs.h"

@interface __NSCFLocalSessionTask : NSObject
@end

%hook __NSCFLocalSessionTask
- (void)_onqueue_resume {
    // Grab request URL
    NSURLRequest *request =  [self valueForKey:@"_originalRequest"];
    NSURL *requestURL = request.URL;
    NSString *requestString = requestURL.absoluteString;

    // Drop blocked URLs
    for (NSString *blockedUrl in blockedUrls) {
        if ([requestString containsString:blockedUrl]) {
            return;
        }
    }
    %orig;
}
%end
