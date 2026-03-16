//
//  BillionSphereDriverApp.swift
//  BillionSphereDriver
//
//  Created by FRELENZ on 16/03/26.
//

import SwiftUI
import SDWebImageSVGCoder
import UIKit
import UserNotifications

class AppDelegate: NSObject, UIApplicationDelegate, UNUserNotificationCenterDelegate {
    
    static var apnsToken: String = ""
    
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil
    ) -> Bool {
        
        UNUserNotificationCenter.current().delegate = self
        requestPushPermission(application)
        
        return true
    }
    
    // MARK: - Request Permission
    private func requestPushPermission(_ application: UIApplication) {
        
        UNUserNotificationCenter.current().requestAuthorization(
            options: [.alert, .badge, .sound]
        ) { granted, error in
            
            if let error = error {
                print("Notification permission error:", error.localizedDescription)
                return
            }
            
            if granted {
                DispatchQueue.main.async {
                    application.registerForRemoteNotifications()
                }
            } else {
                print("Notification permission denied")
            }
        }
    }
    
    // MARK: - Success Token
    func application(
        _ application: UIApplication,
        didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data
    ) {
        let token = deviceToken.map { String(format: "%02.2hhx", $0) }.joined()
        
        AppDelegate.apnsToken = token
        UserDefaults.standard.set(token, forKey: "APNSToken")
        
        print("✅ APNs Token:", token)
    }
    
    // MARK: - Failure
    func application(
        _ application: UIApplication,
        didFailToRegisterForRemoteNotificationsWithError error: Error
    ) {
        print("❌ Failed to register for remote notifications:", error.localizedDescription)
    }
}
@main
struct BillionSphereDriverApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    @StateObject var router = AppIntentRouter.shared
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(router)
                .withToast()
        }
    }
}
