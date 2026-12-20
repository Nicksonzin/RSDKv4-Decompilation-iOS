#ifdef __APPLE__

#import <Foundation/Foundation.h>
#include <string>
#include "cocoaHelpers.hpp"

const char* getResourcesPath(void)
{
    @autoreleasepool
    {
        NSArray *paths = NSSearchPathForDirectoriesInDomains(NSApplicationSupportDirectory, NSUserDomainMask, YES);
        NSString *applicationSupportDirectory = [paths firstObject];
        
        return (char*)[applicationSupportDirectory UTF8String];
    }
}
const char* getDocumentsPath(void)
{
    static std::string documentsPath;
    @autoreleasepool
    {
        NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
        NSString *documentsDirectory = [paths firstObject];
        documentsPath = documentsDirectory ? std::string([documentsDirectory UTF8String]) : std::string();
    }
    return documentsPath.c_str();
}

#endif
