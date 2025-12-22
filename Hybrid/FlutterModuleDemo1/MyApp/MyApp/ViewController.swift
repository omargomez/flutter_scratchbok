import UIKit
import Flutter
import FlutterPluginRegistrant

class ViewController: UIViewController {

    lazy var customEngine = {
        let result = FlutterEngine(name: "my custom engine")
        result.run(withEntrypoint: "myOtherEntrypoint")
        GeneratedPluginRegistrant.register(with: result);
        return result
    }()
    
    lazy var routeEngine = {
        let result = FlutterEngine(name: "my route engine")
        result.run(withEntrypoint: "myOtherEntrypoint", initialRoute: "/myRoute")
        GeneratedPluginRegistrant.register(with: result);
        return result
    }()
    
    var parametersEngine: FlutterEngine {
        // This return a fresh vm every time
        let result = FlutterEngine(name: "my parameters engine")
        result.run(withEntrypoint: "titleEntryPoint", libraryURI: nil, initialRoute: nil, entrypointArgs: [UUID().uuidString])
        GeneratedPluginRegistrant.register(with: result);
        return result
    }
    
    private struct RowModel {
        let title: String
        let action: () -> Void
    }
    
    private var rows: [RowModel] = []
    
    private lazy var tableView: UITableView = {
        let result = UITableView()
        result.delegate = self
        result.dataSource = self
        result.register(UITableViewCell.self, forCellReuseIdentifier: "myCell")
        result.translatesAutoresizingMaskIntoConstraints = false
        return result
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        
        rows.append(RowModel(title: "Show Flutter with default VM", action: {
            self.showFlutter()
        }))
        rows.append(RowModel(title: "Show with fresh VM", action: {
            self.freshVM()
        }))
        rows.append(RowModel(title: "Show VM calling custom Entry Point", action: {
            self.customEntryPoint()
        }))
        rows.append(RowModel(title: "Show VM calling custom route", action: {
            self.usingRoute()
        }))
        rows.append(RowModel(title: "Show VM passing parameters", action: {
            self.usingParameters()
        }))
    }

}

extension ViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        rows.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "myCell") else {
            return UITableViewCell()
        }
        
        // set the text from the data model
        cell.textLabel?.text = rows[indexPath.row].title
        cell.selectionStyle = .none
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        rows[indexPath.row].action()
    }
}

private extension ViewController {
    func showFlutter() {
        let flutterEngine = (UIApplication.shared.delegate as! AppDelegate).flutterEngine
        let flutterViewController = FlutterViewController(engine: flutterEngine, nibName: nil, bundle: nil)
        present(flutterViewController, animated: true, completion: nil)
    }

    func freshVM() {
        let flutterViewController = FlutterViewController(project: nil, nibName: nil, bundle: nil)
        present(flutterViewController, animated: true, completion: nil)
    }

    func customEntryPoint() {
        let flutterViewController = FlutterViewController(engine: customEngine, nibName: nil, bundle: nil)
        present(flutterViewController, animated: true, completion: nil)
    }

    func usingRoute() {
        let flutterViewController = FlutterViewController(engine: routeEngine, nibName: nil, bundle: nil)
        present(flutterViewController, animated: true, completion: nil)
    }

    func usingParameters() {
        let flutterViewController = FlutterViewController(engine: parametersEngine, nibName: nil, bundle: nil)
        present(flutterViewController, animated: true, completion: nil)
    }

    func pullingParameters() {
//        let flutterViewController = FlutterViewController(engine: parametersEngine, nibName: nil, bundle: nil)
//        present(flutterViewController, animated: true, completion: nil)
    }
}
