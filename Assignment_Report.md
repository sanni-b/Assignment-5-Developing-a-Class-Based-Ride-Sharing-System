<!-- 
  APA 7 student paper — apply in Word or Google Docs before PDF submission:
  • Margins 1 inch (2.54 cm); Times New Roman 12 pt; double-space entire document.
  • Title page: title bold and centered (use the title below); next lines centered: author, affiliation, course number and title, instructor, due date.
  • First page of body: do not repeat the full title unless your instructor requires it; begin with the opening paragraph.
  • Level 1 headings: bold, centered, title case (e.g., Encapsulation).
  • Level 2 headings: bold, flush left, title case (e.g., C++ Implementation).
  • First line of each paragraph: 0.5 inch indent (except abstract block if used, and block quotes).
  • References: new page, “References” centered bold; hanging indent 0.5 inch per entry.
  • Insert screenshots in the appendix per the list at the end; add your public GitHub URL on the title page.
-->

**Title page (center all lines below in Word; title in bold):**

Object-Oriented Principles in a Class-Based Ride Sharing System: C++ and GNU Smalltalk

Student Name  
Department, Institution  
Course Number and Title  
Instructor Name  
Due Date  
GitHub repository: *Replace with your public repository URL*

---

This assignment implements the same ride-sharing domain in C++ and in GNU Smalltalk. The design includes a base `Ride` class, subclasses `StandardRide` and `PremiumRide`, a `Driver` who accumulates completed rides, and a `Rider` who accumulates requested rides. The program demonstrates three object-oriented principles—encapsulation, inheritance, and polymorphism—in both languages. The following sections explain how each principle appears in each implementation.

**Encapsulation**

**C++ Implementation**

Encapsulation is expressed through access specifiers and class boundaries. In this project, `Driver` and `Rider` store their ride histories in `private` members of type `std::vector<std::shared_ptr<Ride>>`. Outside code cannot append or remove rides directly; it must use `addRide` and `requestRide`, which keeps the collections consistent with the class’s intent. The `Ride` hierarchy uses `protected` fields for identifiers, locations, distance, and the stored fare amount (`fareAmount`) so subclasses can participate in pricing without exposing that state publicly. Public accessors expose only what callers need for reporting. This design satisfies the requirement that assigned and requested ride lists are not publicly mutable fields.

**GNU Smalltalk Implementation**

Smalltalk encapsulates state by making instance variables accessible only through messages. The collections inside `Driver` and `Rider` are not part of the object’s external protocol: clients use `addRide:`, `requestRide:`, `getDriverInfo`, and `viewRides` instead of reaching into an `OrderedCollection`. There are no `public` or `private` keywords; privacy is a consequence of the language rule that only the object’s methods may touch its instance variables. That achieves the same encapsulation goal as the C++ version with a different mechanism.

**Inheritance**

**C++ Implementation**

Inheritance models the “is-a” relationship between ride types. `StandardRide` and `PremiumRide` publicly derive from `Ride`. They inherit data layout and shared behavior (construction and shared attributes) while overriding `fare()` and `rideDetails()` to apply standard versus premium pricing rules—for example, a higher per-mile rate and a flat booking fee in `PremiumRide`. The superclass provides a default fare computation so a generic `Ride` instance remains meaningful in the polymorphic collection.

**GNU Smalltalk Implementation**

`StandardRide` and `PremiumRide` are defined as subclasses of `Ride` with no additional instance variables. They inherit initialization (`initializeId:pickup:dropoff:distance:`) and override the `fare` and `rideDetails` methods. Specialized pricing lives in the subclass methods, while common identity and route data remain in the superclass. This mirrors the C++ hierarchy and shows inheritance as shared structure plus selective replacement of behavior.

**Polymorphism**

**C++ Implementation**

Polymorphism relies on virtual functions and pointers or smart pointers to a base type. The demonstration stores multiple ride objects in a `std::vector<std::shared_ptr<Ride>>`. The static type of each element is `Ride`, but the dynamic type may be `Ride`, `StandardRide`, or `PremiumRide`. Calling `fare()` and `rideDetails()` on each element dispatches to the correct override at run time. No `switch` on ride type is required in the main loop, which is the intended effect of subtype polymorphism.

**GNU Smalltalk Implementation**

Polymorphism is the default: every operation is a message sent to a receiver, and the virtual machine looks up the method starting in the receiver’s class. The demo places `Ride`, `StandardRide`, and `PremiumRide` instances in an `OrderedCollection` and sends `fare` and `rideDetails` to each. The same source code invokes different method bodies depending on the object’s class. That is dynamic dispatch, the Smalltalk form of polymorphism.

**Conclusion**

C++ combines explicit access control, class-based inheritance, and virtual functions to enforce encapsulation and polymorphism. GNU Smalltalk achieves the same outcomes through private instance variables by convention, subclassing, and message-based dynamic binding. Both implementations satisfy the assignment’s requirement to use encapsulation (controlled ride lists), inheritance (standard and premium ride types), and polymorphism (uniform iteration over heterogeneous rides).

**References**

Goldberg, A., & Robson, D. (1983). *Smalltalk-80: The language and its implementation*. Addison-Wesley Professional.

Stroustrup, B. (2013). *The C++ programming language* (4th ed.). Addison-Wesley Professional.

Free Software Foundation. (n.d.). *GNU Smalltalk user manual*. https://www.gnu.org/software/smalltalk/manual/

---

**Appendix: Figures for Submission (screenshots)**

Insert after the reference list or embed in the body if your instructor allows.

**Figure 1**  
*C++ source code (e.g., class declarations in `Ride.hpp` or `main.cpp` showing the polymorphic container).*

**Figure 2**  
*C++ sample output (terminal after `make` and `./rideshare` in `cpp/`).*

**Figure 3**  
*GNU Smalltalk source (`smalltalk/RideSharing.st`).*

**Figure 4**  
*GNU Smalltalk sample output (terminal after `gst smalltalk/RideSharing.st` from the repository root, or `gst ../smalltalk/RideSharing.st` from `cpp/`).*

*Note.* Use your course’s figure format (bold “Figure *n*,” italic caption title, etc.) if it differs slightly from the above.
