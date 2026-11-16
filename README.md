----------------------------------------------------------------------------------
Trip Fuel Splitter
----------------------------------------------------------------------------------

CSCI410 Mobile Application - Project 1

A one page Flutter app that calculates how much fuel a road trip needs and how much each person has to pay.

----------------------------------------------------------------------------------
How it works
----------------------------------------------------------------------------------
The user enters:
- One-way distance (km)
- Fuel consumption of the car (liters per 100 km)
- Fuel price per liter
- Number of people
- Parking (optional)
- One way or round trip

The app shows how much each person pays, the liters of fuel needed and the total cost.
The picture at the bottom changes with the trip length (city, highway or long trip).
----------------------------------------------------------------------------------
Files
----------------------------------------------------------------------------------
- `lib/main.dart` - starts the app
- `lib/home.dart` - the main page (Stateful widget)
- `lib/trip.dart` - the Trip class with all the calculations
- `lib/my_widgets.dart` - MyTextField and ResultBox widgets
- `assets/` - the pictures
