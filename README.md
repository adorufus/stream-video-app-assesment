
# video_streaming_app_assesment

A Streaming video app purposed for job application assesment

## Dev Environment
Flutter version: 3.35.3 stable

Dart version: 3.9.2

Tested Device: Android

## How To Connect a testing device and Run This Project

Before we execute any of these command, we need to specify which device will be running our flutter app, it's either Emulator or Physical Device.

if you use emulator, i'm sure that you already installed Android Studio. If that so, just open the emulator directly from android studio or you can also open it from Visual Studio Code

but, if you intend to use Physical Device, you need to connect your android device into adb using USB or Wireless so your PC / Laptop recognize your device and be able to debug into your phone.

if you are using usb cable, just plug the cable into your pc.
and if you are using wireless debugging, you need to pair your phone to activate the wireless debugging. The easiest way is using QR code that you got from Developer Options -> Wireless Debugging -> Pair device with QR code.

---

If the testing device successfuly connected, follow these next step to run the project

There is two ways on how to run this project

if you use FVM (Flutter Version Manager):
```console
fvm flutter run
```

or if you use standalone Flutter sdk:
```console
flutter run
```

## The Architecture
Clean Architecture is my go-to code architecture, there is a couple reason on why i use this architecture for all of my project:
- Separation of Concern
- Maintainability
- Easy to debug and test

and this architecture has 3 different layers that correspond to eachother
- __Presentation layer__: this layer handles all of presentation forms such as Pages, Widgets and Provider.
  in this project, you can see into ```video_detail.dart``` file are made for presenting the video's information and the ```video_player_view.dart``` made to handle the video playback player.
- __Domain layer__: all business logic that not depends on Flutter library or external library are goin into this layer such as __Entities__ (representing business object like ```Video``` class), __Repository Contract__ (Defining the fetch video contract) and __Use Cases__ (Encapsulate certain business process when needed).
- __Data Layer__: This layer responsible for fetching, processing and providing data for the domain layer. the implementation of this layers including -> __Remote Data Source__ (used for REST API communication), __Models__ (used for JSON parser into flutter data type compatible), __Repository Implementation__ (used for fulfilling the contract that we got from __Domain Layer__)

## The "Provider" State Management
This project used __Provider__ as the state management solution.

And __Provider__ in this project are being used for state separation from UI so the widget no need to handle fetching data proccess directly.

for example, the provider state management handles all of this aspects:
- Managing Video List that we got from API.
- Handles loading and error state.
- Pagination and infinite scroll loading
- Notify state changes into the widget using ```notifyListeners()```

## Video Player Lifecycle and Memory Management
This project handles the video player lifecycle using Flutter's ```WidgetsBindingObserver``` to monitor application state changes.
- __Lifecycle Management__: Video playback is automatically paused when the application moves to the background, become inactive, or loses focus. Playback does not automatically resume when the application returns to the foreground.
- __Controller Initialization__: The ```VideoPlayerController``` is initialized asynchronously, with loading and error states handled to provide appropriate UI feedback.
- __Memory Management__: The video controller is properly disposed of when the player widget is removed from the widget tree, releasing associated resources.
- __Timer Management__: Auto-hide control timers are cancelled when no longer needed and disposed of when the widget is destroyed, preventing unnecessary background callbacks.

This approach helps prevents unintended background playbacks, reduces unnecessary resource consumption, and ensure proper resource cleanup when the user leaves the video player.

## Technical Assumptions and Potential Improvements

Given additional development time, several areas could be further improved to enhance the application's performance, maintainability, and user experience.

- __Error Handling:__ Implement more comprehensive error handling for network failures, unavailable video streams, and playback interruptions.
- __Video Player Enhancements:__ Add features such as playback speed control, fullscreen mode, quality selection, and subtitle support.
- __Performance Optimization:__ Improve video loading performance through thumbnail caching, lazy loading, and optimized resource management.
- __Testing:__ Expand unit tests for business logic, widget tests for UI components, and integration tests for critical user flows.
- __Architecture Improvements:__ Introduce dedicated use cases where business logic becomes more complex, further strengthening separation of concerns.
- __Pagination:__ Improve pagination reliability by handling failed requests, retry mechanisms, and duplicate data prevention.
- __User Experience:__ Add skeleton loading states, retry actions, and more informative error messages.

These improvements are not essential for the current assessment scope but could be considered in future iterations to make the application more robust, scalable, and production-ready.
