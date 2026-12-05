import 'package:flutter/material.dart';

import '../data/models.dart';

abstract final class AppIcons {
  static IconData forKey(String key) {
    switch (key) {
      case 'lift':
        return Icons.elevator_outlined;
      case 'stairs':
        return Icons.stairs_rounded;
      case 'works':
        return Icons.construction_rounded;
      case 'surface':
        return Icons.waves_rounded;
      case 'entrance':
        return Icons.door_front_door_outlined;
      case 'noise':
        return Icons.volume_up_outlined;
      case 'lighting':
        return Icons.lightbulb_outline_rounded;
      case 'other':
        return Icons.add_rounded;
      case 'gallery':
        return Icons.museum_outlined;
      case 'toilet':
        return Icons.accessible_rounded;
      case 'quiet':
        return Icons.chair_outlined;
      case 'check':
        return Icons.check_rounded;
      case 'weather':
        return Icons.water_drop_outlined;
      case 'route':
        return Icons.alt_route_rounded;
      case 'search':
        return Icons.search_rounded;
      case 'mic':
        return Icons.mic_none_rounded;
      case 'location':
        return Icons.my_location_rounded;
      case 'bookmark':
        return Icons.bookmark_border_rounded;
      case 'bookmark-filled':
        return Icons.bookmark_rounded;
      case 'share':
        return Icons.share_outlined;
      case 'close':
        return Icons.close_rounded;
      case 'back':
        return Icons.arrow_back_rounded;
      case 'chevron':
        return Icons.chevron_right_rounded;
      case 'tune':
        return Icons.tune_rounded;
      case 'audio':
        return Icons.volume_up_rounded;
      case 'audio-off':
        return Icons.volume_off_outlined;
      case 'help':
        return Icons.help_outline_rounded;
      case 'flag':
        return Icons.flag_outlined;
      case 'camera':
        return Icons.photo_camera_outlined;
      case 'shield':
        return Icons.verified_user_outlined;
      case 'edit':
        return Icons.edit_outlined;
      case 'user':
        return Icons.person_outline_rounded;
      case 'lock':
        return Icons.lock_outline_rounded;
      case 'info':
        return Icons.info_outline_rounded;
      case 'plus':
        return Icons.add_rounded;
      case 'clock':
        return Icons.schedule_rounded;
      case 'weather-sun':
        return Icons.wb_sunny_outlined;
      case 'bench':
        return Icons.chair_outlined;
      case 'step-free':
        return Icons.accessible_forward_rounded;
      case 'swap':
        return Icons.swap_horiz_rounded;
      case 'layers':
        return Icons.layers_outlined;
      case 'pin':
        return Icons.place_rounded;
      case 'turn-right':
        return Icons.subdirectory_arrow_right_rounded;
      default:
        return Icons.circle_outlined;
    }
  }

  static IconData forAlertType(AlertType type) {
    switch (type) {
      case AlertType.lift:
        return Icons.elevator_outlined;
      case AlertType.works:
        return Icons.construction_rounded;
      case AlertType.sensory:
        return Icons.volume_up_outlined;
      case AlertType.surface:
        return Icons.waves_rounded;
    }
  }
}
