# Animals

[![CI](https://github.com/halilozel1903/Animals/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/Animals/actions/workflows/ci.yml)

Tap an animal to hear the sound it makes. A small SwiftUI app for children with six animals, built with the VIPER architecture.

| Animals | The lion |
| :---: | :---: |
| <img src="docs/screenshots/animals.png" width="220" alt="Animals"> | <img src="docs/screenshots/lion.png" width="220" alt="The lion"> |

There is also a [video with sound](Animals.mov).

## Architecture

| Layer | File | Task |
| --- | --- | --- |
| View | [`AnimalSoundsView`](Animals/AnimalSoundsVIPER/View/AnimalSoundsView.swift) | Shows the animals and the message |
| Interactor | [`AnimalSoundsInteractor`](Animals/AnimalSoundsVIPER/Interactor/AnimalSoundsInteractor.swift) | Loads and plays the sounds |
| Presenter | [`AnimalSoundsPresenter`](Animals/AnimalSoundsVIPER/Presenter/AnimalSoundsPresenter.swift) | Connects the view with the interactor |
| Entity | [`Animal`](Animals/AnimalSoundsVIPER/Entity/Animal.swift) | The list of animals |
| Router | [`AnimalSoundsRouter`](Animals/AnimalSoundsVIPER/Router/AnimalSoundsRouter.swift) | Puts the module together |

To add an animal, add it to `Animal.all`, its picture to the asset catalog and its sound to the target.

## Build

Open `Animals.xcodeproj` in Xcode 27 and run the app on iOS 17 or later. There are no dependencies.
