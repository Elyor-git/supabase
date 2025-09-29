import 'dart:ui';

enum TypeWeight { bold, semiBold, medium, regular }

extension FontWeightExtensions on TypeWeight {
  FontWeight get volume {
    return switch (this) {
      TypeWeight.bold => FontWeight.w700,
      TypeWeight.semiBold => FontWeight.w600,
      TypeWeight.medium => FontWeight.w500,
      _ => FontWeight.w400,
    };
  }
}
