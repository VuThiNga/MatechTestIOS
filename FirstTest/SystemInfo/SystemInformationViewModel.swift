//
//  SystemInformationViewModel.swift
//  FirstTest
//
//  Created by NgaVT on 23/8/25.
//

import Foundation
import UIKit
import Combine

final class SystemInformationViewModel {
    private var systemInformations: [String] = []
    private let lock = NSLock()
    
    private var cancellables = Set<AnyCancellable>()
    private var isRunning = false
    
    private var service: SystemInformationServiceProtocol = SystemInformationService()
    
    /// start get system information
    func start() {
        guard !isRunning else {
            return
        }
        isRunning = true
        
        // Timer to get free space
        Timer.publish(every: 3, on: .current, in: .common)
            .autoconnect()
            .subscribe(on: DispatchQueue.global())
            .sink { [weak self] _ in
                self?.collectFreeSpace()
            }
            .store(in: &cancellables)
        
        // Timer to get battery
        Timer.publish(every: 6, on: .current, in: .common)
            .autoconnect()
            .subscribe(on: DispatchQueue.global())
            .sink { [weak self] _ in
                self?.collectBattery()
            }
            .store(in: &cancellables)
    }
    
    /// stop get system information
    func stop() {
        cancellables.removeAll()
        isRunning = false
    }
    
    /// get free space of iphone then save to list
    private func collectFreeSpace() {
        let free = getFreeDiskSpace() ?? "Unknown"
        handleData("Free Space: \(free)")
    }
    
    /// get battery level of iphone then save to list
    private func collectBattery() {
        let battery = getBatteryLevel()
        handleData("Battery Level: \(battery)%")
    }
    
    /// handle list of system information after get from iphone
    /// - Parameter value: system information list
    private func handleData(_ value: String) {
        self.lock.lock()
        print(value)
        self.systemInformations.append(value)
        if self.systemInformations.count >= 5 {
            let dataToSend = self.systemInformations
            self.systemInformations.removeAll()
            print("info to server: \(dataToSend)")
            self.service.sendToServer(data: dataToSend)
        }
        self.lock.unlock()
    }

}

// MARK: - Get System information
extension SystemInformationViewModel {
    private func getFreeDiskSpace() -> String? {
        let fileURL = URL(fileURLWithPath: NSHomeDirectory())
        if let values = try? fileURL.resourceValues(forKeys: [.volumeAvailableCapacityKey]),
           let capacity = values.volumeAvailableCapacity {
            let mb = Double(capacity) / (1024.0 * 1024.0)
            return String(format: "%.2f MB", mb)
        }
        return nil
    }
    
    private func getBatteryLevel() -> Int {
        UIDevice.current.isBatteryMonitoringEnabled = true
        let level = UIDevice.current.batteryLevel
        return Int(level * 100)
    }
}
