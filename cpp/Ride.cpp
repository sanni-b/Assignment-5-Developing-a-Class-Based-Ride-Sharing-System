#include "Ride.hpp"

Ride::Ride(std::string id, std::string pickup, std::string dropoff, double dist)
    : rideID(std::move(id)),
      pickupLocation(std::move(pickup)),
      dropoffLocation(std::move(dropoff)),
      distance(dist),
      fareAmount(0.0) {}

double Ride::fare() {
    const double ratePerMile = 1.25;
    fareAmount = distance * ratePerMile;
    return fareAmount;
}

void Ride::rideDetails() const {
    std::cout << "  [Ride] ID: " << rideID << " | " << pickupLocation << " -> "
              << dropoffLocation << " | distance: " << distance << " mi | fare: $"
              << fareAmount << std::endl;
}
