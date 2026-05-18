//
//  DoingViewController.h
//  Tasky
//
//  Created by TaqieAllah on 02/04/2026.
//

#import <UIKit/UIKit.h>
#import "EditViewController.h"


NS_ASSUME_NONNULL_BEGIN

@interface DoingViewController : UIViewController <UITableViewDelegate,UITableViewDataSource,UISearchBarDelegate,EditTaskDelegate>
@property (weak, nonatomic) IBOutlet UISearchBar *doingSearchBar;
@property (weak, nonatomic) IBOutlet UITableView *doingTableView;
@property (weak, nonatomic) IBOutlet UISegmentedControl *doingSegmentBar;
@property NSMutableArray *tasks;
@property NSMutableArray *filteredTasks;


- (IBAction)filterPeriority:(id)sender;

@end

NS_ASSUME_NONNULL_END
