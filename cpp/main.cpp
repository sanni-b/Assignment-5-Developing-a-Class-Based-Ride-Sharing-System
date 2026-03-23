#include "Driver.hpp"
#include "PremiumRide.hpp"
#include "Ride.hpp"
#include "Rider.hpp"
#include "StandardRide.hpp"

#include <iostream>
#include <memory>
#include <vector>

int main() {
    std::cout << "=== Ride Sharing System (C++) ===\n\n";

    std::vector<std::shared_ptr<Ride>> rides;
    rides.push_back(std::make_shared<Ride>("R-100", "Main St", "Airport", 12.0));
    rides.push_back(std::make_shared<StandardRide>("R-201", "Campus", "Downtown", 5.5));
    rides.push_back(std::make_shared<PremiumRide>("R-302", "Hotel", "Convention Ctr", 8.0));
    rides.push_back(std::make_shared<StandardRide>("R-204", "Mall", "Suburb", 15.2));

    std::cout << "Polymorphic fare() and rideDetails() over mixed ride types:\n";
    for (const auto& ride : rides) {
        ride->fare();
        ride->rideDetails();
    }

    std::cout << "\n--- Driver (encapsulated assignedRides) ---\n";
    Driver driver("D-42", "Alex Morgan", 4.85);
    driver.addRide(rides[1]);
    driver.addRide(rides[2]);
    driver.getDriverInfo();

    std::cout << "\n--- Rider (encapsulated requestedRides) ---\n";
    Rider rider("U-7", "Jordan Lee");
    rider.requestRide(rides[0]);
    rider.requestRide(rides[1]);
    rider.requestRide(rides[3]);
    rider.viewRides();

    std::cout << "\nDone.\n";
    return 0;
}
