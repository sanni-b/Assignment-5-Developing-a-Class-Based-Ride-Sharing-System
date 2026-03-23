#ifndef STANDARD_RIDE_HPP
#define STANDARD_RIDE_HPP

#include "Ride.hpp"

class StandardRide : public Ride {
public:
    StandardRide(std::string id, std::string pickup, std::string dropoff, double dist);

    double fare() override;
    void rideDetails() const override;
};

#endif
