// Project: CoxElizabeth-FinalProject
// EID: ehc648
// Course: CS329E

import UIKit

class HomeViewController: UIViewController {

    @IBOutlet weak var contentView: UIView!  // The white/background box with verse + buttons
    @IBOutlet weak var findChurchButton: UIButton!
    @IBOutlet weak var campusMinistriesButton: UIButton!
    @IBOutlet weak var learnAboutGodButton: UIButton!
    @IBOutlet weak var openJournalButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Round the content box
        contentView.layer.cornerRadius = 16
        contentView.clipsToBounds = true
        
        // Round all buttons
        styleButton(findChurchButton)
        styleButton(campusMinistriesButton)
        styleButton(learnAboutGodButton)
        styleButton(openJournalButton)
    }
    
    private func styleButton(_ button: UIButton) {
        button.layer.cornerRadius = 12
        button.clipsToBounds = true
    }
    
    @IBAction func findChurchButtonTapped(_ sender: UIButton) {
        tabBarController?.selectedIndex = 1   // Gather tab
    }

    @IBAction func campusMinistriesButtonTapped(_ sender: UIButton) {
        tabBarController?.selectedIndex = 1   // also Gather (we’ll use a segment later)
    }

    @IBAction func learnAboutGodButtonTapped(_ sender: UIButton) {
        tabBarController?.selectedIndex = 2   // Learn tab
    }

    @IBAction func openJournalButtonTapped(_ sender: UIButton) {
        tabBarController?.selectedIndex = 3   // Journal tab
    }
}
