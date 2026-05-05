//
//  ProductManager.swift
//  SwiftDay2
//
//  Created by Alaa Ayman on 05/05/2026.
//

import Foundation
import SQLite3
class DatabaseManager {
    var db : OpaquePointer?
    var path : String?
    var creatTableStatement : OpaquePointer?
    var insertStatement : OpaquePointer?
    var queryStatement : OpaquePointer?
    static var shared = DatabaseManager()
    private init(){
     
        var file : URL?
    
        
        file = try? FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: true)
        // document / folder / ../
        
        path =  file?.appendingPathComponent("S18129.sqlite").relativePath
        // document / folder / ../S.sqlite
        
        
        
        print(path ?? "")
        if sqlite3_open(path,&db) == SQLITE_OK {
            print("opened")
            
       let createTableString =   """
CREATE TABLE IF NOT EXISTS Product(
Id INTEGER PRIMARY KEY AUTOINCREMENT,
Title TEXT,
Desc TEXT,
Category TEXT,
Price REAL,
Rating REAL
);
"""
            if sqlite3_prepare_v2(db, createTableString, -1, &creatTableStatement, nil) == SQLITE_OK {
                
                if sqlite3_step(creatTableStatement) == SQLITE_DONE {
                    print("contact table is created ")
                }else {
                    print("contact table isn't created ")
                }
            }else {
                print("create Table is not prepared")
            }
        }else {
            print("Failed to Open")
        }
    }
    
    
    func insertProduct(product : Product){
        if sqlite3_open(path, &db) == SQLITE_OK {
            
            let insertStatementString = "INSERT INTO Product (Title, Desc, Category, Price, Rating) VALUES (?,?,?,?,?);"
            
            if sqlite3_prepare_v2(db, insertStatementString, -1, &insertStatement, nil) == SQLITE_OK {
                
               // let id : Int32 = Int32(idTF.text!)!
               // let name : NSString = naemTF.text! as NSString
                
               
                sqlite3_bind_text(insertStatement, 1, (product.title as NSString).utf8String, -1, nil)
                sqlite3_bind_text(insertStatement, 2, (product.desc as NSString).utf8String, -1, nil)
                sqlite3_bind_text(insertStatement, 3, (product.category as NSString).utf8String, -1, nil)
                sqlite3_bind_double(insertStatement, 4, Double(product.price))
                sqlite3_bind_double(insertStatement, 5, Double(product.rating))
                
               if sqlite3_step(insertStatement) == SQLITE_DONE{
                    print("successfully inserted row")
                   //idTF.text = ""
                 //  naemTF.text = ""
               }else {
                   print("couldn't inserted row")
               }
                
            }else {
                print("not Prepared")
            }
            
        }else {
            print("failed to open")
        }
        sqlite3_finalize(insertStatement)
    }
  
    
    func readProduct() -> Product? {
        var product: Product? = nil
        
        if sqlite3_open(path, &db) == SQLITE_OK {
            let querySQL = "SELECT Title, Desc, Category, Price, Rating FROM Product LIMIT 1;"
            var statement: OpaquePointer?
            
            if sqlite3_prepare_v2(db, querySQL, -1, &statement, nil) == SQLITE_OK {
                
                if sqlite3_step(statement) == SQLITE_ROW {
                    let title    = String(cString: sqlite3_column_text(statement, 0))
                    let desc     = String(cString: sqlite3_column_text(statement, 1))
                    let category = String(cString: sqlite3_column_text(statement, 2))
                    let price    = Float(sqlite3_column_double(statement, 3))
                    let rating   = Float(sqlite3_column_double(statement, 4))
                    
                    product = Product(title: title, desc: desc, category: category,
                                      price: price, rating: rating, image: nil)
                    print("Read: \(title) | \(price)")
                } else {
                    print("No rows found")
                }
            } else {
                print("Not prepared")
            }
            
            sqlite3_finalize(statement)
        }
        
        return product
    }
   
}
