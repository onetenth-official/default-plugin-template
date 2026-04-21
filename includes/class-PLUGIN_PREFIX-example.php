<?php
/**
 * Example module.
 * Delete or replace with your own features. Duplicate the file pattern
 * (static class with init()) to add more modules.
 */

defined( 'ABSPATH' ) || exit;

class {{PLUGIN_CLASS_PREFIX}}_Example {

	public static function init() {
		add_action( 'admin_menu', array( __CLASS__, 'register_menu' ) );
	}

	public static function register_menu() {
		add_menu_page(
			'{{PLUGIN_NAME}}',
			'{{PLUGIN_NAME}}',
			'manage_options',
			'{{PLUGIN_SLUG}}',
			array( __CLASS__, 'render_page' ),
			'dashicons-admin-plugins',
			80
		);
	}

	public static function render_page() {
		echo '<div class="wrap">';
		echo '<h1>' . esc_html__( '{{PLUGIN_NAME}}', '{{PLUGIN_SLUG}}' ) . '</h1>';
		echo '<p>' . esc_html__( 'Replace this module with your own features.', '{{PLUGIN_SLUG}}' ) . '</p>';
		echo '</div>';
	}
}

{{PLUGIN_CLASS_PREFIX}}_Example::init();
