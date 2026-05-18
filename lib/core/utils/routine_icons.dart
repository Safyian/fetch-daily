import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

IconData routineIcon(String key) {
  switch (key) {
    case 'walk':    return PhosphorIconsDuotone.personSimpleWalk;
    case 'bowl':    return PhosphorIconsDuotone.bowlFood;
    case 'tooth':   return PhosphorIconsDuotone.tooth;
    case 'ear':     return PhosphorIconsDuotone.ear;
    case 'ball':    return PhosphorIconsDuotone.tennisBall;
    case 'sparkle': return PhosphorIconsDuotone.sparkle;
    case 'brush':   return PhosphorIconsDuotone.paintBrush;
    case 'spray':   return PhosphorIconsDuotone.dropHalf;
    case 'wave':    return PhosphorIconsDuotone.waves;
    case 'heart':   return PhosphorIconsDuotone.heartStraight;
    default:        return PhosphorIconsDuotone.pawPrint;
  }
}
