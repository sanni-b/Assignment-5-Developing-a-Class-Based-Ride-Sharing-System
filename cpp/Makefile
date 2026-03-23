CXX = g++
CXXFLAGS = -std=c++17 -Wall -Wextra -O2

OBJS = Ride.o StandardRide.o PremiumRide.o Driver.o Rider.o main.o
TARGET = rideshare

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(OBJS)

Ride.o: Ride.cpp Ride.hpp
StandardRide.o: StandardRide.cpp StandardRide.hpp Ride.hpp
PremiumRide.o: PremiumRide.cpp PremiumRide.hpp Ride.hpp
Driver.o: Driver.cpp Driver.hpp Ride.hpp
Rider.o: Rider.cpp Rider.hpp Ride.hpp
main.o: main.cpp Ride.hpp StandardRide.hpp PremiumRide.hpp Driver.hpp Rider.hpp

clean:
	rm -f $(OBJS) $(TARGET)

.PHONY: all clean
