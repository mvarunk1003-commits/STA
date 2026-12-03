/**
 * Automated Flutter Release Build Script
 * Builds production APK for SSTPA Organization Management
 */
const { execSync } = require('child_process');
const path = require('path');
const fs = require('fs');

const rootDir = path.resolve(__dirname, '..');
const mobileDir = path.join(rootDir, 'mobile_app');
const defaultFlutterPath = 'C:\\Users\\mvaru\\flutter\\bin\\flutter.bat';

function findFlutter() {
  if (fs.existsSync(defaultFlutterPath)) {
    return `"${defaultFlutterPath}"`;
  }
  try {
    execSync('flutter --version', { stdio: 'ignore' });
    return 'flutter';
  } catch (e) {
    throw new Error('Flutter SDK not found. Please install Flutter or check your PATH.');
  }
}

async function runBuild() {
  console.log('====================================================');
  console.log('📱 STARTING FLUTTER RELEASE APK BUILD');
  console.log('====================================================');

  const flutterCmd = findFlutter();
  console.log(`Using Flutter: ${flutterCmd}`);
  console.log(`Working Directory: ${mobileDir}\n`);

  console.log('📦 1. Fetching dependencies (flutter pub get)...');
  execSync(`${flutterCmd} pub get`, { cwd: mobileDir, stdio: 'inherit' });

  console.log('\n🔨 2. Building Release APK (flutter build apk --release)...');
  execSync(`${flutterCmd} build apk --release`, { cwd: mobileDir, stdio: 'inherit' });

  const possibleApkPaths = [
    path.join(mobileDir, 'build', 'app', 'outputs', 'flutter-apk', 'app-release.apk'),
    path.join(mobileDir, 'build', 'app', 'outputs', 'apk', 'release', 'app-release.apk')
  ];
  const apkPath = possibleApkPaths.find(p => fs.existsSync(p));

  if (apkPath) {
    const stats = fs.statSync(apkPath);
    const sizeMb = (stats.size / (1024 * 1024)).toFixed(2);

    // Copy to canonical backend release distribution directory
    const releasesDir = path.join(rootDir, 'backend', 'releases');
    if (!fs.existsSync(releasesDir)) {
      fs.mkdirSync(releasesDir, { recursive: true });
    }
    const targetApk = path.join(releasesDir, 'app-release.apk');
    fs.copyFileSync(apkPath, targetApk);

    console.log('\n====================================================');
    console.log('🎉 APK RELEASE BUILD SUCCESSFUL!');
    console.log(`📂 Output File: ${targetApk}`);
    console.log(`📦 Size:        ${sizeMb} MB`);
    console.log('🌐 Available at endpoint: /download/apk');
    console.log('====================================================');
  } else {
    throw new Error(`APK build finished but output file not found in build directory.`);
  }
}

runBuild().catch(err => {
  console.error('\n❌ Build failed:', err.message);
  process.exit(1);
});
