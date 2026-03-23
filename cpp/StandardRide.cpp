#include "StandardRide.hpp"

StandardRide::StandardRide(std::string id, std::string pickup, std::string dropoff, double dist)
    : Ride(std::move(id), std::move(pickup), std::move(dropoff), dist) {}

double StandardRide::fare() {
    const double ratePerMile = 1.40;
    fareAmount = distance * ratePerMile;
    return fareAmount;
}

void StandardRide::rideDetails() const {
    std::cout << "  [StandardRide] ID: " << rideID << " | " << pickupLocation << " -> "
              << dropoffLocation << " | distance: " << distance << " mi | fare: $"
              << fareAmount << std::endl;
}
