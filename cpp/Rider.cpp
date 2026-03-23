#include "Rider.hpp"

#include "Ride.hpp"
#include <iostream>

Rider::Rider(std::string id, std::string riderName)
    : riderID(std::move(id)), name(std::move(riderName)) {}

void Rider::requestRide(const std::shared_ptr<Ride>& ride) {
    if (ride) {
        requestedRides.push_back(ride);
    }
}

void Rider::viewRides() const {
    std::cout << "Rider ID: " << riderID << " | Name: " << name << std::endl;
    std::cout << "  Requested ride history (" << requestedRides.size() << "):" << std::endl;
    for (const auto& r : requestedRides) {
        if (r) {
            r->rideDetails();
        }
    }
}
