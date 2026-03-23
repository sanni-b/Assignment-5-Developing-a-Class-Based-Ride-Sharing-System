#ifndef DRIVER_HPP
#define DRIVER_HPP

#include <memory>
#include <string>
#include <vector>

class Ride;

class Driver {
private:
    std::string driverID;
    std::string name;
    double rating;
    std::vector<std::shared_ptr<Ride>> assignedRides;

public:
    Driver(std::string id, std::string driverName, double initialRating);

    void addRide(const std::shared_ptr<Ride>& ride);
    void getDriverInfo() const;

    std::string getDriverID() const { return driverID; }
    std::string getName() const { return name; }
    double getRating() const { return rating; }
    std::size_t completedRideCount() const { return assignedRides.size(); }
};

#endif
