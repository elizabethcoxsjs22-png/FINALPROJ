// Project: CoxElizabeth-FinalProject
// EID: ehc648
// Course: CS329E

import UIKit
import MapKit

class GatherViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    @IBOutlet weak var segmentedControl: UISegmentedControl!
    @IBOutlet weak var mapView: MKMapView!
    @IBOutlet weak var tableView: UITableView!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Ministries first
        segmentedControl.selectedSegmentIndex = 0
        mapView.isHidden = true          // hide churches map
        tableView.isHidden = false       // show ministries list
        
        //make table work
        tableView.dataSource = self
        tableView.delegate = self
        
        // lets user zoom
        mapView.isZoomEnabled = true
        mapView.isScrollEnabled = true
        mapView.isPitchEnabled = true
        mapView.isRotateEnabled = true
        
        // making initial region around UT
        let center = CLLocationCoordinate2D(latitude: 30.287, longitude: -97.739)
        let span = MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        let region = MKCoordinateRegion(center: center, span: span)
        mapView.setRegion(region, animated: false)
        
        // Add church pins
        addChurchAnnotations()
        centerMapOnUT()
    }

    @IBAction func segmentChanged(_ sender: UISegmentedControl) {
        if sender.selectedSegmentIndex == 0 {
            // Ministries
            mapView.isHidden = true
            tableView.isHidden = false
            tableView.reloadData()
        } else {
            // Churches
            mapView.isHidden = false
            tableView.isHidden = true
        }
    }
    
    // MARK: - Table View Data Source

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return ministries.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MinistryCell", for: indexPath)

        let ministry = ministries[indexPath.row]
        cell.textLabel?.text = ministry.name
        cell.detailTextLabel?.text = ministry.meetingTime

        return cell
    }

    // MARK: - Table View Delegate

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        let ministry = ministries[indexPath.row]
        var message = "\(ministry.meetingTime)\n\(ministry.location)"
        if let url = ministry.websiteURL {
            message += "\n\nWebsite: \(url.absoluteString)"
        }

        let alert = UIAlertController(title: ministry.name,
                                      message: message,
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        present(alert, animated: true, completion: nil)
    }
    
    func addChurchAnnotations() {
        for church in nearbyChurches {
            let annotation = MKPointAnnotation()
            annotation.title = church.name
            annotation.subtitle = church.serviceTimes
            annotation.coordinate = CLLocationCoordinate2D(latitude: church.latitude,
                                                           longitude: church.longitude)
            mapView.addAnnotation(annotation)
        }
    }

    func centerMapOnUT() {
        // UT Tower coordinates
        let utCoordinate = CLLocationCoordinate2D(latitude: 30.2861, longitude: -97.7394)
        
        let region = MKCoordinateRegion(center: utCoordinate,
                                        latitudinalMeters: 3000,
                                        longitudinalMeters: 3000)
        mapView.setRegion(region, animated: false)
    }

}
