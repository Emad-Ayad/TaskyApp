//
//  AddTaskView.m
//  Tasky
//
//  Created by TaqieAllah on 01/04/2026.
//

#import "AddTaskView.h"
#import "Task.h"
#import <UserNotifications/UserNotifications.h>

@interface AddTaskView ()

@end

@implementation AddTaskView

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.priority.selectedSegmentIndex = 1;
    self.status.selectedSegmentIndex = 0;
    
    self.taskDesc.layer.borderWidth = 1.0;
    self.taskDesc.layer.borderColor = [UIColor lightGrayColor].CGColor;
    self.taskDesc.layer.cornerRadius = 8.0;
    
    self.datePicker.minimumDate = [NSDate date];
}



- (IBAction)addTask:(id)sender {
    if (self.taskName.text.length == 0) {
        UIAlertController *alert = 
        [UIAlertController alertControllerWithTitle:@"Error" message:@"Please enter the task name" preferredStyle:UIAlertControllerStyleAlert];
            
        [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
            
        [self presentViewController:alert animated:YES completion:nil];
        return;
    }
    
    Task *task = [Task new];
    task.taskId = [[NSUUID UUID] UUIDString];
    task.name = self.taskName.text;
    task.desc = self.taskDesc.text;
    task.date = self.datePicker.date;
    
    
    switch (self.priority.selectedSegmentIndex) {
        case 0:
            task.priority = @"low";
            break;
        case 1:
            task.priority = @"med";
            break;
        case 2:
            task.priority = @"high";
            break;
        default:
            task.priority = @"med";
            break;
    }
    
    switch (self.status.selectedSegmentIndex) {
        case 0:
            task.status = @"todo";
            break;
        case 1:
            task.status = @"doing";
            break;
        case 2:
            task.status = @"done";
            break;
        default:
            task.status = @"todo";
            break;
    }
    
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    NSData *savedData = [defaults objectForKey:@"tasks"];

    NSMutableArray *tasks = [NSMutableArray array];

    if (savedData != nil) {
        NSArray *oldTasks = [NSKeyedUnarchiver unarchiveObjectWithData:savedData];
        if (oldTasks != nil) {
            [tasks addObjectsFromArray:oldTasks];
        }
    }

    [tasks addObject:task];

    NSData *data = [NSKeyedArchiver archivedDataWithRootObject:tasks];
    [defaults setObject:data forKey:@"tasks"];
    [defaults synchronize];
    
    [self.delegate didAddTask];
    [self schedualNotification:task];

    [self dismissViewControllerAnimated:YES completion:nil];
    
    	
}

-(void)schedualNotification:(Task *) task{
    if (task.date == nil) {
        return;
    }
    UNMutableNotificationContent *content = [[UNMutableNotificationContent alloc] init];
    content.title = @"Task reminder";
    content.body = task.name;
    content.sound = [UNNotificationSound defaultSound];
    
    NSDateComponents *components = [[NSCalendar currentCalendar] components:(NSCalendarUnitYear |NSCalendarUnitMonth |NSCalendarUnitDay |NSCalendarUnitHour |NSCalendarUnitMinute)fromDate:task.date];
        
    UNCalendarNotificationTrigger *trigger = [UNCalendarNotificationTrigger triggerWithDateMatchingComponents:components repeats:NO];
    UNNotificationRequest *request =[UNNotificationRequest requestWithIdentifier:task.taskId content:content trigger:trigger];
    [[UNUserNotificationCenter currentNotificationCenter] addNotificationRequest:request withCompletionHandler:nil];
}

@end
