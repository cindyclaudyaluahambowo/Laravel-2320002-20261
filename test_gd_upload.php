<?php

// Test script untuk verifikasi GD extension dan upload foto

echo "================================================\n";
echo "  GD Extension & Upload Photo Test\n";
echo "================================================\n\n";

// 1. Cek GD Extension
echo "1. GD Extension Status:\n";
if (extension_loaded('gd')) {
    echo "   ✓ GD Extension: LOADED\n";
    $gdInfo = gd_info();
    echo "   ✓ GD Version: " . $gdInfo['GD Version'] . "\n";
    echo "   ✓ JPEG Support: " . ($gdInfo['JPEG Support'] ? 'YES' : 'NO') . "\n";
    echo "   ✓ PNG Support: " . ($gdInfo['PNG Support'] ? 'YES' : 'NO') . "\n";
    echo "   ✓ WebP Support: " . ($gdInfo['WebP Support'] ? 'YES' : 'NO') . "\n";
} else {
    echo "   ✗ GD Extension: NOT LOADED\n";
    echo "   Please enable extension=gd in php.ini\n";
    exit(1);
}
echo "\n";

// 2. Cek fungsi image processing
echo "2. Image Processing Functions:\n";
$functions = [
    'imagecreatefromstring' => 'Create image from string',
    'imagecreatetruecolor' => 'Create true color image',
    'imagecopyresampled' => 'Resample image',
    'imagewebp' => 'WebP conversion',
    'imagejpeg' => 'JPEG conversion',
    'imagepng' => 'PNG conversion',
    'imagerotate' => 'Rotate image',
];

foreach ($functions as $func => $desc) {
    $status = function_exists($func) ? '✓' : '✗';
    echo "   $status $desc ($func)\n";
}
echo "\n";

// 3. Cek storage directory
echo "3. Storage Directory:\n";
$storagePath = __DIR__ . '/storage/app/public/profiles';
if (is_dir($storagePath)) {
    echo "   ✓ Directory exists: $storagePath\n";
    if (is_writable($storagePath)) {
        echo "   ✓ Directory is writable\n";
    } else {
        echo "   ✗ Directory is NOT writable\n";
        echo "   Run: chmod -R 775 storage/\n";
    }
} else {
    echo "   ⚠ Directory does not exist: $storagePath\n";
    echo "   Creating directory...\n";
    if (mkdir($storagePath, 0775, true)) {
        echo "   ✓ Directory created successfully\n";
    } else {
        echo "   ✗ Failed to create directory\n";
    }
}
echo "\n";

// 4. Test create dummy image
echo "4. Test Image Creation:\n";
try {
    $testImage = imagecreatetruecolor(100, 100);
    $bgColor = imagecolorallocate($testImage, 255, 255, 255);
    imagefill($testImage, 0, 0, $bgColor);
    
    echo "   ✓ Test image created (100x100)\n";
    
    // Test WebP conversion
    ob_start();
    imagewebp($testImage, null, 80);
    $webpData = ob_get_clean();
    
    if ($webpData && strlen($webpData) > 0) {
        echo "   ✓ WebP conversion working (size: " . strlen($webpData) . " bytes)\n";
    } else {
        echo "   ✗ WebP conversion failed\n";
    }
    
    imagedestroy($testImage);
} catch (Exception $e) {
    echo "   ✗ Error: " . $e->getMessage() . "\n";
}
echo "\n";

// 5. Summary
echo "================================================\n";
echo "Summary:\n";
echo "================================================\n";
if (extension_loaded('gd') && function_exists('imagewebp')) {
    echo "✓ System ready for photo upload!\n";
    echo "✓ GD extension active with WebP support\n";
    echo "✓ All required functions available\n\n";
    echo "You can now test upload photo from mobile app.\n";
} else {
    echo "✗ System NOT ready for photo upload\n";
    echo "Please check the errors above.\n";
}
echo "================================================\n";
