<?php
/**
 * The base configuration for WordPress
 *
 * The wp-config.php creation script uses this file during the installation.
 * You don't have to use the website, you can copy this file to "wp-config.php"
 * and fill in the values.
 *
 * This file contains the following configurations:
 *
 * * Database settings
 * * Secret keys
 * * Database table prefix
 * * ABSPATH
 *
 * @link https://developer.wordpress.org/advanced-administration/wordpress/wp-config/
 *
 * @package WordPress
 */

// ** Database settings - You can get this info from your web host ** //
/** The name of the database for WordPress */
define( 'DB_NAME', 'giftnery' );

/** Database username */
define( 'DB_USER', 'root' );

/** Database password */
define( 'DB_PASSWORD', '' );

/** Database hostname */
define( 'DB_HOST', 'localhost' );

/** Database charset to use in creating database tables. */
define( 'DB_CHARSET', 'utf8mb4' );

/** The database collate type. Don't change this if in doubt. */
define( 'DB_COLLATE', '' );

/**#@+
 * Authentication unique keys and salts.
 *
 * Change these to different unique phrases! You can generate these using
 * the {@link https://api.wordpress.org/secret-key/1.1/salt/ WordPress.org secret-key service}.
 *
 * You can change these at any point in time to invalidate all existing cookies.
 * This will force all users to have to log in again.
 *
 * @since 2.6.0
 */
define( 'AUTH_KEY',         'q0/k i$Cb!V`[#G/`LH4wY1F$r1dbz(Y%F$A)F={_ippv=&},*~BZE:[m<Uk| ^]' );
define( 'SECURE_AUTH_KEY',  'A3pJ7-A(@dpckw F;|oY/N4]v/f<*tvXFqB78|i{Dm=kU  i>lh@l+ZG2nvx aV9' );
define( 'LOGGED_IN_KEY',    '+e-tq$$%7FtEz,raw^n%QFe^)1>Y~,%K6O^jY7|5vx >{73B?}3JFe.c780&*yq~' );
define( 'NONCE_KEY',        'dpU2P>SM6szmc4#wQ1tjSzP 8j/TGG_iTwy8]3D]S [drlm7iXILs4O%}v~h8L-&' );
define( 'AUTH_SALT',        'Ko<),}jtvHK)+e<gWy>:S6Hcxw*aFRGbu>!.$N>9}awYaa=K 4a*?EjW;K*|bxw:' );
define( 'SECURE_AUTH_SALT', '0Z=D?ZC~&ya65+cu6JhbxEADtVi1% n/BF$xEin{EK8LO!k)T,cSTuZ0!a`P&6nZ' );
define( 'LOGGED_IN_SALT',   '[PV;a.}t1KrPJ9n}zJH w/A9J~sC!Lwo4.ykgk:xQ7.P=3!)o,J?gX.W`sp!r!/A' );
define( 'NONCE_SALT',       '@.}@/pO7>2G[u`n_/K`q34f[K:E=V oQpBlJjBk53cQYan94[y,x2bFW4grSvUOu' );

/**#@-*/

/**
 * WordPress database table prefix.
 *
 * You can have multiple installations in one database if you give each
 * a unique prefix. Only numbers, letters, and underscores please!
 *
 * At the installation time, database tables are created with the specified prefix.
 * Changing this value after WordPress is installed will make your site think
 * it has not been installed.
 *
 * @link https://developer.wordpress.org/advanced-administration/wordpress/wp-config/#table-prefix
 */
$table_prefix = 'wp_';

/**
 * For developers: WordPress debugging mode.
 *
 * Change this to true to enable the display of notices during development.
 * It is strongly recommended that plugin and theme developers use WP_DEBUG
 * in their development environments.
 *
 * For information on other constants that can be used for debugging,
 * visit the documentation.
 *
 * @link https://developer.wordpress.org/advanced-administration/debug/debug-wordpress/
 */
define( 'WP_DEBUG', false );

/* Add any custom values between this line and the "stop editing" line. */



/* That's all, stop editing! Happy publishing. */

/** Absolute path to the WordPress directory. */
if ( ! defined( 'ABSPATH' ) ) {
	define( 'ABSPATH', __DIR__ . '/' );
}

/** Sets up WordPress vars and included files. */
require_once ABSPATH . 'wp-settings.php';
