//
//  EditViewController.m
//  Tasky
//
//  Created by TaqieAllah on 02/04/2026.
//

#import "EditViewController.h"
#import "Task.h"
#import <UserNotifications/UserNotifications.h>


@interface EditViewController ()

@end

@implementation EditViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.desc.layer.borderWidth = 1.0;
    self.desc.layer.borderColor = [UIColor lightGrayColor].CGColor;
    self.desc.layer.cornerRadius = 8.0;
    
    self.datePicker.minimumDate = [NSDate date];
    
    if (self.task.date != nil) {
        self.datePicker.date = self.task.date;
    }
        
    self.name.text = self.task.name;
    self.desc.text = self.task.desc;
        
    if ([self.task.priority isEqualToString:@"low"]) {
        self.priority.selectedSegmentIndex = 0;
    } else if ([self.task.priority isEqualToString:@"med"]) {
        self.priority.selectedSegmentIndex = 1;
    } else if ([self.task.priority isEqualToString:@"high"]) {
        self.priority.selectedSegmentIndex = 2;
    }
        
    if ([self.task.status isEqualToString:@"todo"]) {
        self.status.selectedSegmentIndex = 0;
            
        [self.status setEnabled:YES forSegmentAtIndex:0];
        [self.status setEnabled:YES forSegmentAtIndex:1];
        [self.status setEnabled:YES forSegmentAtIndex:2];
            
    } else if ([self.task.status isEqualToString:@"doing"]) {
        self.status.selectedSegmentIndex = 1;
            
        [self.status setEnabled:NO forSegmentAtIndex:0];
        [self.status setEnabled:YES forSegmentAtIndex:1];
        [self.status setEnabled:YES forSegmentAtIndex:2];
            
    } else if ([self.task.status isEqualToString:@"done"]) {
        self.status.selectedSegmentIndex = 2;
            
        [self.status setEnabled:NO forSegmentAtIndex:0];
        [self.status setEnabled:NO forSegmentAtIndex:1];
        [self.status setEnabled:YES forSegmentAtIndex:2];
    }
}


- (IBAction)saveTask:(id)sender {
    if (self.name.text.length == 0) {
        UIAlertController *alert =[UIAlertController alertControllerWithTitle:@"Error" message:@"Please enter the task name" preferredStyle:UIAlertControllerStyleAlert];
            
        [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
            
        [self presentViewController:alert animated:YES completion:nil];
        return;
    }
        
    self.task.name = self.name.text;
    self.task.desc = self.desc.text;
    self.task.date = self.datePicker.date;
        
    switch (self.priority.selectedSegmentIndex) {
        case 0:
            self.task.priority = @"low";
            break;
        case 1:
            self.task.priority = @"med";
            break;
        case 2:
            self.task.priority = @"high";
            break;
        default:
            self.task.priority = @"med";
            break;
    }
        
    switch (self.status.selectedSegmentIndex) {
        case 0:
            self.task.status = @"todo";
            break;
        case 1:
            self.task.status = @"doing";
            break;
        case 2:
            self.task.status = @"done";
            break;
        default:
            self.task.status = @"todo";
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
        
    for (int i = 0; i < tasks.count; i++) {
        Task *oldTask = tasks[i];
        if ([oldTask.taskId isEqualToString:self.task.taskId]) {
            tasks[i] = self.task;
            break;
        }
    }
        
    NSData *data = [NSKeyedArchiver archivedDataWithRootObject:tasks];
    [defaults setObject:data forKey:@"tasks"];
    [defaults synchronize];
    
    [[UNUserNotificationCenter currentNotificationCenter] removePendingNotificationRequestsWithIdentifiers:@[self.task.taskId]];

    [self schedualNotification:self.task];
    
    [self.delegate didUpdateTask];
        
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
