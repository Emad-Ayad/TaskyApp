//
//  DoingViewController.m
//  Tasky
//
//  Created by TaqieAllah on 02/04/2026.
//

#import "DoingViewController.h"
#import "Task.h"
#import "EditViewController.h"

@interface DoingViewController ()

@end

@implementation DoingViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.doingTableView.delegate = self;
    self.doingTableView.dataSource = self;
    self.doingSearchBar.delegate = self;
    self.tasks = [NSMutableArray array];
    self.filteredTasks = [NSMutableArray array];
    [self loadTasks];
    [self filterTasks];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self loadTasks];
    [self filterTasks];
}

-(void)didUpdateTask{
    [self loadTasks];
    [self filterTasks];
}

- (void)loadTasks {
    NSData *savedData = [[NSUserDefaults standardUserDefaults] objectForKey:@"tasks"];
    
    if (savedData != nil) {
        self.tasks = [[NSKeyedUnarchiver unarchiveObjectWithData:savedData] mutableCopy];
    } else {
        self.tasks = [NSMutableArray array];
    }
}


- (void)filterTasks {
    
    NSMutableArray *filter = [NSMutableArray array];
    
    NSPredicate *statusFilter = [NSPredicate predicateWithFormat:@"status == %@", @"doing"];
    [filter addObject:statusFilter];
    
    if (self.doingSegmentBar.selectedSegmentIndex != 0) {
        NSString *selectedPriority;
        
        switch (self.doingSegmentBar.selectedSegmentIndex) {
            case 1:
                selectedPriority = @"low";
                break;
            case 2:
                selectedPriority = @"med";
                break;
            case 3:
                selectedPriority = @"high";
                break;
            default:
                selectedPriority = @"";
                break;
        }
        
        NSPredicate *priorityFilter = [NSPredicate predicateWithFormat:@"priority == %@", selectedPriority];
        [filter addObject:priorityFilter];
    }
    
    if (self.doingSearchBar.text.length > 0) {
        NSPredicate *searchFilter = [NSPredicate predicateWithFormat:@"name CONTAINS[cd] %@", self.doingSearchBar.text];
        [filter addObject:searchFilter];
    }
    
    NSPredicate *final = [NSCompoundPredicate andPredicateWithSubpredicates:filter];
    self.filteredTasks = [[self.tasks filteredArrayUsingPredicate:final] mutableCopy];
    
    [self.doingTableView reloadData];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.filteredTasks.count;;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"cell"];
    
    if (cell == nil) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:@"cell"];
    }
    
    Task *task = self.filteredTasks[indexPath.row];
    cell.textLabel.text = task.name;
    cell.detailTextLabel.text = task.desc;

    
    if ([task.priority isEqualToString:@"low"]) {
            cell.imageView.image = [UIImage imageNamed:@"low"];
        } else if ([task.priority isEqualToString:@"med"]) {
            cell.imageView.image = [UIImage imageNamed:@"med"];
        } else if ([task.priority isEqualToString:@"high"]) {
            cell.imageView.image = [UIImage imageNamed:@"high"];
        }
    return cell;
}



- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath {
    return YES;
}



- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    
    if (editingStyle == UITableViewCellEditingStyleDelete) {
        
        Task *deletedTask = self.filteredTasks[indexPath.row];
        [self.tasks removeObject:deletedTask];
        
        NSData *data = [NSKeyedArchiver archivedDataWithRootObject:self.tasks];
        [[NSUserDefaults standardUserDefaults] setObject:data forKey:@"tasks"];
        [[NSUserDefaults standardUserDefaults] synchronize];
        
        [self filterTasks];
    }
}

-(void) tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
        
    Task *selectedTask = self.filteredTasks[indexPath.row];
    EditViewController *vc = [self.storyboard instantiateViewControllerWithIdentifier:@"editTaskVC"];
    vc.task = selectedTask;
    vc.delegate = self;
    [self presentViewController:vc animated:YES completion:nil];

}


- (IBAction)filterPeriority:(id)sender {
    [self filterTasks];
}

-(void)searchBar:(UISearchBar *)searchBar textDidChange:(NSString *)searchText{
    [self filterTasks];
}

@end
