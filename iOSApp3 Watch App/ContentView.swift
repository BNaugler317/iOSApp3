// task mangager app
import SwiftUI

struct TaskItem: Identifiable {
    let id = UUID()
    var name: String
    var isCompleted = false
    var createdAt = Date()
    var completedAt: Date?
}

struct ContentView: View {
    
    // Stores the text entered by the user
    @State private var newTask = ""
    
    // Stores all tasks
    @State private var tasks: [TaskItem] = []
    
    // shows and hides the add new task and add task buttons
    @State private var showAddTask = false
    
    var body: some View {
        
            List {
                // swipable add task section
                Button(showAddTask ? "Hide Add Task" : "Add Task") {
                    showAddTask.toggle()
                }
                
                if showAddTask {
                    TextField("New Task", text: $newTask)
                    
                    Button("Add Task") {
                        if !newTask.isEmpty {
                            let task = TaskItem(name: newTask)
                            tasks.append(task)
                            newTask = ""
                            showAddTask = false
                        }
                    }
                }
                // Displays the list of tasks
                    ForEach(tasks.indices, id: \.self) { index in
                        
                        HStack {
                            
                            // Task name
                            Text(tasks[index].name)
                            
                            //displays time it took to complete task
                            if let completed = tasks[index].completedAt {
                                let timeElapsed =  Int(completed.timeIntervalSince(tasks[index].createdAt))
                                Text(formattedTime(from: timeElapsed))
                                     .font(.caption2)
                            }
                            Spacer()
                            
                            // Completion button
                            Button(tasks[index].isCompleted ? "✓" : "✗") {
                                
                                tasks[index].isCompleted.toggle()
                                
                                // Saves completion time
                                if tasks[index].isCompleted {
                                    tasks[index].completedAt = Date()
                                } else {
                                    tasks[index].completedAt = nil
                                }
                            }
                        }
                    }
                    .onDelete(perform: deleteTasks)
            }
            .padding()
    }
    
    // Deletes tasks from the list
    func deleteTasks(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
    }
}

#Preview {
    ContentView()
}
