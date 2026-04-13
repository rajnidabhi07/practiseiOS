//
//  Coredata.swift
//  practise
//
//

import UIKit
import CoreData

struct LocalUser {
    let id: Int64
    let username: String
    let email: String
    let city: String
}

extension UIViewController {
    func saveUser(id: Int64, username: String, email: String, city: String) {
        
        DispatchQueue.main.async {
            
            guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
            let context = appDelegate.persistentContainer.viewContext
            
            let userEntity = NSEntityDescription.insertNewObject(forEntityName: "Users", into: context)
            
            userEntity.setValue(id, forKey: "userId")
            userEntity.setValue(username, forKey: "name")
            userEntity.setValue(email, forKey: "email")
            userEntity.setValue(city, forKey: "city")
            
            do {
                try context.save()
                print("✅ User saved")
            } catch {
                print("❌ Error saving:", error)
            }
        }
    }
    
    func getAllUsers() -> [LocalUser] {
        
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return [] }
        let context = appDelegate.persistentContainer.viewContext
        
        var users: [LocalUser] = []
        
        context.performAndWait {
            let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Users")
            fetchRequest.sortDescriptors = [NSSortDescriptor(key: "userId", ascending: true)]
            
            do {
                let results = try context.fetch(fetchRequest)
                
                users = results.map {
                    LocalUser(
                        id: $0.value(forKey: "userId") as? Int64 ?? 0,
                        username: $0.value(forKey: "name") as? String ?? "",
                        email: $0.value(forKey: "email") as? String ?? "",
                        city: $0.value(forKey: "city") as? String ?? ""
                    )
                }
                
            } catch {
                print("❌ Fetch error:", error)
            }
        }
        
        return users
    }
    
    func getUser(byEmail email: String) -> LocalUser? {
        
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return nil }
        let context = appDelegate.persistentContainer.viewContext
        
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Users")
        
        // Filter by email
        fetchRequest.predicate = NSPredicate(format: "email == %@", email)
        
        do {
            let results = try context.fetch(fetchRequest)
            
            if let user = results.first {
                return LocalUser(
                    id: user.value(forKey: "userId") as? Int64 ?? 0,
                    username: user.value(forKey: "name") as? String ?? "",
                    email: user.value(forKey: "email") as? String ?? "",
                    city: user.value(forKey: "city") as? String ?? ""
                )
            }
            
            return nil
            
        } catch {
            print("❌ Fetch error:", error)
            return nil
        }
    }
    
    func deleteUser(byEmail email: String) {
        
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
        let context = appDelegate.persistentContainer.viewContext
        
        context.perform {
            let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Users")
            fetchRequest.predicate = NSPredicate(format: "email == %@", email)
            
            do {
                let results = try context.fetch(fetchRequest)
                
                for user in results {
                    context.delete(user)
                }
                
                try context.save()
                print("🗑️ User deleted")
                
            } catch {
                print("❌ Delete error:", error)
            }
        }
    }
    
    func updateUser(byEmail email: String, newUsername: String) {
        
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
        let context = appDelegate.persistentContainer.viewContext
        
        context.perform {
            let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Users")
            fetchRequest.predicate = NSPredicate(format: "email == %@", email)
            
            do {
                let results = try context.fetch(fetchRequest)
                
                if let user = results.first {
                    user.setValue(newUsername, forKey: "name")
                    
                    try context.save()
                    print("✏️ User updated")
                } else {
                    print("⚠️ User not found")
                }
                
            } catch {
                print("❌ Update error:", error)
            }
        }
    }
}
