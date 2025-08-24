//
//  SystemInformationViewController.swift
//  FirstTest
//
//  Created by NgaVT on 23/8/25.
//

import Foundation
import UIKit

final class SystemInformationViewController: UIViewController, StoryboardInstantiable {
    
    // MARK: Properties
    private var viewModel: SystemInformationViewModel!
    
    // MARK: Init
    static func create(viewModel: SystemInformationViewModel) -> SystemInformationViewController {
        let view = SystemInformationViewController.instantiateViewController()
        view.viewModel = viewModel
        return view
    }
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
    }
    
    // MARK: - Actions
    @IBAction private func tapRunButton(_ sender: Any) {
        viewModel.start()
    }
    
    @IBAction private func tapStopButton(_ sender: Any) {
        viewModel.stop()
    }
}
