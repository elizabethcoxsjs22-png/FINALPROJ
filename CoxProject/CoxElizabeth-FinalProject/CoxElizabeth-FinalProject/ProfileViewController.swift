// Project: CoxElizabeth-FinalProject
// EID: ehc648
// Course: CS329E

import UIKit

class ProfileViewController: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    @IBOutlet weak var profileImageView: UIImageView!
    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var churchTextField: UITextField!
    @IBOutlet weak var ministryTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Load saved profile
        loadProfile()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        // Make image view circular AFTER layout
        profileImageView.layer.cornerRadius = profileImageView.frame.width / 2
        profileImageView.clipsToBounds = true
        profileImageView.contentMode = .scaleAspectFill
    }
    
    @IBAction func changePhotoTapped(_ sender: UIButton) {
        let alert = UIAlertController(title: "Choose Photo Source", message: nil, preferredStyle: .actionSheet)
        
        // Camera option
        if UIImagePickerController.isSourceTypeAvailable(.camera) {
            alert.addAction(UIAlertAction(title: "Camera", style: .default, handler: { _ in
                self.presentImagePicker(sourceType: .camera)
            }))
        }
        
        // Photo Library option
        alert.addAction(UIAlertAction(title: "Photo Library", style: .default, handler: { _ in
            self.presentImagePicker(sourceType: .photoLibrary)
        }))
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        
        present(alert, animated: true, completion: nil)
    }
    
    private func presentImagePicker(sourceType: UIImagePickerController.SourceType) {
        let picker = UIImagePickerController()
        picker.delegate = self
        picker.sourceType = sourceType
        picker.allowsEditing = true
        present(picker, animated: true, completion: nil)
    }
    
    // Called when user picks an image
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        picker.dismiss(animated: true, completion: nil)
        
        if let editedImage = info[.editedImage] as? UIImage {
            profileImageView.image = editedImage
        } else if let originalImage = info[.originalImage] as? UIImage {
            profileImageView.image = originalImage
        }
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func saveProfileTapped(_ sender: UIButton) {
        let name = nameTextField.text ?? ""
        let church = churchTextField.text ?? ""
        let ministry = ministryTextField.text ?? ""
        let key = "profileImageData"
        
        // Save text data
        UserDefaults.standard.set(name, forKey: "profileName")
        UserDefaults.standard.set(church, forKey: "profileChurch")
        UserDefaults.standard.set(ministry, forKey: "profileMinistry")
        
        // Save image
        if let image = profileImageView.image,
           let imageData = image.jpegData(compressionQuality: 0.8) {
            UserDefaults.standard.set(imageData, forKey: "profileImageData")
        }
        
        // Show confirmation
        let alert = UIAlertController(title: "Saved!", message: "Your profile has been saved.", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        present(alert, animated: true, completion: nil)
    }
    
    private func loadProfile() {
        // Load text data
        if let name = UserDefaults.standard.string(forKey: "profileName") {
            nameTextField.text = name
        }
        if let church = UserDefaults.standard.string(forKey: "profileChurch") {
            churchTextField.text = church
        }
        if let ministry = UserDefaults.standard.string(forKey: "profileMinistry") {
            ministryTextField.text = ministry
        }
        
        // Load image
        if let imageData = UserDefaults.standard.data(forKey: "profileImageData"),
           let image = UIImage(data: imageData) {
            profileImageView.image = image
        }
    }
}
