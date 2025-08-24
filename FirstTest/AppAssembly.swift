//
//  SystemInformationInjection.swift
//  FirstTest
//
//  Created by NgaVT on 23/8/25.
//

import Foundation

class AppAssembly {
    static func makeSystemInformation() -> SystemInformationViewController {
        let vm = SystemInformationViewModel()
        return SystemInformationViewController.create(viewModel: vm)
    }
}

