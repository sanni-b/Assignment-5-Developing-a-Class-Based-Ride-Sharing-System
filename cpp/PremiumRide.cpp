#include "PremiumRide.hpp"

PremiumRide::PremiumRide(std::string id, std::string pickup, std::string dropoff, double dist)
    : Ride(std::move(id), std::move(pickup), std::move(dropoff), dist) {}

double PremiumRide::fare() {
    const double ratePerMile = 2.75;
    const double bookingFee = 3.50;
    fareAmount = bookingFee + distance * ratePerMile;
    return fareAmount;
}

void PremiumRide::rideDetails() const {
    std::cout << "  [PremiumRide] ID: " << rideID << " | " << pickupLocation << " -> "
              << dropoffLocation << " | distance: " << distance << " mi | fare: $"
              << fareAmount << " (includes booking fee)" << std::endl;
}
