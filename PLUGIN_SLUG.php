<?php
/**
 * Plugin Name:       {{PLUGIN_NAME}}
 * Plugin URI:        https://github.com/{{GITHUB_OWNER}}/{{PLUGIN_SLUG}}
 * Description:       {{PLUGIN_DESCRIPTION}}
 * Version:           1.0.0
 * Requires at least: 5.8
 * Requires PHP:      7.4
 * Author:            {{PLUGIN_AUTHOR}}
 * Author URI:        {{PLUGIN_AUTHOR_URI}}
 * Text Domain:       {{PLUGIN_SLUG}}
 * Domain Path:       /languages
 * License:           GPLv2 or later
 * License URI:       https://www.gnu.org/licenses/gpl-2.0.html
 */

defined( 'ABSPATH' ) || exit;

define( '{{PLUGIN_CLASS_PREFIX}}_VERSION', '1.0.0' );
define( '{{PLUGIN_CLASS_PREFIX}}_PLUGIN_FILE', __FILE__ );
define( '{{PLUGIN_CLASS_PREFIX}}_PLUGIN_DIR', plugin_dir_path( __FILE__ ) );
define( '{{PLUGIN_CLASS_PREFIX}}_PLUGIN_URL', plugin_dir_url( __FILE__ ) );

// Auto-update from GitHub Releases.
require_once {{PLUGIN_CLASS_PREFIX}}_PLUGIN_DIR . 'plugin-update-checker/plugin-update-checker.php';

$GLOBALS['{{PLUGIN_PREFIX}}_update_checker'] = \YahnisElsts\PluginUpdateChecker\v5\PucFactory::buildUpdateChecker(
	'https://github.com/{{GITHUB_OWNER}}/{{PLUGIN_SLUG}}/',
	__FILE__,
	'{{PLUGIN_SLUG}}'
);
$GLOBALS['{{PLUGIN_PREFIX}}_update_checker']->getVcsApi()->enableReleaseAssets();

// Bootstrap.
require_once {{PLUGIN_CLASS_PREFIX}}_PLUGIN_DIR . 'includes/class-{{PLUGIN_PREFIX}}-plugin.php';

{{PLUGIN_CLASS_PREFIX}}_Plugin::instance();
