# Object-Oriented Principles in a Class-Based Ride Sharing System

**Student Name**  
**Department / Institution**  
**Course Number and Name**  
**Instructor Name**  
**Assignment Due Date**

**GitHub repository:** REPLACE_WITH_YOUR_PUBLIC_REPO_URL

---

## Introduction

This report summarizes how encapsulation, inheritance, and polymorphism appear in two implementations of the same ride-sharing model: one in C++ (compiled, nominal typing with explicit inheritance) and one in Smalltalk (dynamic dispatch and message passing). Both versions provide a base `Ride` type, derived `StandardRide` and `PremiumRide` types, a `Driver` that records completed rides, and a `Rider` that records requested rides, and both iterate over a heterogeneous collection of rides while calling `fare` and `rideDetails` polymorphically.

## Encapsulation

*C++.* State is grouped into classes with controlled visibility. `Driver` and `Rider` keep their ride collections in `private` `std::vector<std::shared_ptr<Ride>>` fields so external code cannot alter lists except through `addRide` / `requestRide`. `Ride` exposes core data through accessors where appropriate while subclasses still use `protected` fields shared with the hierarchy. This matches the requirement that `assignedRides` and `requestedRides` are not public.

*Smalltalk.* Instance variables are private to the instance; only methods can read or mutate them. `Driver` and `Rider` expose `addRide:` / `requestRide:` and printing behavior (`getDriverInfo`, `viewRides`) without publishing the underlying `OrderedCollection`, so encapsulation is enforced by the object model rather than by access keywords.

## Inheritance

*C++.* `StandardRide` and `PremiumRide` publicly inherit from `Ride`, reuse its identity and location fields, and override `fare` and `rideDetails`. The base class supplies a default fare rule; subclasses replace it with type-specific rates (and a booking fee for premium).

*Smalltalk.* `StandardRide` and `PremiumRide` are declared as subclasses of `Ride` with empty extra state. They override the same selectors (`fare`, `rideDetails`) so shared initialization (`initializeId:pickup:dropoff:distance:`) lives in the superclass while pricing rules specialize in each subclass.

## Polymorphism

*C++.* The program stores `std::shared_ptr<Ride>` in a `std::vector` and calls `fare()` and `rideDetails()` on each element. Virtual functions in `Ride` ensure the correct subclass implementation runs at runtime despite the static type of the pointer.

*Smalltalk.* An `OrderedCollection` holds instances of `Ride`, `StandardRide`, and `PremiumRide`. Sending `fare` and `rideDetails` to each element uses dynamic binding: the receiver’s class determines which method runs, with no explicit type tests in the demo loop.

## Conclusion

The two languages express the same OOP ideas with different mechanisms: C++ combines classes, access control, and virtual functions; Smalltalk relies on message passing and subclass method lookup. Both meet the assignment’s requirement to combine encapsulation (private ride lists and object-local state), inheritance (specialized ride types), and polymorphism (uniform treatment of mixed rides).

## References

Goldberg, A., & Robson, D. (1983). *Smalltalk-80: The language and its implementation*. Addison-Wesley Professional.

Stroustrup, B. (2013). *The C++ programming language* (4th ed.). Addison-Wesley Professional.

---

## Appendix: Screenshots (add before exporting to PDF or DOCX)

Insert the following into this document in your word processor:

1. **Figure 1.** C++ source: e.g. `Ride.hpp` and `main.cpp` (or your IDE showing the class hierarchy).
2. **Figure 2.** C++ sample run: terminal after `make` and `./rideshare` (or a screenshot of `sample-output-cpp.txt` in the editor).
3. **Figure 3.** Smalltalk source: `smalltalk/RideSharing.st` in the editor.
4. **Figure 4.** Smalltalk sample run: terminal after `gst smalltalk/RideSharing.st` (or `sample-output-smalltalk.txt`).

*Note:* For strict APA 7, use bold labels “Figure 1” through “Figure 4,” short descriptive titles, and optional notes if needed. The title page and heading styles should follow your instructor’s APA 7 checklist (student papers do not require a running head unless requested).
