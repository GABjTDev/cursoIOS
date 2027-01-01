//
//  MapExample.swift
//  cursoIOS
//
//  Created by Gabriel Rea on 27/12/2026.
//

import SwiftUI
import MapKit

struct MapExample: View {
    
    @State var position = MapCameraPosition.region(MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: -16.336624, longitude: 28.4765824),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    ))
    
    var body: some View {
        ZStack{
            Map(position: $position)
                .mapStyle(.hybrid(elevation: .realistic, showsTraffic: false))
//                .onMapCameraChange { context in
//                    print("Estamos en: \(context.region)")
//                }
            VStack{
                Spacer()
                HStack{
                    Button("Ir al sur"){
                        withAnimation{
                            position = MapCameraPosition.region(MKCoordinateRegion(
                                center: CLLocationCoordinate2D(latitude: 28.0444416, longitude: -16.5376432),
                                span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
                            ))
                        }
                    }.padding(16).background(.white).padding()
                    Button("Ir al norte"){
                        withAnimation{
                            position = MapCameraPosition.region(MKCoordinateRegion(
                                center: CLLocationCoordinate2D(latitude: -16.336624, longitude: 28.4765824),
                                span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
                            ))
                        }
                    }.padding(16).background(.white).padding()
                }
            }
        }

    }
}

#Preview {
    MapExample()
}
