import 'package:flutter_bloc/flutter_bloc.dart';

// EVENT
abstract class BangunDatarEvent {}

class HitungLuas extends BangunDatarEvent {
  final double panjang;
  final double lebar;

  HitungLuas(this.panjang, this.lebar);
}

class HitungKeliling extends BangunDatarEvent {
  final double panjang;
  final double lebar;

  HitungKeliling(this.panjang, this.lebar);
}

class ResetHitung extends BangunDatarEvent {}

// STATE
class BangunDatarState {
  final String hasil;

  BangunDatarState({required this.hasil});
}

// BLOC
class BangunDatarBloc
    extends Bloc<BangunDatarEvent, BangunDatarState> {
  BangunDatarBloc() : super(BangunDatarState(hasil: "-")) {
    on<HitungLuas>((event, emit) {
      final luas = event.panjang * event.lebar;
      emit(BangunDatarState(hasil: "Luas = $luas"));
    });

    on<HitungKeliling>((event, emit) {
      final keliling = 2 * (event.panjang + event.lebar);
      emit(BangunDatarState(hasil: "Keliling = $keliling"));
    });

    on<ResetHitung>((event, emit) {
      emit(BangunDatarState(hasil: "-"));
    });
  }
}
