#ifndef RIDE_HPP
#define RIDE_HPP

#include <iostream>
#include <string>

class Ride {
protected:
    std::string rideID;
    std::string pickupLocation;
    std::string dropoffLocation;
    double distance;
    double fareAmount;

public:
    Ride(std::string id, std::string pickup, std::string dropoff, double dist);
    virtual ~Ride() = default;

    virtual double fare();
    virtual void rideDetails() const;

    std::string getRideID() const { return rideID; }
    std::string getPickup() const { return pickupLocation; }
    std::string getDropoff() const { return dropoffLocation; }
    double getDistance() const { return distance; }
    double getFareAmount() const { return fareAmount; }
};

#endif
