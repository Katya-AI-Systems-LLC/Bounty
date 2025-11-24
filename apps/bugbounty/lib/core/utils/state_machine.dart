/// Конечный автомат для управления состояниями
class StateMachine<S, E> {
  S _currentState;
  final Map<S, Map<E, S>> _transitions = {};
  final Map<S, void Function()> _onEnter = {};
  final Map<S, void Function()> _onExit = {};

  StateMachine(this._currentState);

  S get currentState => _currentState;

  /// Добавить переход
  void addTransition(S from, E event, S to) {
    _transitions.putIfAbsent(from, () => {})[event] = to;
  }

  /// Установить обработчик входа в состояние
  void onEnter(S state, void Function() handler) {
    _onEnter[state] = handler;
  }

  /// Установить обработчик выхода из состояния
  void onExit(S state, void Function() handler) {
    _onExit[state] = handler;
  }

  /// Обработать событие
  bool trigger(E event) {
    final transitions = _transitions[_currentState];
    if (transitions == null || !transitions.containsKey(event)) {
      return false;
    }

    final nextState = transitions[event]!;
    _onExit[_currentState]?.call();
    _currentState = nextState;
    _onEnter[_currentState]?.call();

    return true;
  }

  /// Проверить, возможен ли переход
  bool canTransition(E event) {
    final transitions = _transitions[_currentState];
    return transitions != null && transitions.containsKey(event);
  }

  /// Получить возможные события для текущего состояния
  List<E> getPossibleEvents() {
    final transitions = _transitions[_currentState];
    return transitions?.keys.toList() ?? [];
  }
}
