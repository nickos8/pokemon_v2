part of 'collection_bloc.dart';

class CollectionState extends Equatable {
  const CollectionState({
    this.pokemon = const [],
    this.isLoading = false,
    this.isSaving = false,
    this.needsReload = false,
    this.message,
  });
  final List<Pokemon> pokemon;
  final bool isLoading;
  final bool isSaving;

  /// A write succeeded, but the displayed list has not been refreshed.
  final bool needsReload;
  final String? message;

  @override
  List<Object?> get props => [
    pokemon,
    isLoading,
    isSaving,
    needsReload,
    message,
  ];
}
