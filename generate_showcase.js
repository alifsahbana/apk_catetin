const fs = require('fs');
const path = require('path');
const puppeteer = require('puppeteer-core');

const CHROME_PATH = 'C:\\Program Files\\Google\\Chrome\\Application\\chrome.exe';
const IMAGES_DIR = path.join(__dirname, 'assets', 'images');
const OUTPUT_DIR = path.join(__dirname, 'showcase_ui');
const ARTIFACT_DIR = 'C:\\Users\\uuser\\.gemini\\antigravity\\brain\\3cc51945-c059-4429-b894-2963c61e6e13';

if (!fs.existsSync(OUTPUT_DIR)) {
  fs.mkdirSync(OUTPUT_DIR, { recursive: true });
}

function getBase64Image(filename) {
  const filePath = path.join(IMAGES_DIR, filename);
  if (fs.existsSync(filePath)) {
    const ext = path.extname(filename).replace('.', '').toLowerCase();
    const mime = ext === 'jpg' || ext === 'jpeg' ? 'image/jpeg' : 'image/png';
    return `data:${mime};base64,${fs.readFileSync(filePath).toString('base64')}`;
  }
  return '';
}

const imgAlpukat = getBase64Image('jus_alpukat.png');
const imgMangga = getBase64Image('jus_mangga.png');
const imgJeruk = getBase64Image('jus_jeruk.png');
const imgStrawberry = getBase64Image('jus_strawberry.png');
const imgSemangka = getBase64Image('jus_semangka.png');
const imgMelon = getBase64Image('jus_melon.png');
const imgSquash = getBase64Image('orange_squash.png');
const imgEsTeh = getBase64Image('es_teh.png');
const imgHero = getBase64Image('splash_hero.png');
const imgLogo = getBase64Image('logo.png');

console.log('Generating HTML showcase content...');

