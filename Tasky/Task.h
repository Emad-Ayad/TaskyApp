//
//  Task.h
//  Tasky
//
//  Created by TaqieAllah on 01/04/2026.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface Task : NSObject <NSCoding>

@property NSString *taskId;
@property NSString *name ;
@property NSString *desc ;
@property NSString *priority ;
@property NSString *status ;
@property NSDate *date ;


@end

NS_ASSUME_NONNULL_END
