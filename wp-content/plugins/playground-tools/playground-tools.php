<?php
/**
 * Plugin Name: Playground Tools
 * Description: Kleine Hilfen fuer die lokale WordPress-Entwicklung.
 * Version: 0.1.0
 * Author: lunik2
 */

add_action(
  'admin_notices',
  static function (): void {
    if ( ! current_user_can( 'manage_options' ) ) {
      return;
    }

    echo '<div class="notice notice-info"><p>Playground Tools ist aktiv.</p></div>';
  }
);
