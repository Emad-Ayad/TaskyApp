//
//  ViewController.h
//  Tasky
//
//  Created by TaqieAllah on 01/04/2026.
//

#import <UIKit/UIKit.h>
#import "AddTaskView.h"
#import "EditViewController.h"

@interface ViewController : UIViewController<UITableViewDelegate,UITableViewDataSource,AddTaskViewDelegate,EditTaskDelegate,UISearchBarDelegate>
@property NSMutableArray *tasks;
@property (weak, nonatomic) IBOutlet UISearchBar *todoSearchBar;
@property (weak, nonatomic) IBOutlet UITableView *todoTableView;
@property (weak, nonatomic) IBOutlet UISegmentedControl *filterSegment;
@property NSMutableArray *filteredTasks;


- (IBAction)filterPeriority:(id)sender;

- (IBAction)addTask:(id)sender;


@end

