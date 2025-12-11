// Project: CoxElizabeth-FinalProject
// EID: ehc648
// Course: CS329E

import UIKit

class JournalViewController: UIViewController {
    
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var textView: UITextView!
    @IBOutlet weak var saveButton: UIButton!
    @IBOutlet weak var deleteButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        loadJournalEntry()
        updateDateLabel()
        
        textView.delegate = self
    }
    
    private func updateDateLabel() {
        let formatter = DateFormatter()
        formatter.dateStyle = .full
        dateLabel.text = formatter.string(from: Date())
    }
    
    private func loadJournalEntry() {
        if let savedText = UserDefaults.standard.string(forKey: "journalEntry"), !savedText.isEmpty {
            textView.text = savedText
            textView.textColor = .label  // normal text color
        } else {
            // show placeholder
            textView.text = "Write your prayers, thoughts, reflections, and more..."
            textView.textColor = .systemGray
        }
    }
    
    @IBAction func saveEntryTapped(_ sender: UIButton) {
        // Don't save if it's just the placeholder text
        let text = textView.text ?? ""
        if text.isEmpty || textView.textColor == .systemGray {
            let alert = UIAlertController(
                title: "Empty Entry",
                message: "Please write something before saving.",
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            present(alert, animated: true, completion: nil)
            return
        }
        
        UserDefaults.standard.set(text, forKey: "journalEntry")
        
        let alert = UIAlertController(
            title: "Saved",
            message: "Your journal entry has been saved.",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        present(alert, animated: true, completion: nil)
    }
    
    @IBAction func deleteButtonTapped(_ sender: UIButton) {
        let alert = UIAlertController(
            title: "Delete Entry?",
            message: "Are you sure you want to delete this journal entry? This cannot be undone.",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        alert.addAction(UIAlertAction(title: "Delete", style: .destructive, handler: { _ in
            self.textView.text = ""
            UserDefaults.standard.removeObject(forKey: "journalEntry")
        }))
        
        present(alert, animated: true, completion: nil)
    }
}
    
extension JournalViewController: UITextViewDelegate {
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == .systemGray {
            textView.text = ""
            textView.textColor = .label
        }
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
            textView.text = "Write your prayers, thoughts, reflections, and more..."
            textView.textColor = .systemGray
        }
    }
}
