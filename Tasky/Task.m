//
//  Task.m
//  Tasky
//
//  Created by TaqieAllah on 01/04/2026.
//

#import "Task.h"


@implementation Task

-(void) encodeWithCoder:(NSCoder *)coder{
    [coder encodeObject:self.taskId forKey:@"taskId"];
    [coder encodeObject:self.name forKey:@"name"];
    [coder encodeObject:self.desc forKey:@"desc"];
    [coder encodeObject:self.priority forKey:@"priority"];
    [coder encodeObject:self.status forKey:@"status"];
    [coder encodeObject:self.date forKey:@"date"];
}

-(instancetype) initWithCoder:(NSCoder *)coder{
    self = [super init];
    self.taskId = [coder decodeObjectForKey:@"taskId"];
    self.name = [coder decodeObjectForKey:@"name"];
    self.desc = [coder decodeObjectForKey:@"desc"];
    self.priority = [coder decodeObjectForKey:@"priority"];
    self.status = [coder decodeObjectForKey:@"status"];
    self.date = [coder decodeObjectForKey:@"date"];
    return self ;
}

@end

