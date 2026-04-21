<?php
/**
 * Main plugin bootstrap.
 * Singleton that loads feature modules from the includes/ directory.
 */

defined( 'ABSPATH' ) || exit;

class {{PLUGIN_CLASS_PREFIX}}_Plugin {

	private static $instance = null;

	/**
	 * Feature modules to load. Add new ones here.
	 *
	 * @var string[] File names relative to includes/.
	 */
	private $modules = array(
		'class-{{PLUGIN_PREFIX}}-example.php',
	);

	public static function instance() {
		if ( null === self::$instance ) {
			self::$instance = new self();
		}
		return self::$instance;
	}

	private function __construct() {
		$this->load_modules();
		add_action( 'init', array( $this, 'load_textdomain' ) );
		add_action( 'admin_enqueue_scripts', array( $this, 'enqueue_admin_assets' ) );
		add_action( 'wp_enqueue_scripts', array( $this, 'enqueue_frontend_assets' ) );
	}

	private function load_modules() {
		foreach ( $this->modules as $module ) {
			$path = {{PLUGIN_CLASS_PREFIX}}_PLUGIN_DIR . 'includes/' . $module;
			if ( file_exists( $path ) ) {
				require_once $path;
			}
		}
	}

	public function load_textdomain() {
		load_plugin_textdomain(
			'{{PLUGIN_SLUG}}',
			false,
			dirname( plugin_basename( {{PLUGIN_CLASS_PREFIX}}_PLUGIN_FILE ) ) . '/languages'
		);
	}

	public function enqueue_admin_assets() {
		wp_enqueue_style(
			'{{PLUGIN_PREFIX}}-admin',
			{{PLUGIN_CLASS_PREFIX}}_PLUGIN_URL . 'assets/admin/admin.css',
			array(),
			{{PLUGIN_CLASS_PREFIX}}_VERSION
		);
		wp_enqueue_script(
			'{{PLUGIN_PREFIX}}-admin',
			{{PLUGIN_CLASS_PREFIX}}_PLUGIN_URL . 'assets/admin/admin.js',
			array( 'jquery' ),
			{{PLUGIN_CLASS_PREFIX}}_VERSION,
			true
		);
	}

	public function enqueue_frontend_assets() {
		wp_enqueue_style(
			'{{PLUGIN_PREFIX}}-frontend',
			{{PLUGIN_CLASS_PREFIX}}_PLUGIN_URL . 'assets/frontend/frontend.css',
			array(),
			{{PLUGIN_CLASS_PREFIX}}_VERSION
		);
		wp_enqueue_script(
			'{{PLUGIN_PREFIX}}-frontend',
			{{PLUGIN_CLASS_PREFIX}}_PLUGIN_URL . 'assets/frontend/frontend.js',
			array(),
			{{PLUGIN_CLASS_PREFIX}}_VERSION,
			true
		);
	}
}
