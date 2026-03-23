#ifndef PREMIUM_RIDE_HPP
#define PREMIUM_RIDE_HPP

#include "Ride.hpp"

class PremiumRide : public Ride {
public:
    PremiumRide(std::string id, std::string pickup, std::string dropoff, double dist);

    double fare() override;
    void rideDetails() const override;
};

#endif