const htmlContent = `<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8">
  <title>Catetin UI Showcase</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Caveat:wght@700&family=Poppins:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Rounded:opsz,wght,FILL,GRAD@24,600,0,0" rel="stylesheet" />
  <style>
    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      font-family: 'Poppins', sans-serif;
      -webkit-font-smoothing: antialiased;
    }
    body {
      background: #E8F5E9;
      display: flex;
      justify-content: center;
      align-items: center;
      padding: 40px;
    }
    #showcase-board {
      background: linear-gradient(135deg, #ECFDF5 0%, #F0FDF4 50%, #E6F4EA 100%);
      padding: 48px;
      border-radius: 36px;
      display: grid;
      grid-template-columns: repeat(4, 340px);
      grid-gap: 32px;
      box-shadow: 0 20px 60px rgba(16, 185, 129, 0.12);
    }
    .phone-mockup {
      width: 340px;
      height: 720px;
      background: #FFFFFF;
      border-radius: 40px;
      box-shadow: 0 16px 36px rgba(0, 0, 0, 0.08), 0 2px 8px rgba(0, 0, 0, 0.04);
      position: relative;
      overflow: hidden;
      border: 8px solid #FFFFFF;
      display: flex;
      flex-direction: column;
    }
    /* Status Bar */
    .status-bar {
      height: 32px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 0 20px;
      font-size: 11px;
      font-weight: 700;
      color: #0F172A;
      z-index: 10;
      position: absolute;
      top: 0;
      left: 0;
      right: 0;
    }
    .status-bar.white-text {
      color: #FFFFFF;
    }
    .status-icons {
      display: flex;
      gap: 5px;
      align-items: center;
    }
    .status-icons svg {
      width: 13px;
      height: 13px;
      fill: currentColor;
    }
    .screen-content {
      flex: 1;
      display: flex;
      flex-direction: column;
      position: relative;
      overflow: hidden;
      background: #F8FAFC;
    }
    /* Navigation Bar */
    .bottom-nav {
      height: 60px;
      background: #FFFFFF;
      border-top: 1px solid #E2E8F0;
      display: flex;
      justify-content: space-around;
      align-items: center;
      padding-bottom: 4px;
      z-index: 5;
    }
    .nav-item {
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: 2px;
      color: #94A3B8;
      font-size: 10px;
      font-weight: 600;
      position: relative;
    }
    .nav-item.active {
      color: #16A34A;
      font-weight: 700;
    }
    .nav-badge {
      position: absolute;
      top: -3px;
      right: -6px;
      background: #F97316;
      color: white;
      font-size: 9px;
      font-weight: 800;
      padding: 1px 5px;
      border-radius: 10px;
    }
    .material-symbols-rounded {
      font-size: 20px;
    }

    /* Screen 1: Splash Screen */
    .splash-screen {
      background: #FFFFFF;
      height: 100%;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: space-between;
      position: relative;
    }
    .splash-top {
      margin-top: 70px;
      display: flex;
      flex-direction: column;
      align-items: center;
      text-align: center;
      padding: 0 28px;
    }
    .splash-logo {
      display: flex;
      align-items: center;
      gap: 6px;
    }
    .splash-logo-icon {
      width: 38px;
      height: 38px;
      background: #DCFCE7;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      color: #16A34A;
    }
    .splash-brand {
      font-size: 30px;
      font-weight: 800;
      color: #15803D;
      letter-spacing: -0.5px;
    }
    .splash-tagline {
      font-size: 13px;
      color: #64748B;
      font-weight: 500;
      margin-top: 10px;
      line-height: 1.4;
    }
    .splash-hero-img {
      width: 100%;
      height: 380px;
      object-fit: cover;
      object-position: bottom;
    }
    .splash-wave {
      position: absolute;
      bottom: 0;
      left: 0;
      right: 0;
      height: 90px;
      background: linear-gradient(180deg, rgba(22, 163, 74, 0.9) 0%, #15803D 100%);
      clip-path: ellipse(75% 100% at 50% 100%);
    }

    /* Screen 2: Beranda / Catat */
    .header-wave {
      background: linear-gradient(135deg, #15803D 0%, #16A34A 100%);
      padding: 40px 18px 24px;
      border-bottom-left-radius: 28px;
      border-bottom-right-radius: 28px;
      color: white;
    }
    .header-top {
      display: flex;
      justify-content: space-between;
      align-items: center;
    }
    .brand-title {
      font-size: 18px;
      font-weight: 800;
      display: flex;
      align-items: center;
      gap: 6px;
    }
    .store-btn {
      background: rgba(255, 255, 255, 0.2);
      width: 32px;
      height: 32px;
      border-radius: 10px;
      display: flex;
      align-items: center;
      justify-content: center;
    }
    .greeting-text {
      font-size: 14px;
      font-weight: 700;
      margin-top: 8px;
    }
    .date-text {
      font-size: 11px;
      color: #BBF7D0;
      font-weight: 500;
    }
    .search-box {
      margin: -14px 14px 10px;
      background: white;
      border-radius: 12px;
      padding: 8px 14px;
      display: flex;
      align-items: center;
      gap: 8px;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.04);
      border: 1px solid #E2E8F0;
    }
    .search-box span {
      font-size: 12px;
      color: #94A3B8;
      font-weight: 500;
    }
    .category-pills {
      display: flex;
      gap: 6px;
      padding: 0 14px 10px;
      overflow: hidden;
    }
    .pill {
      padding: 6px 14px;
      border-radius: 16px;
      font-size: 11px;
      font-weight: 600;
      background: white;
      color: #475569;
      border: 1px solid #E2E8F0;
      white-space: nowrap;
    }
    .pill.active {
      background: #16A34A;
      color: white;
      border-color: #16A34A;
    }
    .pill-add {
      background: #F0FDF4;
      color: #166534;
      border: 1px solid #86EFAC;
      display: flex;
      align-items: center;
      gap: 3px;
      font-weight: 700;
    }
    .juice-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 8px;
      padding: 0 14px;
      flex: 1;
    }
    .juice-card {
      background: white;
      border-radius: 12px;
      border: 1px solid #E2E8F0;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.02);
      overflow: hidden;
      display: flex;
      flex-direction: column;
      position: relative;
    }
    .juice-card-img-wrap {
      width: 100%;
      height: 76px;
      background: #FFFFFF;
      position: relative;
      display: flex;
      align-items: center;
      justify-content: center;
    }
    .juice-card-img {
      width: 100%;
      height: 100%;
      object-fit: contain;
    }
    .card-pencil {
      position: absolute;
      top: 4px;
      left: 4px;
      width: 18px;
      height: 18px;
      background: rgba(255, 255, 255, 0.9);
      border-radius: 50%;
      border: 1px solid #CBD5E1;
      display: flex;
      align-items: center;
      justify-content: center;
      color: #475569;
    }
    .card-pencil span { font-size: 11px; }
    .card-add {
      position: absolute;
      top: 4px;
      right: 4px;
      width: 20px;
      height: 20px;
      background: #16A34A;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      color: white;
      box-shadow: 0 2px 4px rgba(22, 163, 74, 0.3);
    }
    .card-add span { font-size: 14px; }
    .juice-card-info {
      padding: 6px;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
    }
    .juice-name {
      font-size: 11px;
      font-weight: 700;
      color: #0F172A;
      line-height: 1.2;
    }
    .juice-price {
      font-size: 10px;
      font-weight: 700;
      color: #15803D;
      margin-top: 2px;
    }
    .cart-float-bar {
      margin: 8px 14px 10px;
      background: #FFFFFF;
      border-radius: 16px;
      padding: 8px 14px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      border: 1px solid #E2E8F0;
      box-shadow: 0 4px 16px rgba(0, 0, 0, 0.08);
    }
    .cart-left {
      display: flex;
      align-items: center;
      gap: 10px;
    }
    .cart-icon-wrap {
      width: 32px;
      height: 32px;
      background: #F1F5F9;
      border-radius: 10px;
      display: flex;
      align-items: center;
      justify-content: center;
      color: #0F172A;
      position: relative;
    }
    .cart-icon-badge {
      position: absolute;
      top: -3px;
      right: -3px;
      background: #EF4444;
      color: white;
      font-size: 9px;
      font-weight: 800;
      width: 14px;
      height: 14px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
    }
    .cart-price-info {
      display: flex;
      flex-direction: column;
    }
    .cart-label { font-size: 9px; color: #64748B; font-weight: 500; }
    .cart-amount { font-size: 13px; font-weight: 800; color: #0F172A; }
    .cart-btn {
      background: #16A34A;
      color: white;
      padding: 8px 14px;
      border-radius: 12px;
      font-size: 12px;
      font-weight: 700;
      display: flex;
      align-items: center;
      gap: 4px;
    }

    /* Screen 3: Atur Pesanan (Modal Bottom Sheet) */
    .modal-overlay {
      background: rgba(15, 23, 42, 0.45);
      height: 100%;
      display: flex;
      flex-direction: column;
      justify-content: flex-end;
    }
    .bottom-sheet {
      background: #FFFFFF;
      border-top-left-radius: 26px;
      border-top-right-radius: 26px;
      padding: 18px 20px 24px;
      display: flex;
      flex-direction: column;
      gap: 12px;
    }
    .sheet-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
    }
    .sheet-title { font-size: 16px; font-weight: 800; color: #0F172A; }
    .sheet-close { color: #64748B; font-size: 20px; cursor: pointer; }
    .sheet-product {
      display: flex;
      align-items: center;
      gap: 12px;
      background: #F8FAFC;
      padding: 10px;
      border-radius: 12px;
      border: 1px solid #E2E8F0;
    }
    .sheet-product-img {
      width: 50px;
      height: 50px;
      border-radius: 10px;
      object-fit: cover;
      background: white;
    }
    .sheet-prod-name { font-size: 13px; font-weight: 700; color: #0F172A; }
    .sheet-prod-price { font-size: 12px; font-weight: 700; color: #15803D; margin-top: 2px; }
    .sheet-stepper-row {
      display: flex;
      justify-content: space-between;
      align-items: center;
    }
    .sheet-label { font-size: 12px; font-weight: 700; color: #0F172A; }
    .stepper {
      display: flex;
      align-items: center;
      gap: 12px;
    }
    .step-btn {
      width: 32px;
      height: 32px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      background: #F1F5F9;
      color: #0F172A;
      font-weight: 800;
    }
    .step-btn.plus { background: #DCFCE7; color: #16A34A; }
    .step-val { font-size: 14px; font-weight: 700; }
    .segmented-group {
      display: flex;
      gap: 6px;
      background: #F1F5F9;
      padding: 3px;
      border-radius: 10px;
    }
    .segment {
      flex: 1;
      text-align: center;
      padding: 7px;
      font-size: 11px;
      font-weight: 600;
      color: #64748B;
      border-radius: 8px;
    }
    .segment.active {
      background: #16A34A;
      color: white;
      font-weight: 700;
      box-shadow: 0 2px 4px rgba(22, 163, 74, 0.25);
    }
    .note-input {
      background: #F8FAFC;
      border: 1px solid #E2E8F0;
      border-radius: 10px;
      padding: 8px 12px;
      display: flex;
      align-items: center;
      gap: 6px;
      font-size: 11px;
      color: #94A3B8;
    }
    .sheet-add-btn {
      background: #16A34A;
      color: white;
      padding: 12px;
      border-radius: 14px;
      font-size: 13px;
      font-weight: 700;
      text-align: center;
      margin-top: 6px;
      box-shadow: 0 4px 12px rgba(22, 163, 74, 0.3);
    }

    /* Screen 4: Konfirmasi Pesanan */
    .appbar-green {
      background: #16A34A;
      color: white;
      padding: 38px 16px 14px;
      display: flex;
      align-items: center;
      gap: 12px;
    }
    .appbar-title { font-size: 15px; font-weight: 700; }
    .confirm-body {
      padding: 14px;
      flex: 1;
      display: flex;
      flex-direction: column;
      gap: 10px;
    }
    .confirm-item {
      background: white;
      border-radius: 14px;
      border: 1px solid #E2E8F0;
      padding: 10px 12px;
      display: flex;
      align-items: center;
      gap: 10px;
    }
    .confirm-item-img {
      width: 44px;
      height: 44px;
      border-radius: 10px;
      object-fit: cover;
      background: #F8FAFC;
    }
    .confirm-item-info { flex: 1; }
    .confirm-item-name { font-size: 13px; font-weight: 700; color: #0F172A; }
    .confirm-item-sub { font-size: 11px; color: #64748B; margin-top: 1px; }
    .confirm-item-calc { font-size: 11px; font-weight: 600; color: #334155; margin-top: 2px; }
    .summary-card {
      background: white;
      border-radius: 14px;
      border: 1px solid #E2E8F0;
      padding: 12px 14px;
      display: flex;
      flex-direction: column;
      gap: 8px;
    }
    .summary-row {
      display: flex;
      justify-content: space-between;
      font-size: 12px;
      color: #475569;
    }
    .summary-row.total {
      font-size: 14px;
      font-weight: 800;
      color: #0F172A;
      border-top: 1px dashed #E2E8F0;
      padding-top: 8px;
    }
    .summary-total-amount { color: #16A34A; font-size: 16px; font-weight: 800; }
    .cust-name-card {
      background: white;
      border-radius: 12px;
      border: 1px solid #E2E8F0;
      padding: 8px 12px;
      display: flex;
      align-items: center;
      gap: 8px;
    }
    .confirm-buttons {
      display: flex;
      gap: 10px;
      margin-top: auto;
      padding-top: 8px;
    }
    .btn-edit-order {
      flex: 1;
      background: white;
      border: 1px solid #CBD5E1;
      padding: 12px;
      border-radius: 12px;
      font-size: 12px;
      font-weight: 700;
      text-align: center;
      color: #475569;
    }
    .btn-submit-order {
      flex: 1;
      background: #16A34A;
      padding: 12px;
      border-radius: 12px;
      font-size: 12px;
      font-weight: 700;
      text-align: center;
      color: white;
      box-shadow: 0 4px 12px rgba(22, 163, 74, 0.25);
    }

    /* Screen 5: Antrean Pesanan */
    .appbar-white {
      background: white;
      padding: 38px 18px 12px;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }
    .appbar-white-title { font-size: 16px; font-weight: 800; color: #0F172A; }
    .queue-segmented {
      margin: 8px 16px;
      background: #F1F5F9;
      border-radius: 16px;
      padding: 3px;
      display: flex;
    }
    .queue-tab {
      flex: 1;
      padding: 7px;
      text-align: center;
      font-size: 11px;
      font-weight: 700;
      color: #64748B;
      border-radius: 14px;
    }
    .queue-tab.active {
      background: #16A34A;
      color: white;
    }
    .queue-card {
      background: white;
      margin: 6px 14px 10px;
      border-radius: 16px;
      border: 1px solid #E2E8F0;
      padding: 12px;
      box-shadow: 0 2px 8px rgba(0, 0, 0, 0.03);
      display: flex;
      flex-direction: column;
      gap: 8px;
    }
    .queue-card-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
    }
    .queue-num-badge {
      background: #F0FDF4;
      color: #15803D;
      font-size: 14px;
      font-weight: 800;
      padding: 2px 8px;
      border-radius: 8px;
      border: 1px solid #86EFAC;
    }
    .queue-cust-name { font-size: 13px; font-weight: 700; color: #0F172A; margin-left: 6px; }
    .queue-time { font-size: 10px; color: #64748B; display: flex; align-items: center; gap: 3px; }
    .queue-item-box {
      background: #F8FAFC;
      border: 1px solid #E2E8F0;
      border-radius: 12px;
      padding: 8px 10px;
      display: flex;
      flex-direction: column;
      gap: 6px;
    }
    .queue-item-row {
      display: flex;
      align-items: center;
      gap: 8px;
    }
    .queue-item-img {
      width: 38px;
      height: 38px;
      border-radius: 8px;
      object-fit: cover;
      background: white;
      border: 1px solid #E2E8F0;
    }
    .queue-drink-name {
      font-size: 14px;
      font-weight: 800;
      color: #0F172A;
      flex: 1;
    }
    .queue-qty-badge {
      background: #DCFCE7;
      color: #166534;
      font-size: 12px;
      font-weight: 800;
      padding: 3px 8px;
      border-radius: 8px;
      border: 1px solid #86EFAC;
    }
    .badge-tags {
      display: flex;
      gap: 4px;
      flex-wrap: wrap;
    }
    .tag-custom {
      font-size: 9px;
      font-weight: 700;
      padding: 2px 6px;
      border-radius: 6px;
      display: flex;
      align-items: center;
      gap: 2px;
    }
    .tag-red { background: #FEE2E2; color: #DC2626; border: 1px solid #FCA5A5; }
    .tag-amber { background: #FEF3C7; color: #D97706; border: 1px solid #FDE68A; }
    .tag-gray { background: #F1F5F9; color: #475569; border: 1px solid #E2E8F0; }
    .btn-finish-queue {
      background: #16A34A;
      color: white;
      padding: 9px;
      border-radius: 10px;
      font-size: 12px;
      font-weight: 700;
      text-align: center;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 4px;
    }

    /* Screen 6: Riwayat */
    .history-header {
      background: linear-gradient(135deg, #15803D 0%, #16A34A 100%);
      padding: 38px 16px 20px;
      border-bottom-left-radius: 24px;
      border-bottom-right-radius: 24px;
      color: white;
    }
    .period-filter-pill {
      background: white;
      color: #0F172A;
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 5px 12px;
      border-radius: 14px;
      font-size: 11px;
      font-weight: 700;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.08);
      margin-top: 6px;
    }
    .stats-row {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 8px;
      padding: 12px 14px;
    }
    .stat-card {
      background: white;
      border-radius: 12px;
      border: 1px solid #E2E8F0;
      padding: 10px 8px;
      text-align: center;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.02);
    }
    .stat-val { font-size: 13px; font-weight: 800; color: #0F172A; }
    .stat-lbl { font-size: 9px; color: #64748B; font-weight: 600; margin-top: 2px; }
    .tx-section-title {
      font-size: 12px;
      font-weight: 700;
      color: #0F172A;
      padding: 4px 14px;
    }
    .tx-item {
      background: white;
      margin: 4px 14px;
      border-radius: 12px;
      border: 1px solid #E2E8F0;
      padding: 8px 10px;
      display: flex;
      align-items: center;
      gap: 10px;
    }
    .tx-img { width: 34px; height: 34px; border-radius: 8px; object-fit: cover; }
    .tx-info { flex: 1; }
    .tx-code { font-size: 11px; font-weight: 700; color: #0F172A; }
    .tx-name { font-size: 10px; color: #64748B; }
    .tx-amount { font-size: 11px; font-weight: 700; color: #16A34A; }

    /* Screen 7: Pengaturan */
    .store-profile-card {
      background: white;
      margin: 12px 14px;
      border-radius: 14px;
      border: 1px solid #E2E8F0;
      padding: 12px;
      display: flex;
      align-items: center;
      gap: 12px;
    }
    .store-icon-wrap {
      width: 44px;
      height: 44px;
      background: #F0FDF4;
      border-radius: 12px;
      display: flex;
      align-items: center;
      justify-content: center;
      color: #16A34A;
    }
    .store-info-text h3 { font-size: 13px; font-weight: 700; color: #0F172A; }
    .store-info-text p { font-size: 10px; color: #64748B; }
    .settings-list {
      background: white;
      margin: 0 14px;
      border-radius: 14px;
      border: 1px solid #E2E8F0;
      overflow: hidden;
    }
    .setting-item {
      padding: 11px 14px;
      display: flex;
      align-items: center;
      gap: 10px;
      font-size: 12px;
      font-weight: 600;
      color: #334155;
      border-bottom: 1px solid #F1F5F9;
    }
    .setting-item:last-child { border-bottom: none; }
    .thanks-banner {
      background: #F0FDF4;
      border: 1px solid #BBF7D0;
      margin: 14px;
      border-radius: 14px;
      padding: 12px;
      display: flex;
      align-items: center;
      gap: 10px;
      color: #166534;
    }
    .thanks-banner h4 { font-size: 12px; font-weight: 700; }
    .thanks-banner p { font-size: 10px; color: #15803D; }

    /* Screen 8: Brand Poster / Back Cover */
    .brand-poster {
      background: #FFFFFF;
      height: 100%;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: space-between;
      text-align: center;
      padding: 50px 20px 20px;
      position: relative;
    }
    .brand-poster-logo {
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: 8px;
    }
    .brand-poster-title {
      font-size: 32px;
      font-weight: 900;
      color: #16A34A;
      letter-spacing: -0.5px;
    }
    .brand-poster-desc {
      font-size: 13px;
      color: #475569;
      font-weight: 600;
      max-width: 240px;
      line-height: 1.4;
      margin-top: 8px;
    }
    .brand-poster-slogan {
      font-family: 'Caveat', cursive;
      font-size: 26px;
      color: #1E293B;
      font-weight: 700;
      margin: 12px 0;
    }
    .brand-poster-hero {
      width: 100%;
      height: 320px;
      object-fit: cover;
      object-position: bottom;
      border-radius: 16px;
    }
  </style>
</head>
<body>

  <div id="showcase-board">

    <!-- 01. SPLASH SCREEN -->
    <div class="phone-mockup" id="phone-1">
      <div class="status-bar">
        <span>9:41</span>
        <div class="status-icons">
          <svg viewBox="0 0 24 24"><path d="M12 3c-4.97 0-9 4.03-9 9 0 2.12.74 4.07 1.97 5.61L4.35 18.25c-.39.39-.39 1.02 0 1.41.39.39 1.02.39 1.41 0l.64-.64C7.93 20.26 9.88 21 12 21c4.97 0 9-4.03 9-9s-4.03-9-9-9zm0 16c-3.87 0-7-3.13-7-7s3.13-7 7-7 7 3.13 7 7-3.13 7-7 7z"/></svg>
          <svg viewBox="0 0 24 24"><path d="M1 9l2 2c4.97-4.97 13.03-4.97 18 0l2-2C16.93 2.93 7.08 2.93 1 9zm8 8l3 3 3-3c-1.65-1.66-4.34-1.66-6 0zm-4-4l2 2c2.76-2.76 7.24-2.76 10 0l2-2C15.14 9.14 8.87 9.14 5 13z"/></svg>
          <svg viewBox="0 0 24 24"><path d="M17 5v14h4V5h-4zm-6 4v10h4V9h-4zm-6 4v6h4v-6H5z"/></svg>
        </div>
      </div>
      <div class="screen-content splash-screen">
        <div class="splash-top">
          <div class="splash-logo">
            <div class="splash-logo-icon">
              <span class="material-symbols-rounded">eco</span>
            </div>
            <span class="splash-brand">Catetin</span>
          </div>
          <p class="splash-tagline">Catat pesanan, cek kembali, buat, lalu serahkan.</p>
        </div>
        <img class="splash-hero-img" src="${imgHero}" alt="Juice Hero">
        <div class="splash-wave"></div>
      </div>
    </div>

    <!-- 02. BERANDA / CATAT PESANAN -->
    <div class="phone-mockup" id="phone-2">
      <div class="status-bar white-text">
        <span>9:41</span>
        <div class="status-icons">
          <svg viewBox="0 0 24 24"><path d="M12 3c-4.97 0-9 4.03-9 9 0 2.12.74 4.07 1.97 5.61L4.35 18.25c-.39.39-.39 1.02 0 1.41.39.39 1.02.39 1.41 0l.64-.64C7.93 20.26 9.88 21 12 21c4.97 0 9-4.03 9-9s-4.03-9-9-9zm0 16c-3.87 0-7-3.13-7-7s3.13-7 7-7 7 3.13 7 7-3.13 7-7 7z"/></svg>
          <svg viewBox="0 0 24 24"><path d="M1 9l2 2c4.97-4.97 13.03-4.97 18 0l2-2C16.93 2.93 7.08 2.93 1 9zm8 8l3 3 3-3c-1.65-1.66-4.34-1.66-6 0zm-4-4l2 2c2.76-2.76 7.24-2.76 10 0l2-2C15.14 9.14 8.87 9.14 5 13z"/></svg>
          <svg viewBox="0 0 24 24"><path d="M17 5v14h4V5h-4zm-6 4v10h4V9h-4zm-6 4v6h4v-6H5z"/></svg>
        </div>
      </div>
      <div class="screen-content">
        <div class="header-wave">
          <div class="header-top">
            <div class="brand-title">
              <span class="material-symbols-rounded">eco</span> Catetin
            </div>
            <div class="store-btn">
              <span class="material-symbols-rounded" style="font-size:18px;">storefront</span>
            </div>
          </div>
          <div class="greeting-text">Halo, Semangat berjualan! 👏</div>
          <div class="date-text">Sen, 16 Jun 2025</div>
        </div>

        <div class="search-box">
          <span class="material-symbols-rounded">search</span>
          <span>Cari menu...</span>
        </div>

        <div class="category-pills">
          <div class="pill active">Semua</div>
          <div class="pill">Jus Buah</div>
          <div class="pill">Squash</div>
          <div class="pill">Es Teh</div>
          <div class="pill pill-add">
            <span class="material-symbols-rounded" style="font-size:13px;">add</span> Kategori
          </div>
        </div>

        <div class="juice-grid">
          <!-- Alpukat -->
          <div class="juice-card">
            <div class="juice-card-img-wrap">
              <img class="juice-card-img" src="${imgAlpukat}">
              <div class="card-pencil"><span class="material-symbols-rounded">edit</span></div>
              <div class="card-add"><span class="material-symbols-rounded">add</span></div>
            </div>
            <div class="juice-card-info">
              <span class="juice-name">Jus Alpukat</span>
              <span class="juice-price">Rp 15.000</span>
            </div>
          </div>
          <!-- Mangga -->
          <div class="juice-card">
            <div class="juice-card-img-wrap">
              <img class="juice-card-img" src="${imgMangga}">
              <div class="card-pencil"><span class="material-symbols-rounded">edit</span></div>
              <div class="card-add"><span class="material-symbols-rounded">add</span></div>
            </div>
            <div class="juice-card-info">
              <span class="juice-name">Jus Mangga</span>
              <span class="juice-price">Rp 15.000</span>
            </div>
          </div>
          <!-- Jeruk -->
          <div class="juice-card">
            <div class="juice-card-img-wrap">
              <img class="juice-card-img" src="${imgJeruk}">
              <div class="card-pencil"><span class="material-symbols-rounded">edit</span></div>
              <div class="card-add"><span class="material-symbols-rounded">add</span></div>
            </div>
            <div class="juice-card-info">
              <span class="juice-name">Jus Jeruk</span>
              <span class="juice-price">Rp 14.000</span>
            </div>
          </div>
          <!-- Strawberry -->
          <div class="juice-card">
            <div class="juice-card-img-wrap">
              <img class="juice-card-img" src="${imgStrawberry}">
              <div class="card-pencil"><span class="material-symbols-rounded">edit</span></div>
              <div class="card-add"><span class="material-symbols-rounded">add</span></div>
            </div>
            <div class="juice-card-info">
              <span class="juice-name">Jus Strawberry</span>
              <span class="juice-price">Rp 15.000</span>
            </div>
          </div>
          <!-- Semangka -->
          <div class="juice-card">
            <div class="juice-card-img-wrap">
              <img class="juice-card-img" src="${imgSemangka}">
              <div class="card-pencil"><span class="material-symbols-rounded">edit</span></div>
              <div class="card-add"><span class="material-symbols-rounded">add</span></div>
            </div>
            <div class="juice-card-info">
              <span class="juice-name">Jus Semangka</span>
              <span class="juice-price">Rp 14.000</span>
            </div>
          </div>
          <!-- Es Teh -->
          <div class="juice-card">
            <div class="juice-card-img-wrap">
              <img class="juice-card-img" src="${imgEsTeh}">
              <div class="card-pencil"><span class="material-symbols-rounded">edit</span></div>
              <div class="card-add"><span class="material-symbols-rounded">add</span></div>
            </div>
            <div class="juice-card-info">
              <span class="juice-name">Es Teh Manis</span>
              <span class="juice-price">Rp 5.000</span>
            </div>
          </div>
        </div>

        <div class="cart-float-bar">
          <div class="cart-left">
            <div class="cart-icon-wrap">
              <span class="material-symbols-rounded" style="font-size:18px;">shopping_cart</span>
              <div class="cart-icon-badge">2</div>
            </div>
            <div class="cart-price-info">
              <span class="cart-label">Total</span>
              <span class="cart-amount">Rp 30.000</span>
            </div>
          </div>
          <div class="cart-btn">
            Lanjut <span class="material-symbols-rounded" style="font-size:14px;">arrow_forward</span>
          </div>
        </div>

        <div class="bottom-nav">
          <div class="nav-item active">
            <span class="material-symbols-rounded">sync</span> Catat
          </div>
          <div class="nav-item">
            <span class="material-symbols-rounded">groups</span> Antrean
          </div>
          <div class="nav-item">
            <span class="material-symbols-rounded">schedule</span> Riwayat
          </div>
        </div>
      </div>
    </div>

    <!-- 03. ATUR PESANAN (BOTTOM SHEET) -->
    <div class="phone-mockup" id="phone-3">
      <div class="status-bar white-text">
        <span>9:41</span>
        <div class="status-icons">
          <svg viewBox="0 0 24 24"><path d="M12 3c-4.97 0-9 4.03-9 9 0 2.12.74 4.07 1.97 5.61L4.35 18.25c-.39.39-.39 1.02 0 1.41.39.39 1.02.39 1.41 0l.64-.64C7.93 20.26 9.88 21 12 21c4.97 0 9-4.03 9-9s-4.03-9-9-9zm0 16c-3.87 0-7-3.13-7-7s3.13-7 7-7 7 3.13 7 7-3.13 7-7 7z"/></svg>
          <svg viewBox="0 0 24 24"><path d="M1 9l2 2c4.97-4.97 13.03-4.97 18 0l2-2C16.93 2.93 7.08 2.93 1 9zm8 8l3 3 3-3c-1.65-1.66-4.34-1.66-6 0zm-4-4l2 2c2.76-2.76 7.24-2.76 10 0l2-2C15.14 9.14 8.87 9.14 5 13z"/></svg>
          <svg viewBox="0 0 24 24"><path d="M17 5v14h4V5h-4zm-6 4v10h4V9h-4zm-6 4v6h4v-6H5z"/></svg>
        </div>
      </div>
      <div class="screen-content">
        <div class="modal-overlay">
          <div class="bottom-sheet">
            <div class="sheet-header">
              <span class="sheet-title">Atur Pesanan</span>
              <span class="sheet-close material-symbols-rounded">close</span>
            </div>

            <div class="sheet-product">
              <img class="sheet-product-img" src="${imgStrawberry}">
              <div>
                <div class="sheet-prod-name">Jus Strawberry</div>
                <div class="sheet-prod-price">Rp 15.000</div>
              </div>
            </div>

            <div class="sheet-stepper-row">
              <span class="sheet-label">Jumlah</span>
              <div class="stepper">
                <div class="step-btn">-</div>
                <span class="step-val">1</span>
                <div class="step-btn plus">+</div>
              </div>
            </div>

            <div>
              <span class="sheet-label">Tingkat Gula</span>
              <div class="segmented-group" style="margin-top:6px;">
                <div class="segment active">Normal</div>
                <div class="segment">Sedikit</div>
                <div class="segment">Tanpa</div>
              </div>
            </div>

            <div>
              <span class="sheet-label">Tingkat Es</span>
              <div class="segmented-group" style="margin-top:6px;">
                <div class="segment active">Normal</div>
                <div class="segment">Sedikit</div>
                <div class="segment">Tanpa</div>
              </div>
            </div>

            <div>
              <span class="sheet-label">Catatan (Opsional)</span>
              <div class="note-input" style="margin-top:6px;">
                <span class="material-symbols-rounded" style="font-size:16px;">edit_note</span>
                <span>Contoh: tanpa biji, jangan manis...</span>
              </div>
            </div>

            <div class="sheet-add-btn">
              Tambah ke Pesanan
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 04. KONFIRMASI PESANAN -->
    <div class="phone-mockup" id="phone-4">
      <div class="status-bar white-text">
        <span>9:41</span>
        <div class="status-icons">
          <svg viewBox="0 0 24 24"><path d="M12 3c-4.97 0-9 4.03-9 9 0 2.12.74 4.07 1.97 5.61L4.35 18.25c-.39.39-.39 1.02 0 1.41.39.39 1.02.39 1.41 0l.64-.64C7.93 20.26 9.88 21 12 21c4.97 0 9-4.03 9-9s-4.03-9-9-9zm0 16c-3.87 0-7-3.13-7-7s3.13-7 7-7 7 3.13 7 7-3.13 7-7 7z"/></svg>
          <svg viewBox="0 0 24 24"><path d="M1 9l2 2c4.97-4.97 13.03-4.97 18 0l2-2C16.93 2.93 7.08 2.93 1 9zm8 8l3 3 3-3c-1.65-1.66-4.34-1.66-6 0zm-4-4l2 2c2.76-2.76 7.24-2.76 10 0l2-2C15.14 9.14 8.87 9.14 5 13z"/></svg>
          <svg viewBox="0 0 24 24"><path d="M17 5v14h4V5h-4zm-6 4v10h4V9h-4zm-6 4v6h4v-6H5z"/></svg>
        </div>
      </div>
      <div class="screen-content">
        <div class="appbar-green">
          <span class="material-symbols-rounded">arrow_back</span>
          <span class="appbar-title">Konfirmasi Pesanan</span>
        </div>

        <div class="confirm-body">
          <!-- Item 1 -->
          <div class="confirm-item">
            <img class="confirm-item-img" src="${imgStrawberry}">
            <div class="confirm-item-info">
              <div class="confirm-item-name">Jus Strawberry</div>
              <div class="confirm-item-sub">Normal • Normal</div>
              <div class="confirm-item-calc">1 × Rp 15.000</div>
            </div>
            <span class="material-symbols-rounded" style="font-size:18px; color:#94A3B8;">edit</span>
          </div>

          <!-- Item 2 -->
          <div class="confirm-item">
            <img class="confirm-item-img" src="${imgMangga}">
            <div class="confirm-item-info">
              <div class="confirm-item-name">Jus Mangga</div>
              <div class="confirm-item-sub">Sedikit • Normal</div>
              <div class="confirm-item-calc">1 × Rp 15.000</div>
            </div>
            <span class="material-symbols-rounded" style="font-size:18px; color:#94A3B8;">edit</span>
          </div>

          <!-- Summary Box -->
          <div class="summary-card">
            <div class="summary-row">
              <span>Subtotal</span>
              <span>Rp 30.000</span>
            </div>
            <div class="summary-row">
              <span>Diskon</span>
              <span>- Rp 0</span>
            </div>
            <div class="summary-row total">
              <span>Total</span>
              <span class="summary-total-amount">Rp 30.000</span>
            </div>
          </div>

          <!-- Customer Name Input -->
          <div style="margin-top:4px;">
            <span style="font-size:11px; font-weight:700; color:#0F172A;">Nama Pelanggan (Optional)</span>
            <div class="cust-name-card" style="margin-top:4px;">
              <span class="material-symbols-rounded" style="font-size:16px; color:#64748B;">person</span>
              <span style="font-size:11px; color:#475569;">Pelanggan umum</span>
            </div>
          </div>

          <!-- Action Buttons -->
          <div class="confirm-buttons">
            <div class="btn-edit-order">Ubah Pesanan</div>
            <div class="btn-submit-order">Pesanan Benar</div>
          </div>
        </div>
      </div>
    </div>

    <!-- 05. ANTREAN PESANAN -->
    <div class="phone-mockup" id="phone-5">
      <div class="status-bar">
        <span>9:41</span>
        <div class="status-icons">
          <svg viewBox="0 0 24 24"><path d="M12 3c-4.97 0-9 4.03-9 9 0 2.12.74 4.07 1.97 5.61L4.35 18.25c-.39.39-.39 1.02 0 1.41.39.39 1.02.39 1.41 0l.64-.64C7.93 20.26 9.88 21 12 21c4.97 0 9-4.03 9-9s-4.03-9-9-9zm0 16c-3.87 0-7-3.13-7-7s3.13-7 7-7 7 3.13 7 7-3.13 7-7 7z"/></svg>
          <svg viewBox="0 0 24 24"><path d="M1 9l2 2c4.97-4.97 13.03-4.97 18 0l2-2C16.93 2.93 7.08 2.93 1 9zm8 8l3 3 3-3c-1.65-1.66-4.34-1.66-6 0zm-4-4l2 2c2.76-2.76 7.24-2.76 10 0l2-2C15.14 9.14 8.87 9.14 5 13z"/></svg>
          <svg viewBox="0 0 24 24"><path d="M17 5v14h4V5h-4zm-6 4v10h4V9h-4zm-6 4v6h4v-6H5z"/></svg>
        </div>
      </div>
      <div class="screen-content">
        <div class="appbar-white">
          <span class="appbar-white-title">Antrean Pesanan</span>
          <span class="material-symbols-rounded" style="color:#475569;">notifications</span>
        </div>

        <div class="queue-segmented">
          <div class="queue-tab active">Aktif (2)</div>
          <div class="queue-tab">Selesai</div>
        </div>

        <!-- Card #003 -->
        <div class="queue-card">
          <div class="queue-card-header">
            <div style="display:flex; align-items:center;">
              <span class="queue-num-badge">#003</span>
              <span class="queue-cust-name">Rina</span>
            </div>
            <span class="queue-time">
              <span class="material-symbols-rounded" style="font-size:12px;">schedule</span> 2 mnt lalu
            </span>
          </div>

          <div class="queue-item-box">
            <div class="queue-item-row">
              <img class="queue-item-img" src="${imgAlpukat}">
              <span class="queue-drink-name">Jus Alpukat</span>
              <span class="queue-qty-badge">1x</span>
            </div>
            <div class="badge-tags">
              <span class="tag-custom tag-red">🚫 Tanpa Gula</span>
              <span class="tag-custom tag-gray">✓ Es Normal</span>
            </div>
          </div>

          <div class="queue-item-box">
            <div class="queue-item-row">
              <img class="queue-item-img" src="${imgMangga}">
              <span class="queue-drink-name">Jus Mangga</span>
              <span class="queue-qty-badge">1x</span>
            </div>
            <div class="badge-tags">
              <span class="tag-custom tag-gray">✓ Gula Normal</span>
              <span class="tag-custom tag-red">🚫 Tanpa Es</span>
            </div>
          </div>

          <div class="btn-finish-queue">
            <span class="material-symbols-rounded" style="font-size:15px;">check_circle</span> Selesai & Serahkan
          </div>
        </div>

        <!-- Card #004 -->
        <div class="queue-card" style="margin-top:0;">
          <div class="queue-card-header">
            <div style="display:flex; align-items:center;">
              <span class="queue-num-badge">#004</span>
              <span class="queue-cust-name">Andi</span>
            </div>
            <span class="queue-time">
              <span class="material-symbols-rounded" style="font-size:12px;">schedule</span> 1 mnt lalu
            </span>
          </div>

          <div class="queue-item-box">
            <div class="queue-item-row">
              <img class="queue-item-img" src="${imgStrawberry}">
              <span class="queue-drink-name">Jus Strawberry</span>
              <span class="queue-qty-badge">1x</span>
            </div>
            <div class="badge-tags">
              <span class="tag-custom tag-amber">🍯 Sedikit Gula</span>
              <span class="tag-custom tag-gray">✓ Es Normal</span>
            </div>
          </div>

          <div class="btn-finish-queue" style="background:#F0FDF4; color:#15803D; border:1px solid #86EFAC;">
            <span class="material-symbols-rounded" style="font-size:15px;">hourglass_top</span> Sedang Dibuat
          </div>
        </div>

        <div class="bottom-nav">
          <div class="nav-item">
            <span class="material-symbols-rounded">sync</span> Catat
          </div>
          <div class="nav-item active">
            <span class="material-symbols-rounded">groups</span> Antrean
            <div class="nav-badge">2</div>
          </div>
          <div class="nav-item">
            <span class="material-symbols-rounded">schedule</span> Riwayat
          </div>
        </div>
      </div>
    </div>

    <!-- 06. RIWAYAT PENJUALAN -->
    <div class="phone-mockup" id="phone-6">
      <div class="status-bar white-text">
        <span>9:41</span>
        <div class="status-icons">
          <svg viewBox="0 0 24 24"><path d="M12 3c-4.97 0-9 4.03-9 9 0 2.12.74 4.07 1.97 5.61L4.35 18.25c-.39.39-.39 1.02 0 1.41.39.39 1.02.39 1.41 0l.64-.64C7.93 20.26 9.88 21 12 21c4.97 0 9-4.03 9-9s-4.03-9-9-9zm0 16c-3.87 0-7-3.13-7-7s3.13-7 7-7 7 3.13 7 7-3.13 7-7 7z"/></svg>
          <svg viewBox="0 0 24 24"><path d="M1 9l2 2c4.97-4.97 13.03-4.97 18 0l2-2C16.93 2.93 7.08 2.93 1 9zm8 8l3 3 3-3c-1.65-1.66-4.34-1.66-6 0zm-4-4l2 2c2.76-2.76 7.24-2.76 10 0l2-2C15.14 9.14 8.87 9.14 5 13z"/></svg>
          <svg viewBox="0 0 24 24"><path d="M17 5v14h4V5h-4zm-6 4v10h4V9h-4zm-6 4v6h4v-6H5z"/></svg>
        </div>
      </div>
      <div class="screen-content">
        <div class="history-header">
          <div style="font-size:16px; font-weight:800;">Riwayat Penjualan</div>
          <div class="period-filter-pill">
            <span class="material-symbols-rounded" style="font-size:14px; color:#16A34A;">calendar_today</span>
            <span>Hari Ini</span>
            <span class="material-symbols-rounded" style="font-size:14px;">expand_more</span>
          </div>
        </div>

        <div class="stats-row">
          <div class="stat-card">
            <span class="material-symbols-rounded" style="color:#16A34A; font-size:18px;">payments</span>
            <div class="stat-val">Rp 245.000</div>
            <div class="stat-lbl">Total Pendapatan</div>
          </div>
          <div class="stat-card">
            <span class="material-symbols-rounded" style="color:#2563EB; font-size:18px;">receipt_long</span>
            <div class="stat-val">16</div>
            <div class="stat-lbl">Total Pesanan</div>
          </div>
          <div class="stat-card">
            <span class="material-symbols-rounded" style="color:#F97316; font-size:18px;">local_cafe</span>
            <div class="stat-val">32</div>
            <div class="stat-lbl">Total Gelas</div>
          </div>
        </div>

        <div class="tx-section-title">Daftar Transaksi</div>

        <div class="tx-item">
          <img class="tx-img" src="${imgAlpukat}">
          <div class="tx-info">
            <div class="tx-code">#004 • 15:45</div>
            <div class="tx-name">Andi</div>
          </div>
          <span class="tx-amount">Rp 15.000</span>
          <span class="material-symbols-rounded" style="font-size:16px; color:#CBD5E1;">chevron_right</span>
        </div>

        <div class="tx-item">
          <img class="tx-img" src="${imgMangga}">
          <div class="tx-info">
            <div class="tx-code">#003 • 15:40</div>
            <div class="tx-name">Rina</div>
          </div>
          <span class="tx-amount">Rp 30.000</span>
          <span class="material-symbols-rounded" style="font-size:16px; color:#CBD5E1;">chevron_right</span>
        </div>

        <div class="tx-item">
          <img class="tx-img" src="${imgEsTeh}">
          <div class="tx-info">
            <div class="tx-code">#002 • 15:32</div>
            <div class="tx-name">Budi</div>
          </div>
          <span class="tx-amount">Rp 20.000</span>
          <span class="material-symbols-rounded" style="font-size:16px; color:#CBD5E1;">chevron_right</span>
        </div>

        <div class="tx-item">
          <img class="tx-img" src="${imgStrawberry}">
          <div class="tx-info">
            <div class="tx-code">#001 • 15:20</div>
            <div class="tx-name">Siti</div>
          </div>
          <span class="tx-amount">Rp 15.000</span>
          <span class="material-symbols-rounded" style="font-size:16px; color:#CBD5E1;">chevron_right</span>
        </div>

        <div class="bottom-nav">
          <div class="nav-item">
            <span class="material-symbols-rounded">sync</span> Catat
          </div>
          <div class="nav-item">
            <span class="material-symbols-rounded">groups</span> Antrean
          </div>
          <div class="nav-item active">
            <span class="material-symbols-rounded">schedule</span> Riwayat
          </div>
        </div>
      </div>
    </div>

    <!-- 07. PENGATURAN -->
    <div class="phone-mockup" id="phone-7">
      <div class="status-bar">
        <span>9:41</span>
        <div class="status-icons">
          <svg viewBox="0 0 24 24"><path d="M12 3c-4.97 0-9 4.03-9 9 0 2.12.74 4.07 1.97 5.61L4.35 18.25c-.39.39-.39 1.02 0 1.41.39.39 1.02.39 1.41 0l.64-.64C7.93 20.26 9.88 21 12 21c4.97 0 9-4.03 9-9s-4.03-9-9-9zm0 16c-3.87 0-7-3.13-7-7s3.13-7 7-7 7 3.13 7 7-3.13 7-7 7z"/></svg>
          <svg viewBox="0 0 24 24"><path d="M1 9l2 2c4.97-4.97 13.03-4.97 18 0l2-2C16.93 2.93 7.08 2.93 1 9zm8 8l3 3 3-3c-1.65-1.66-4.34-1.66-6 0zm-4-4l2 2c2.76-2.76 7.24-2.76 10 0l2-2C15.14 9.14 8.87 9.14 5 13z"/></svg>
          <svg viewBox="0 0 24 24"><path d="M17 5v14h4V5h-4zm-6 4v10h4V9h-4zm-6 4v6h4v-6H5z"/></svg>
        </div>
      </div>
      <div class="screen-content">
        <div class="appbar-white">
          <span class="appbar-white-title">Pengaturan</span>
        </div>

        <div class="store-profile-card">
          <div class="store-icon-wrap">
            <span class="material-symbols-rounded">storefront</span>
          </div>
          <div class="store-info-text" style="flex:1;">
            <h3>Toko Sehat Juice</h3>
            <p>Jus Segar, Hidup Sehat</p>
          </div>
          <span class="material-symbols-rounded" style="color:#94A3B8; font-size:18px;">edit</span>
        </div>

        <div class="settings-list">
          <div class="setting-item">
            <span class="material-symbols-rounded" style="color:#16A34A;">restaurant_menu</span>
            <span style="flex:1;">Kelola Menu</span>
            <span class="material-symbols-rounded" style="color:#CBD5E1;">chevron_right</span>
          </div>
          <div class="setting-item">
            <span class="material-symbols-rounded" style="color:#16A34A;">store</span>
            <span style="flex:1;">Informasi Toko</span>
            <span class="material-symbols-rounded" style="color:#CBD5E1;">chevron_right</span>
          </div>
          <div class="setting-item">
            <span class="material-symbols-rounded" style="color:#16A34A;">settings</span>
            <span style="flex:1;">Pengaturan Aplikasi</span>
            <span class="material-symbols-rounded" style="color:#CBD5E1;">chevron_right</span>
          </div>
          <div class="setting-item">
            <span class="material-symbols-rounded" style="color:#16A34A;">help</span>
            <span style="flex:1;">Bantuan & Panduan</span>
            <span class="material-symbols-rounded" style="color:#CBD5E1;">chevron_right</span>
          </div>
          <div class="setting-item">
            <span class="material-symbols-rounded" style="color:#16A34A;">info</span>
            <span style="flex:1;">Tentang Catetin</span>
            <span class="material-symbols-rounded" style="color:#CBD5E1;">chevron_right</span>
          </div>
        </div>

        <div class="thanks-banner">
          <span class="material-symbols-rounded" style="color:#16A34A; font-size:24px;">favorite</span>
          <div>
            <h4>Terima kasih</h4>
            <p>sudah menggunakan Catetin!</p>
          </div>
        </div>

        <div class="bottom-nav" style="margin-top:auto;">
          <div class="nav-item">
            <span class="material-symbols-rounded">sync</span> Catat
          </div>
          <div class="nav-item">
            <span class="material-symbols-rounded">groups</span> Antrean
          </div>
          <div class="nav-item">
            <span class="material-symbols-rounded">schedule</span> Riwayat
          </div>
        </div>
      </div>
    </div>

    <!-- 08. BRANDING POSTER -->
    <div class="phone-mockup" id="phone-8">
      <div class="screen-content brand-poster">
        <div class="brand-poster-logo">
          <div class="splash-logo-icon" style="width:48px; height:48px;">
            <span class="material-symbols-rounded" style="font-size:28px;">eco</span>
          </div>
          <div class="brand-poster-title">Catetin</div>
          <div class="brand-poster-desc">
            Aplikasi pencatatan pesanan untuk usaha jus & minuman
          </div>
          <div class="brand-poster-slogan">
            Simple. Cepat. Bermanfaat.
          </div>
        </div>
        <img class="brand-poster-hero" src="${imgHero}" alt="Branding Juices">
      </div>
    </div>

  </div>

</body>
</html>
`;

