<?php

declare(strict_types=1);

add_action(
  'wp_enqueue_scripts',
  static function (): void {
    $theme = wp_get_theme();

    wp_enqueue_style(
      'hello-elementor-child-style',
      get_stylesheet_uri(),
      array(),
      $theme->get( 'Version' )
    );
  },
  20
);

add_filter(
  'body_class',
  static function ( array $classes ): array {
    $classes[] = 'starter-shell';

    return $classes;
  }
);
