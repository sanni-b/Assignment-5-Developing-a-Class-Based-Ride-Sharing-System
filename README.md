# Class-Based Ride Sharing System

Object-oriented ride sharing demo in **C++** and **GNU Smalltalk**: `Ride` (base), `StandardRide` and `PremiumRide` (subclasses), `Driver`, and `Rider`, with polymorphic `fare` / `rideDetails` over a mixed collection.

## Repository link for your report

After you push this project to GitHub, paste the URL here and in `Assignment_Report.md` (replace the placeholder).

Suggested remote name: `https://github.com/<your-username>/<your-repo>.git`

## C++

```bash
cd cpp
make
./rideshare
```

Requires a C++17 compiler (e.g. Apple `clang++` / `g++`).

**Note:** The stored fare field is named `fareAmount` in C++ because a data member cannot have the same name as the method `fare()` in that language. The assignment’s “fare” attribute is represented by `fareAmount`, updated whenever `fare()` runs.

## GNU Smalltalk

Install [GNU Smalltalk](https://www.gnu.org/software/smalltalk/) (e.g. `brew install gnu-smalltalk` on macOS), then:

```bash
gst smalltalk/RideSharing.st
```

Run from the **repository root** (not from `cpp/`). If your shell is already in `cpp/`, use:

```bash
gst ../smalltalk/RideSharing.st
```

Or pass the full path to `RideSharing.st`.

## Sample output (for screenshots)

Captured runs are saved as:

- `sample-output-cpp.txt`
- `sample-output-smalltalk.txt`

For your submission document, take screenshots of (1) representative source in each language, and (2) terminal output from running the programs (or paste these files into your report as figures).

## Documentation

See `Assignment_Report.md` for a brief APA-style write-up on encapsulation, inheritance, and polymorphism in both implementations. Open it in Microsoft Word or Google Docs, apply APA 7 title page and heading formatting (centered bold title; bold flush-left Level-2 headings), insert your screenshots, add your GitHub URL, then export to **PDF** or **DOCX** for submission.

## Project layout

| Path | Purpose |
|------|--------|
| `cpp/` | Headers, sources, `Makefile`, `rideshare` binary (after build) |
| `smalltalk/RideSharing.st` | File-in with classes and demo |
| `Assignment_Report.md` | Report body (export to PDF/DOCX) |
| `sample-output-*.txt` | Reference console output |
