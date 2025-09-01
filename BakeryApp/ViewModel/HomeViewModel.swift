//
//  HomeViewModel.swift
//  BakeryApp
//
//  Created by Tanvi Bhatia on 03/07/25.
//

import Foundation

class HomeViewModel:ObservableObject{
    @Published var products:[ProductModel] = []
    @Published var searchText = ""
    @Published var selectedCategory :String = "All"
    
    
    let categories = ["All","Cakes", "Brownies", "Breads", "Cookies","Cake Jars"]

        init() {
            loadProducts()
        }
    
    var filteredItems:[ProductModel]  {
        products.filter {
            (selectedCategory == "All" || $0.category == selectedCategory) &&
            (searchText.isEmpty || $0.name.lowercased().contains(searchText.lowercased()))
        }
    }
    
    
    func loadProducts() {
        products = [
            ProductModel(
                name: "Chocolate Truffle",
                price: 550.00,
                image: "Truffle",
                category: "Cakes",
                description: "Rich, moist chocolate cake with layers of dark chocolate ganache.",
                sizes: getSizes(for: "Cakes"), prices: ["500g": 700.0, "1kg": 1400.0]
                
                
            ),
            ProductModel(
                name: "Chocolate Overloaded Cake",
                price: 800.00,
                image: "Overloded",
                category: "Cakes",
                description: "Chocolate Overloaded Cake with home made ferreo- rocher chocolates",
                sizes: getSizes(for: "Cakes"),prices: ["500g": 750.0, "1kg": 1450.0]
                
                
            ),
            ProductModel(
                name: "Mango Cake(Seasonal)",
                price: 700.00,
                image: "Eggless Mango",
                category: "Cakes",
                description: "Delicious Mango Cake with fresh alphonso topped over buttercream",
                sizes: getSizes(for: "Cakes"),prices: ["500g": 750.0, "1kg": 1400.0]
                
                
            ),
            ProductModel(
                name: "Choco Chip Cake",
                price: 650.00,
                image: "ChocoChip",
                category: "Cakes",
                description: "A real time treat! Moist chocolate sponge cake with all the goodness of dark chocolate ganache and choco chips.",
                sizes: getSizes(for: "Cakes"),prices: ["500g": 650.0, "1kg": 1200.0]
                
                
            ),
            ProductModel(
                name: "Lotus Biscoff Cake",
                price: 800.00,
                image: "Lotus Biscoff",
                category: "Cakes",
                description: "This cake is made with a moist vanilla Sponge layered with Biscoff buttercream, creamy Biscoff butter, and crushed Lotus Biscoff biscuits finished with a Biscoff drip and biscuits on top as well, we made sure it is loaded with that divine Biscoff flavour!",
                sizes: getSizes(for: "Cakes"),prices: ["500g": 800.0, "1kg": 1500.0]
                
                
            ),
            ProductModel(
                name: "Black Forest Cake",
                price: 650.00,
                image: "Black Forest",
                category: "Cakes",
                description: "The Black Forest cake is a rich and indulgent dessert consisting of layers of chocolate sponge cake, whipped cream, and cherries. It is traditionally garnished with chocolate shavings and more cherries on top",
                sizes: getSizes(for: "Cakes"),prices: ["500g": 650.0, "1kg": 1200.0]
                
                
            ),
            ProductModel(
                name: "Garlic Bread",
                price: 250.00,
                image: "Bread",
                category: "Breads",
                description: "Crispy baked bread infused with fresh garlic and herbs.",
                sizes: getSizes(for: "Breads"),prices: ["Regular": 250.0, "Large": 400.0]
            ),
            ProductModel(
                name: "Veg Parcel",
                price: 400.00,
                image: "Veg Parcel",
                category: "Breads",
                description: "Yummy veg parcel filled with fresh exotic vegetables with a sauce.",
                sizes: getSizes(for: "Breads"), prices: ["Regular": 350.0, "Large": 600.0]
            ),
            ProductModel(
                name: "Almond Sticks",
                price: 200.00,
                image: "Sticks",
                category: "Cookies",
                description: "Crunchy almond cookie sticks perfect for tea time snacking.",
                sizes: getSizes(for: "Cookies"), prices: ["350g Box": 200.0, "500g Box": 450.0]
            ),
            ProductModel(
                name: "Choco Cookies",
                price: 250.00,
                image: "Gingerbread",
                category: "Cookies",
                description: "Soft chocolate cookies loaded with dark chocolate chips.",
                sizes: getSizes(for: "Cookies"), prices: ["350g Box": 275.0, "500g Box": 550.0]

               
            ),
            ProductModel(
                name: "Brownies",
                price: 600.00,
                image: "brownies",
                category: "Brownies",
                description: "Soft chocolate cookies loaded with dark chocolate chips.",
                sizes: getSizes(for: "Brownies"),prices:["Box of 4": 600.0, "Box of 8": 800.0]
               
            ),
            ProductModel(
                name: "Bounty Cake Jar",
                price: 300,
                image: "Bounty",
                category: "Cake Jars",
                description: "Indulge in the decadence of our Chocolate Bounty Cake. Immerse yourself in layers of rich chocolate goodness, accented by the irresistible allure of coconut",
                sizes: getSizes(for: "Cake Jars"),prices: ["Standard":300.0]
               
            )
            
        ]
    }
    
    private func getSizes(for category: String) -> [String] {
            switch category {
            case "Cakes": return ["500g", "1kg"]
            case "Breads": return ["Regular", "Large"]
            case "Cookies": return ["350g Box", "500g Box"]
            case "Brownies": return ["Box of 4", "Box of 8"]
            case "Healthy Bites": return ["100g", "200g"]
            default: return ["Standard"]
            }
        }

}