const htmlFilePath = path.join(__dirname, 'showcase_temp.html');
fs.writeFileSync(htmlFilePath, htmlContent);
console.log('Saved showcase HTML to', htmlFilePath);

async function captureScreens() {
  console.log('Launching headless Chrome at', CHROME_PATH);
  const browser = await puppeteer.launch({
    executablePath: CHROME_PATH,
    headless: 'new',
    args: ['--no-sandbox', '--disable-setuid-sandbox', '--disable-gpu']
  });

  const page = await browser.newPage();
  await page.setViewport({ width: 1600, height: 1800, deviceScaleFactor: 2 });
  
  console.log('Loading HTML file in browser...');
  await page.goto('file:///' + htmlFilePath.replace(/\\\\/g, '/'), { waitUntil: 'networkidle0' });

  // 1. Capture Full Master Board (2x4 Showcase Grid)
  console.log('Capturing Master Showcase Board...');
  const boardEl = await page.$('#showcase-board');
  const masterPath = path.join(OUTPUT_DIR, 'CATETIN_UI_SHOWCASE_DOSEN.png');
  await boardEl.screenshot({ path: masterPath, type: 'png' });
  console.log('√ Master Board saved to:', masterPath);

  // Copy to Artifact dir so user can preview and download directly
  const artifactMasterPath = path.join(ARTIFACT_DIR, 'CATETIN_UI_SHOWCASE_DOSEN.png');
  fs.copyFileSync(masterPath, artifactMasterPath);

  // 2. Capture Each Individual Phone Mockup (8 Screens)
  const screens = [
    { id: '#phone-1', name: '01_Splash_Screen.png' },
    { id: '#phone-2', name: '02_Catat_Pesanan.png' },
    { id: '#phone-3', name: '03_Atur_Pesanan.png' },
    { id: '#phone-4', name: '04_Konfirmasi_Pesanan.png' },
    { id: '#phone-5', name: '05_Antrean_Pesanan.png' },
    { id: '#phone-6', name: '06_Riwayat_Penjualan.png' },
    { id: '#phone-7', name: '07_Pengaturan.png' },
    { id: '#phone-8', name: '08_Branding_Catetin.png' }
  ];

  for (const s of screens) {
    const el = await page.$(s.id);
    const screenPath = path.join(OUTPUT_DIR, s.name);
    await el.screenshot({ path: screenPath, type: 'png' });
    console.log(`√ Saved: ${s.name}`);

    // Also copy each to artifact dir
    const artifactPath = path.join(ARTIFACT_DIR, s.name);
    fs.copyFileSync(screenPath, artifactPath);
  }

  await browser.close();
  console.log('ALL SCREENSHOTS SUCCESSFULLY GENERATED!');
}

captureScreens().catch(err => {
  console.error('Error capturing screenshots:', err);
  process.exit(1);
});

