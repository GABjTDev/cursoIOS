//
//  Place.swift
//  cursoIOS
//
//  Created by Gabriel Rea on 31/12/2026.
//

import Foundation
import MapKit


struct Place:Identifiable{
    let id = UUID()
    var name:String
    var cordinates:CLLocationCoordinate2D
    var fav:Bool
    
}
