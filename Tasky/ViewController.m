//
//  ViewController.m
//  Tasky
//
//  Created by TaqieAllah on 01/04/2026.
//

#import "ViewController.h"
#import "Task.h"
#import "AddTaskView.h"
#import "EditViewController.h"

@interface ViewController ()

@end

@implementation ViewController


- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.todoTableView.delegate = self;
    self.todoTableView.dataSource = self;
    self.todoSearchBar.delegate = self;
    self.tasks = [NSMutableArray array];
    self.filteredTasks = [NSMutableArray array];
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

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self loadTasks];
    [self filterTasks];
}

- (void)didAddTask {
    [self loadTasks];
    [self filterTasks];
}

-(void)didUpdateTask{
    [self loadTasks];
    [self filterTasks];
}

- (void)filterTasks {
    
    NSMutableArray *filter = [NSMutableArray array];
    
    NSPredicate *statusFilter = [NSPredicate predicateWithFormat:@"status == %@", @"todo"];
    [filter addObject:statusFilter];
    
    if (self.filterSegment.selectedSegmentIndex != 0) {
        NSString *selectedPriority;
        
        switch (self.filterSegment.selectedSegmentIndex) {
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
    
    if (self.todoSearchBar.text.length > 0) {
        NSPredicate *searchFilter = [NSPredicate predicateWithFormat:@"name CONTAINS[cd] %@", self.todoSearchBar.text];
        [filter addObject:searchFilter];
    }
    
    NSPredicate *final = [NSCompoundPredicate andPredicateWithSubpredicates:filter];
    self.filteredTasks = [[self.tasks filteredArrayUsingPredicate:final] mutableCopy];
    
    [self.todoTableView reloadData];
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


- (IBAction)addTask:(id)sender {
    AddTaskView *vc = [self.storyboard instantiateViewControllerWithIdentifier: @"addTaskVC"];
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
