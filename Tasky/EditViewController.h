//
//  EditViewController.h
//  Tasky
//
//  Created by TaqieAllah on 02/04/2026.
//

#import <UIKit/UIKit.h>
#import "Task.h"

NS_ASSUME_NONNULL_BEGIN

@protocol EditTaskDelegate <NSObject>
- (void)didUpdateTask;
@end

@interface EditViewController : UIViewController
@property (weak, nonatomic) IBOutlet UITextField *name;
@property (weak, nonatomic) IBOutlet UITextView *desc;
@property (weak, nonatomic) IBOutlet UISegmentedControl *priority;
@property (weak, nonatomic) IBOutlet UISegmentedControl *status;
@property Task *task;
@property (weak, nonatomic) IBOutlet UIDatePicker *datePicker;
@property id <EditTaskDelegate> delegate ;
- (IBAction)saveTask:(id)sender;

@end

NS_ASSUME_NONNULL_END
