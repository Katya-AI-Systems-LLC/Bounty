/// Mixin для сравнения объектов
mixin EquatableMixin {
  List<Object?> get props => [];

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EquatableMixin) return false;
    if (props.length != other.props.length) return false;

    for (int i = 0; i < props.length; i++) {
      if (props[i] != other.props[i]) return false;
    }

    return true;
  }

  @override
  int get hashCode {
    return props.fold(0, (hash, prop) => hash ^ prop.hashCode);
  }
}

