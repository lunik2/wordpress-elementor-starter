<?php

add_action(
  'wp_enqueue_scripts',
  static function (): void {
    wp_enqueue_style(
      'playground-theme-style',
      get_stylesheet_uri(),
      array(),
      wp_get_theme()->get( 'Version' )
    );
  }
);
