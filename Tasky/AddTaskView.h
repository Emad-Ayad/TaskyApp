//
//  AddTaskView.h
//  Tasky
//
//  Created by TaqieAllah on 01/04/2026.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol AddTaskViewDelegate <NSObject>
- (void)didAddTask;
@end

@interface AddTaskView : UIViewController
@property (weak, nonatomic) IBOutlet UITextField *taskName;
@property (weak, nonatomic) IBOutlet UITextView *taskDesc;
@property (weak, nonatomic) IBOutlet UISegmentedControl *priority;
@property (weak, nonatomic) IBOutlet UISegmentedControl *status;
@property (weak, nonatomic) IBOutlet UIDatePicker *datePicker;

@property id<AddTaskViewDelegate> delegate;
- (IBAction)addTask:(id)sender;

@end

NS_ASSUME_NONNULL_END
