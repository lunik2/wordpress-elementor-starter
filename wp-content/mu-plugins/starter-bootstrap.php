<?php
/**
 * Plugin Name: Starter Bootstrap
 * Description: Projektweite Bootstrap-Hooks fuer den WordPress-/Elementor-Starter.
 * Author: lunik2
 * Version: 0.1.0
 */

declare(strict_types=1);

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

/**
 * Liefert den Aktivierungsstatus eines Standard-Plugins.
 *
 * Diese Map ist die technische Ergaenzung zur dokumentierten Plugin-Policy.
 * Sie kann spaeter von Setup-Skripten oder Admin-Oberflaechen genutzt werden.
 */
function starter_bootstrap_plugin_policy(): array {
	return array(
		'acf-pro/acf.php'                          => 'activate',
		'disable-gutenberg/disable-gutenberg.php' => 'activate',
		'post-duplicator/post-duplicator.php'     => 'activate',
		'elementor/elementor.php'                 => 'activate',
		'elementor-pro/elementor-pro.php'         => 'activate',
		'svg-support/svg-support.php'             => 'activate',
		'autodescription/autodescription.php'     => 'activate',
		'all-in-one-wp-security-and-firewall/wp-security.php' => 'install_only',
		'updraftplus/updraftplus.php'             => 'install_only',
		'borlabs-cookie/borlabs-cookie.php'       => 'install_only',
		'wp-fastest-cache/wpFastestCache.php'     => 'install_only',
	);
}

/**
 * Projekt-Marker fuer spaetere Setup-Automation.
 */
function starter_bootstrap_project_defaults(): array {
	return array(
		'starter_version'   => '0.1.0',
		'parent_theme'      => 'hello-elementor',
		'child_theme'       => 'hello-elementor-child',
		'page_builder'      => 'elementor',
		'deployment_target' => 'mittwald',
	);
}
