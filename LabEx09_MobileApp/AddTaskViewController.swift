import UIKit
import CoreData

class AddTaskViewController: UIViewController {

    @IBOutlet weak var taskNameTextField: UITextField!

    @IBAction func saveAndNavigate(_ sender: UIButton) {
        guard let text = taskNameTextField.text?.trimmingCharacters(in: .whitespaces), !text.isEmpty else {
            return
        }
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        let context = appDelegate.persistentContainer.viewContext
        let task = NSEntityDescription.insertNewObject(forEntityName: "Task", into: context)
        task.setValue(text, forKey: "name")
        appDelegate.saveContext()
        performSegue(withIdentifier: "showTaskList", sender: nil)
    }
}
