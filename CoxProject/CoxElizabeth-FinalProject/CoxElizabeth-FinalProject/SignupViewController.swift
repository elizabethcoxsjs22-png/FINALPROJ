// Project: CoxElizabeth-FinalProject
// EID: ehc648
// Course: CS329E

import UIKit
import FirebaseAuth

class SignupViewController: UIViewController {

    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var confirmPasswordTextField: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Configure password fields
        passwordTextField.autocorrectionType = .no
        passwordTextField.autocapitalizationType = .none
        passwordTextField.isSecureTextEntry = true
        passwordTextField.textContentType = .none
        
        confirmPasswordTextField.autocorrectionType = .no
        confirmPasswordTextField.autocapitalizationType = .none
        confirmPasswordTextField.isSecureTextEntry = true
        confirmPasswordTextField.textContentType = .newPassword
        
        // Also good to configure email field
        emailTextField.autocorrectionType = .no
        emailTextField.autocapitalizationType = .none
        emailTextField.keyboardType = .emailAddress
        emailTextField.textContentType = .emailAddress
    }
    
    private func showMainApp() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let tabBarVC = storyboard.instantiateViewController(withIdentifier: "MainTabBarController") as? UITabBarController {
            tabBarVC.modalPresentationStyle = .fullScreen
            present(tabBarVC, animated: true, completion: nil)
        }
    }

    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        present(alert, animated: true, completion: nil)
    }
    
    @IBAction func createAccountButtonTapped(_ sender: UIButton) {
        guard
            let name = nameTextField.text,
            let email = emailTextField.text,
            let password = passwordTextField.text,
            let confirmPassword = confirmPasswordTextField.text
        else {
            showAlert(title: "Error", message: "Please fill out all fields.")
            return
        }
        
        // Basic validation
        if email.isEmpty || password.isEmpty || confirmPassword.isEmpty {
            showAlert(title: "Missing Info", message: "Please enter email and password.")
            return
        }
        
        if password != confirmPassword {
            showAlert(title: "Passwords Don't Match", message: "Please make sure both passwords are the same.")
            return
        }
        
        if password.count < 6 {
            showAlert(title: "Weak Password", message: "Password must be at least 6 characters.")
            return
        }
        
        // this verifies that everyone who uses this is affiliated with UT
        if !email.lowercased().hasSuffix("utexas.edu") {
            showAlert(title: "Email Error", message: "Please use a utexas.edu email.")
            return
        }

        // Create user in Firebase
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] result, error in
            guard let self = self else { return }
            
            if let error = error {
                self.showAlert(title: "Signup Failed", message: error.localizedDescription)
            } else {
                // Optionally we could save 'name' in Firestore later.
                // For now, just show the main app.
                self.showMainApp()
            }
        }
    }

    @IBAction func backToLoginButtonTapped(_ sender: UIButton) {
        dismiss(animated: true, completion: nil)
    }
}
