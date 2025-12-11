// Project: CoxElizabeth-FinalProject
// EID: ehc648
// Course: CS329E

import UIKit
import FirebaseAuth
import UserNotifications

class SettingsViewController: UIViewController {

    // connect this to "Signed in as someone@example.com" label
    @IBOutlet weak var emailLabel: UILabel!
    @IBOutlet weak var darkModeSwitch: UISwitch!
    @IBOutlet weak var prayerReminderSwitch: UISwitch!
    @IBOutlet weak var prayerTimePicker: UIDatePicker!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Request notification permission immediately
        requestNotificationPermission()
        
        updateEmailLabel()
        loadSettings()
        prayerTimePicker.isHidden = !prayerReminderSwitch.isOn
        
        // Load saved time if exists
        if let savedTime = UserDefaults.standard.object(forKey: "prayerReminderTime") as? Date {
            prayerTimePicker.date = savedTime
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        updateEmailLabel()
    }

    private func updateEmailLabel() {
        if let email = Auth.auth().currentUser?.email {
            emailLabel.text = "Signed in as \(email)"
        } else {
            emailLabel.text = "Not signed in"
        }
    }
    
    private func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if granted {
                print("Notification permission granted")
            } else {
                print("Notification permission denied")
                if let error = error {
                    print("Error: \(error.localizedDescription)")
                }
            }
        }
    }
    
    private func loadSettings() {
        // Load Dark Mode setting
        let isDarkMode = UserDefaults.standard.bool(forKey: "darkModeEnabled")
        darkModeSwitch.isOn = isDarkMode
        applyDarkMode(isDarkMode)
        
        // Load Prayer Reminder setting
        let reminderEnabled = UserDefaults.standard.bool(forKey: "prayerReminderEnabled")
        prayerReminderSwitch.isOn = reminderEnabled
        
        // Show/hide time picker based on saved state
        prayerTimePicker.isHidden = !reminderEnabled
    }
    
    @IBAction func darkModeSwitchChanged(_ sender: UISwitch) {
        let isOn = sender.isOn
        UserDefaults.standard.set(isOn, forKey: "darkModeEnabled")
        applyDarkMode(isOn)
    }
    
    @IBAction func prayerReminderSwitchChanged(_ sender: UISwitch) {
        let isOn = sender.isOn
        UserDefaults.standard.set(isOn, forKey: "prayerReminderEnabled")
        
        // Animate the time picker showing/hiding
        UIView.animate(withDuration: 0.3) {
            self.prayerTimePicker.isHidden = !isOn
        }

        if isOn {
            // Schedule notification
            schedulePrayerReminder()
            
            // Show confirmation
            let formatter = DateFormatter()
            formatter.timeStyle = .short
            let timeString = formatter.string(from: prayerTimePicker.date)
            
            showAlert(title: "Reminder Enabled",
                     message: "Daily prayer reminder will be sent at \(timeString)")
        } else {
            // Cancel notification
            cancelPrayerReminder()
            showAlert(title: "Reminder Disabled",
                     message: "Daily prayer reminders have been turned off")
        }
    }
    
    @IBAction func prayerTimeChanged(_ sender: UIDatePicker) {
        // Save the selected time
        UserDefaults.standard.set(sender.date, forKey: "prayerReminderTime")
        
        // Reschedule with new time if reminder is enabled
        if prayerReminderSwitch.isOn {
            schedulePrayerReminder()
            
            // Show confirmation
            let formatter = DateFormatter()
            formatter.timeStyle = .short
            let timeString = formatter.string(from: sender.date)
            
            showAlert(title: "Time Updated",
                     message: "Daily prayer reminder set for \(timeString)")
        }
    }
    
    private func applyDarkMode(_ enabled: Bool) {
        // Apply to all windows in the app
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            for window in windowScene.windows {
                window.overrideUserInterfaceStyle = enabled ? .dark : .light
            }
        }
    }
    
    private func schedulePrayerReminder(){
        // Remove any existing notifications first
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["dailyPrayerReminder"])
        
        // Create notification content
        let content = UNMutableNotificationContent()
        content.title = "Time to Pray 🙏"
        content.body = "Take a moment to connect with God through prayer."
        content.sound = .default
        content.badge = 1
        
        // Get the selected time
        let selectedTime: Date
        if let savedTime = UserDefaults.standard.object(forKey: "prayerReminderTime") as? Date {
            selectedTime = savedTime
        } else {
            // Default to current time on picker
            selectedTime = prayerTimePicker.date
        }
        
        // Extract hour and minute
        let calendar = Calendar.current
        let hour = calendar.component(.hour, from: selectedTime)
        let minute = calendar.component(.minute, from: selectedTime)
        
        // Create date components for trigger
        var dateComponents = DateComponents()
        dateComponents.hour = hour
        dateComponents.minute = minute
        
        // Create trigger that repeats daily
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        
        // Create the request
        let request = UNNotificationRequest(identifier: "dailyPrayerReminder",
                                           content: content,
                                           trigger: trigger)
        
        // Schedule the notification
        UNUserNotificationCenter.current().add(request) { error in
            DispatchQueue.main.async {
                if let error = error {
                    print("Error scheduling notification: \(error.localizedDescription)")
                } else {
                    let formatter = DateFormatter()
                    formatter.timeStyle = .short
                    let timeString = formatter.string(from: selectedTime)
                    print("Prayer reminder scheduled for \(timeString) daily")
                    
                    // Check what notifications are pending
                    UNUserNotificationCenter.current().getPendingNotificationRequests { requests in
                        print("Pending notifications: \(requests.count)")
                        for request in requests {
                            print("  - \(request.identifier)")
                        }
                    }
                }
            }
        }
    }
    
    private func cancelPrayerReminder() {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["dailyPrayerReminder"])
        print("🗑️ Prayer reminder cancelled")
    }
    
    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title,
                                      message: message,
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    @IBAction func logoutButtonTapped(_ sender: UIButton) {
        // Show confirmation alert first
        let confirmAlert = UIAlertController(title: "Log Out",
                                            message: "Are you sure you want to log out?",
                                            preferredStyle: .alert)
        
        confirmAlert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        confirmAlert.addAction(UIAlertAction(title: "Log Out", style: .destructive) { _ in
            self.performLogout()
        })
        
        present(confirmAlert, animated: true)
    }
    
    private func performLogout() {
        do {
            try Auth.auth().signOut()
            
            // Clear any saved settings if desired
            // UserDefaults.standard.removeObject(forKey: "prayerReminderEnabled")
            // UserDefaults.standard.removeObject(forKey: "prayerReminderTime")
            
            // Show login screen
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            if let loginVC = storyboard.instantiateViewController(withIdentifier: "LoginViewController") as? LoginViewController {
                loginVC.modalPresentationStyle = .fullScreen
                present(loginVC, animated: true, completion: nil)
            }
        } catch {
            showAlert(title: "Error",
                     message: "Could not log out. Please try again.")
        }
    }
    
}
