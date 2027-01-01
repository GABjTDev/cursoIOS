//
//  FavPlaces.swift
//  cursoIOS
//
//  Created by Gabriel Rea on 31/12/2026.
//

import SwiftUI
import MapKit


struct FavPlaces: View {
    
    @State var position = MapCameraPosition.region(
        MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: 40.419969, longitude:-3.702561), span: MKCoordinateSpan(latitudeDelta: 1, longitudeDelta: 1))
    )
    
    @State var places: [Place] = []
    
    
    var body: some View {
        ZStack{
            MapReader{ proxy in
                Map(position: $position)
                    .onTapGesture {
                        
                    }
                
            }
        }
    }
}

#Preview {
    FavPlaces()
}
