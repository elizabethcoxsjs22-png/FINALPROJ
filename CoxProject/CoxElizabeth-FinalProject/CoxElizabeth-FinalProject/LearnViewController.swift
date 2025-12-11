// Project: CoxElizabeth-FinalProject
// EID: ehc648
// Course: CS329E

import UIKit

class LearnViewController: UIViewController {

    @IBOutlet var godView: UIView!
    @IBOutlet var jesusView: UIView!
    @IBOutlet var bibleView: UIView!
    @IBOutlet var bibleStoryView: UIView!
    @IBOutlet var bibleTrustView: UIView!
    @IBOutlet var resourcesView: UIView!

    override func viewDidLoad() {
        super.viewDidLoad()
        setupScrollView()
    }

    private func setupScrollView() {
        // 1. Create the scroll view and stack view
        let scrollView = UIScrollView()
        let stackView = UIStackView()

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        stackView.translatesAutoresizingMaskIntoConstraints = false

        stackView.axis = .vertical
        stackView.spacing = 20

        view.addSubview(scrollView)
        scrollView.addSubview(stackView)

        // 2. Pin scroll view to edges of the main view
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            stackView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            stackView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            stackView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            stackView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
        ])

        // 3. Add your views to the stack
        for viewSection in [godView, jesusView, bibleView, bibleStoryView, bibleTrustView, resourcesView] {
            if let section = viewSection {
                stackView.addArrangedSubview(section)
            }
        }
    }
}
