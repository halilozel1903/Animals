//
//  AnimalSoundsPresenter.swift
//  Animals
//
//  Presenter layer that connects SwiftUI with VIPER business logic.
//

import Combine
import Foundation

@MainActor
protocol AnimalSoundsPresenterInput: AnyObject {
    func onAppear()
    func didSelect(_ animal: Animal)
}

@MainActor
final class AnimalSoundsPresenter: ObservableObject, AnimalSoundsPresenterInput {
    @Published private(set) var animals: [Animal] = []
    @Published private(set) var activeMessage: String?

    private let interactor: AnimalSoundsInteractorInput
    private let router: AnimalSoundsRouterInput
    private var hideMessageTask: Task<Void, Never>?

    init(interactor: AnimalSoundsInteractorInput, router: AnimalSoundsRouterInput) {
        self.interactor = interactor
        self.router = router
    }

    func onAppear() {
        guard animals.isEmpty else { return }
        let fetchedAnimals = interactor.fetchAnimals()
        animals = fetchedAnimals
        interactor.prepareAudio(for: fetchedAnimals)
    }

    func didSelect(_ animal: Animal) {
        interactor.playSound(for: animal)
        activeMessage = animal.soundText
        scheduleMessageDismissal(after: animal.feedbackDuration)
        router.handleSelection(of: animal)
    }

    private func scheduleMessageDismissal(after duration: TimeInterval) {
        hideMessageTask?.cancel()
        hideMessageTask = Task { [weak self] in
            try? await Task.sleep(for: .seconds(duration))
            guard !Task.isCancelled else { return }
            self?.activeMessage = nil
        }
    }
}
