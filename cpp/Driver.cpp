#include "Driver.hpp"

#include "Ride.hpp"
#include <iostream>

Driver::Driver(std::string id, std::string driverName, double initialRating)
    : driverID(std::move(id)), name(std::move(driverName)), rating(initialRating) {}

void Driver::addRide(const std::shared_ptr<Ride>& ride) {
    if (ride) {
        assignedRides.push_back(ride);
    }
}

void Driver::getDriverInfo() const {
    std::cout << "Driver ID: " << driverID << " | Name: " << name << " | Rating: " << rating
              << " | Completed rides: " << assignedRides.size() << std::endl;
    if (!assignedRides.empty()) {
        std::cout << "  Assigned / completed ride log:" << std::endl;
        for (const auto& r : assignedRides) {
            if (r) {
                r->rideDetails();
            }
        }
    }
}
