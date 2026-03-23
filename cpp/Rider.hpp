#ifndef RIDER_HPP
#define RIDER_HPP

#include <memory>
#include <string>
#include <vector>

class Ride;

class Rider {
private:
    std::string riderID;
    std::string name;
    std::vector<std::shared_ptr<Ride>> requestedRides;

public:
    Rider(std::string id, std::string riderName);

    void requestRide(const std::shared_ptr<Ride>& ride);
    void viewRides() const;

    std::string getRiderID() const { return riderID; }
    std::string getName() const { return name; }
    std::size_t requestedRideCount() const { return requestedRides.size(); }
};

#endif
