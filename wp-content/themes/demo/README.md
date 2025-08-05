# MyBrand WordPress Theme

A modern, responsive WordPress theme with mobile-friendly navigation and beautiful design.

## Features

- ✅ **Fully Responsive Design** - Works perfectly on all devices
- ✅ **Mobile Menu** - Hamburger menu with smooth animations
- ✅ **Breadcrumb Navigation** - Clear page hierarchy
- ✅ **WordPress Customizer** - Easy customization options
- ✅ **SEO Optimized** - Clean, semantic HTML structure
- ✅ **Translation Ready** - Internationalization support
- ✅ **Custom Post Types Ready** - Extensible for different content types

## Installation

1. **Download the theme files** to your WordPress themes directory:
   ```
   wp-content/themes/mybrand/
   ```

2. **Activate the theme** in WordPress Admin:
   - Go to Appearance → Themes
   - Find "MyBrand" and click "Activate"

3. **Set up navigation menus**:
   - Go to Appearance → Menus
   - Create a menu and assign it to "Primary Menu" location
   - Optionally create a "Footer Menu"

## Customization

### WordPress Customizer Options

Access **Appearance → Customize** to modify:

#### Hero Section
- Hero Title
- Hero Subtitle

#### Footer Settings
- Footer Brand Name
- Footer Description
- Social Media Links (LinkedIn, Twitter, Facebook, Instagram)

### File Structure

```
mybrand/
├── index.php          # Main template
├── header.php         # Header template
├── footer.php         # Footer template
├── functions.php      # Theme functions
├── style.css          # Theme information
├── single.php         # Single post template
├── page.php           # Page template
├── css/
│   └── styles.css     # Main stylesheet
├── js/
│   └── script.js      # JavaScript functionality
└── README.md          # This file
```

## Customization Tips

### Adding Custom CSS
Add custom styles in **Appearance → Customize → Additional CSS**

### Modifying Colors
Update the gradient colors in `css/styles.css`:
```css
.header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}
```

### Adding Custom Post Types
Register custom post types in `functions.php`:
```php
register_post_type('services', array(
    'labels' => array('name' => 'Services'),
    'public' => true,
    'has_archive' => true,
));
```

## Browser Support

- Chrome (latest)
- Firefox (latest)
- Safari (latest)
- Edge (latest)
- Mobile browsers

## Requirements

- WordPress 5.0 or higher
- PHP 7.4 or higher

## Support

For support and customization requests, please contact the theme developer.

## License

This theme is licensed under GPL v2 or later.

---

**Version:** 1.0.0  
**Author:** Your Name  
**Last Updated:** 2024 