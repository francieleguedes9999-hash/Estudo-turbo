package com.franguedes25.estudoturboia;

import android.Manifest;
import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.provider.MediaStore;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.webkit.JavascriptInterface;
import android.webkit.CookieManager;
import android.webkit.PermissionRequest;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

import androidx.browser.customtabs.CustomTabsIntent;
import androidx.core.content.FileProvider;

import com.google.android.gms.ads.AdError;
import com.google.android.gms.ads.AdListener;
import com.google.android.gms.ads.AdRequest;
import com.google.android.gms.ads.AdSize;
import com.google.android.gms.ads.AdView;
import com.google.android.gms.ads.FullScreenContentCallback;
import com.google.android.gms.ads.LoadAdError;
import com.google.android.gms.ads.MobileAds;
import com.google.android.gms.ads.interstitial.InterstitialAd;
import com.google.android.gms.ads.interstitial.InterstitialAdLoadCallback;
import com.google.android.gms.ads.rewarded.RewardedAd;
import com.google.android.gms.ads.rewarded.RewardedAdLoadCallback;
import com.google.android.ump.ConsentInformation;
import com.google.android.ump.ConsentRequestParameters;
import com.google.android.ump.UserMessagingPlatform;

import java.io.File;
import com.android.billingclient.api.AcknowledgePurchaseParams;
import com.android.billingclient.api.BillingClient;
import com.android.billingclient.api.BillingClientStateListener;
import com.android.billingclient.api.BillingFlowParams;
import com.android.billingclient.api.BillingResult;
import com.android.billingclient.api.PendingPurchasesParams;
import com.android.billingclient.api.ProductDetails;
import com.android.billingclient.api.Purchase;
import com.android.billingclient.api.QueryProductDetailsParams;
import com.android.billingclient.api.QueryPurchasesParams;
import java.util.Collections;

import org.json.JSONObject;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * Estudo Turbo IA — invólucro Android (WebView) com AdMob nativo.
 *
 * Carrega o site de produção e expõe window.AndroidBridge para a ponte JS
 * já existente no index.html (v114):
 *   showBanner(idBloco, local, idCallback)       -> banner fixo embaixo
 *   showInterstitial(idBloco, local, idCallback) -> intersticial tela cheia
 *   showRewarded(idBloco, local, idCallback)     -> premiado (ok só com recompensa)
 *   hideBanner()
 * Retornar true = assumiu; ao terminar chama
 * window.__estudoTurboAnuncioCallback(idCallback, ok).
 * Premium nunca chama a ponte (regra fica no site).
 */
public class MainActivity extends Activity {

    private static final String SITE = "https://estudo-turbo-30.vercel.app/";
    private static final String BANNER_ID = "ca-app-pub-9961232618967599/5212317588";
    private static final String INTERSTITIAL_ID = "ca-app-pub-9961232618967599/3899235914";
    private static final String REWARDED_ID = "ca-app-pub-9961232618967599/6300525205";
    private static final int REQ_FILE = 1001;
    private static final int REQ_CAMERA = 1002;

    private WebView webView;
    private FrameLayout bannerContainer;
    private AdView bannerView;
    private String bannerCallbackId;
    private InterstitialAd interstitialAd;
    private RewardedAd rewardedAd;
    private ValueCallback<Uri[]> fileCallback;
    private Uri cameraUri;
    private final AtomicBoolean adsStarted = new AtomicBoolean(false);
    private final Handler handler = new Handler(Looper.getMainLooper());
    private boolean adsReady = false;
    private boolean interstitialLoading = false;
    private boolean rewardedLoading = false;
    private String pendingBannerUnit;
    private String pendingBannerCallback;
    private String pendingInterstitialCallback;
    private String pendingRewardedCallback;
    private String pendingOAuthCallbackUrl;
    private boolean webPageLoaded = false;
    private TextView splashView;
    private BillingClient billingClient;
    private String pendingPremiumCallback;
    private String pendingPremiumSku;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        FrameLayout frame = new FrameLayout(this);
        frame.setBackgroundColor(0xFF0E0F13);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(0xFF0E0F13);
        frame.addView(root, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        // Splash nativa imediata: nunca tela preta esperando o WebView/rede.
        splashView = new TextView(this);
        splashView.setText("\u26A1\nEstudo Turbo IA\nCarregando\u2026");
        splashView.setTextColor(0xFFF4F3F1);
        splashView.setTextSize(20);
        splashView.setGravity(Gravity.CENTER);
        splashView.setBackgroundColor(0xFF0E0F13);
        frame.addView(splashView, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        webView = new WebView(this);
        webView.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        root.addView(webView);

        bannerContainer = new FrameLayout(this);
        bannerContainer.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        root.addView(bannerContainer);
        // Android novo desenha atrás da barra de navegação: reserva o
        // espaço dela para o banner não ficar escondido atrás dos botões.
        root.setOnApplyWindowInsetsListener((v, insets) -> {
            int bottom = insets.getInsets(WindowInsets.Type.systemBars()).bottom;
            v.setPadding(0, 0, 0, bottom);
            return insets;
        });
        setContentView(frame);

        WebSettings s = webView.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setDatabaseEnabled(true);
        s.setMediaPlaybackRequiresUserGesture(false);
        s.setAllowFileAccess(true);
        s.setSupportMultipleWindows(false);
        webView.addJavascriptInterface(new AndroidBridge(), "AndroidBridge");
        initBilling();

        webView.setWebViewClient(new WebViewClient() {
            @Override
            public void onPageFinished(WebView view, String url) {
                super.onPageFinished(view, url);
                webPageLoaded = true;
                if (splashView != null) splashView.setVisibility(View.GONE);
                // Entrega o retorno do Google que chegou por deep link.
                // Antes webPageLoaded nunca virava true: o callback ficava
                // preso para sempre e a pessoa voltava a tela de login.
                deliverPendingOAuthCallback();
            }
            @Override
            public boolean shouldOverrideUrlLoading(WebView view, WebResourceRequest request) {
                Uri url = request.getUrl();
                String host = url.getHost() == null ? "" : url.getHost();
                // O site do app fica no WebView. OAuth do Google/Supabase
                // precisa abrir no navegador seguro, nunca no WebView.
                if (host.endsWith("estudo-turbo-30.vercel.app")) {
                    return false;
                }
                if (host.endsWith("supabase.co") || host.endsWith("accounts.google.com")) {
                    openOAuthExternal(url.toString());
                    return true;
                }
                try {
                    startActivity(new Intent(Intent.ACTION_VIEW, url));
                } catch (Exception ignored) { }
                return true;
            }
        });


        webView.setWebChromeClient(new WebChromeClient() {
            @Override
            public void onPermissionRequest(PermissionRequest request) {
                // Câmera/microfone pedidos pela página (foto da correção).
                runOnUiThread(() -> {
                    if (checkSelfPermission(Manifest.permission.CAMERA)
                            != PackageManager.PERMISSION_GRANTED) {
                        requestPermissions(new String[]{Manifest.permission.CAMERA}, REQ_CAMERA);
                    }
                    request.grant(request.getResources());
                });
            }

            @Override
            public boolean onShowFileChooser(WebView view, ValueCallback<Uri[]> callback,
                                             FileChooserParams params) {
                if (fileCallback != null) fileCallback.onReceiveValue(null);
                fileCallback = callback;

                // Respeita o tipo que a pagina pediu (accept do input):
                // PDF abre seletor de PDF, audio abre seletor de audio,
                // texto abre documentos. So foto (image/*) oferece camera.
                // Antes era sempre image/* + camera, entao PDF e musica
                // importada nunca apareciam para escolher no app.
                String[] accepts = params != null ? params.getAcceptTypes() : null;
                java.util.List<String> mimes = new java.util.ArrayList<>();
                boolean querImagem = false, querOutro = false;
                if (accepts != null) {
                    for (String a : accepts) {
                        if (a == null) continue;
                        for (String parte : a.split(",")) {
                            String t = parte.trim().toLowerCase(java.util.Locale.ROOT);
                            if (t.isEmpty()) continue;
                            if (t.equals(".pdf")) t = "application/pdf";
                            else if (t.equals(".mp3")) t = "audio/mpeg";
                            else if (t.equals(".m4a")) t = "audio/mp4";
                            else if (t.equals(".aac")) t = "audio/aac";
                            else if (t.equals(".ogg")) t = "audio/ogg";
                            else if (t.equals(".wav")) t = "audio/wav";
                            else if (t.equals(".flac")) t = "audio/flac";
                            else if (t.equals(".webm")) t = "audio/webm";
                            else if (t.equals(".txt") || t.equals(".md")) t = "text/plain";
                            else if (t.startsWith(".")) continue;
                            if (!mimes.contains(t)) mimes.add(t);
                            if (t.startsWith("image/")) querImagem = true; else querOutro = true;
                        }
                    }
                }
                boolean soImagem = querImagem && !querOutro;
                boolean multiplo = params != null
                        && params.getMode() == FileChooserParams.MODE_OPEN_MULTIPLE;

                Intent pick = new Intent(Intent.ACTION_GET_CONTENT);
                pick.addCategory(Intent.CATEGORY_OPENABLE);
                pick.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
                if (mimes.size() == 1) {
                    pick.setType(mimes.get(0));
                } else if (mimes.size() > 1) {
                    pick.setType("*/*");
                    pick.putExtra(Intent.EXTRA_MIME_TYPES, mimes.toArray(new String[0]));
                } else {
                    pick.setType("*/*");
                }
                if (multiplo) pick.putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true);

                String titulo = soImagem ? "Escolher foto" : "Escolher arquivo";
                Intent chooser = Intent.createChooser(pick, titulo);

                if (soImagem) {
                    Intent camera = new Intent(MediaStore.ACTION_IMAGE_CAPTURE);
                    try {
                        File dir = new File(getCacheDir(), "camera");
                        //noinspection ResultOfMethodCallIgnored
                        dir.mkdirs();
                        File photo = File.createTempFile("foto_", ".jpg", dir);
                        cameraUri = FileProvider.getUriForFile(
                                MainActivity.this, getPackageName() + ".fileprovider", photo);
                        camera.putExtra(MediaStore.EXTRA_OUTPUT, cameraUri);
                        camera.addFlags(Intent.FLAG_GRANT_WRITE_URI_PERMISSION
                                | Intent.FLAG_GRANT_READ_URI_PERMISSION);
                        chooser.putExtra(Intent.EXTRA_INITIAL_INTENTS, new Intent[]{camera});
                    } catch (Exception e) {
                        cameraUri = null;
                    }
                } else {
                    cameraUri = null;
                }
                try {
                    startActivityForResult(chooser, REQ_FILE);
                } catch (Exception e) {
                    fileCallback = null;
                    return false;
                }
                return true;
            }
        });

        if (savedInstanceState != null) {
            webView.restoreState(savedInstanceState);
        } else {
            webView.loadUrl(SITE);
        }

        handleOAuthIntent(getIntent());
        requestConsentThenStartAds();
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        handleOAuthIntent(intent);
    }

    private void handleOAuthIntent(Intent intent) {
        if (intent == null || intent.getData() == null) return;
        Uri data = intent.getData();
        if ("com.franguedes25.estudoturboia".equals(data.getScheme())
                && "login-callback".equals(data.getHost())) {
            pendingOAuthCallbackUrl = data.toString();
            deliverPendingOAuthCallback();
        }
    }

    private void deliverPendingOAuthCallback() {
        if (!webPageLoaded || pendingOAuthCallbackUrl == null || webView == null) return;
        final String callbackUrl = pendingOAuthCallbackUrl;
        String js = "(function(){if(window.__estudoTurboOAuthCallback){window.__estudoTurboOAuthCallback("
                + JSONObject.quote(callbackUrl) + ");return 'ok';}return 'wait';})();";
        webView.evaluateJavascript(js, value -> {
            if (value != null && value.contains("ok")) {
                if (callbackUrl.equals(pendingOAuthCallbackUrl)) pendingOAuthCallbackUrl = null;
            } else {
                // Pagina ainda montando: tenta de novo sem perder o retorno.
                handler.postDelayed(this::deliverPendingOAuthCallback, 700);
            }
        });
    }

    private boolean openOAuthExternal(String url) {
        try {
            Uri uri = Uri.parse(url);
            String host = uri.getHost() == null ? "" : uri.getHost();
            if (!"https".equalsIgnoreCase(uri.getScheme())
                    || !(host.endsWith("supabase.co") || host.endsWith("accounts.google.com"))) {
                return false;
            }
            try {
                new CustomTabsIntent.Builder()
                        .setShowTitle(true)
                        .build()
                        .launchUrl(this, uri);
            } catch (Exception customTabError) {
                startActivity(new Intent(Intent.ACTION_VIEW, uri));
            }
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    /** Consentimento UMP (obrigatório p/ EEA) e depois inicializa o AdMob. */
    private void requestConsentThenStartAds() {
        ConsentInformation consent = UserMessagingPlatform.getConsentInformation(this);
        ConsentRequestParameters params = new ConsentRequestParameters.Builder().build();
        consent.requestConsentInfoUpdate(this, params,
                () -> UserMessagingPlatform.loadAndShowConsentFormIfRequired(this,
                        formError -> startAdsIfAllowed(consent)),
                error -> startAdsIfAllowed(consent));
        // Se já podia pedir anúncio de sessões anteriores, não espera.
        if (consent.canRequestAds()) startAdsIfAllowed(consent);
    }

    private void startAdsIfAllowed(ConsentInformation consent) {
        if (!consent.canRequestAds()) return;
        if (!adsStarted.compareAndSet(false, true)) return;
        MobileAds.initialize(this, status -> runOnUiThread(() -> {
            adsReady = true;
            loadInterstitial();
            loadRewarded();
            if (pendingBannerCallback != null) {
                String unit = pendingBannerUnit;
                String cb = pendingBannerCallback;
                pendingBannerUnit = null;
                pendingBannerCallback = null;
                showBannerInternal(unit, cb);
            }
        }));
    }

    private void loadInterstitial() {
        if (!adsReady || interstitialLoading || interstitialAd != null) return;
        interstitialLoading = true;
        InterstitialAd.load(this, INTERSTITIAL_ID, new AdRequest.Builder().build(),
                new InterstitialAdLoadCallback() {
                    @Override public void onAdLoaded(InterstitialAd ad) {
                        interstitialLoading = false;
                        interstitialAd = ad;
                        if (pendingInterstitialCallback != null) {
                            String cb = pendingInterstitialCallback;
                            pendingInterstitialCallback = null;
                            showInterstitialInternal(cb);
                        }
                    }
                    @Override public void onAdFailedToLoad(LoadAdError e) {
                        interstitialLoading = false;
                        interstitialAd = null;
                        if (pendingInterstitialCallback != null) {
                            String cb = pendingInterstitialCallback;
                            pendingInterstitialCallback = null;
                            jsCallback(cb, false);
                        }
                    }
                });
    }

    private void showInterstitialInternal(String callbackId) {
        if (interstitialAd == null) { jsCallback(callbackId, false); return; }
        interstitialAd.setFullScreenContentCallback(new FullScreenContentCallback() {
            @Override public void onAdDismissedFullScreenContent() {
                interstitialAd = null;
                loadInterstitial();
                jsCallback(callbackId, true);
            }
            @Override public void onAdFailedToShowFullScreenContent(AdError e) {
                interstitialAd = null;
                loadInterstitial();
                jsCallback(callbackId, false);
            }
        });
        interstitialAd.show(MainActivity.this);
    }

    private void loadRewarded() {
        if (!adsReady || rewardedLoading || rewardedAd != null) return;
        rewardedLoading = true;
        RewardedAd.load(this, REWARDED_ID, new AdRequest.Builder().build(),
                new RewardedAdLoadCallback() {
                    @Override public void onAdLoaded(RewardedAd ad) {
                        rewardedLoading = false;
                        rewardedAd = ad;
                        if (pendingRewardedCallback != null) {
                            String cb = pendingRewardedCallback;
                            pendingRewardedCallback = null;
                            showRewardedInternal(cb);
                        }
                    }
                    @Override public void onAdFailedToLoad(LoadAdError e) {
                        rewardedLoading = false;
                        rewardedAd = null;
                        if (pendingRewardedCallback != null) {
                            String cb = pendingRewardedCallback;
                            pendingRewardedCallback = null;
                            jsCallbackStatus(cb, "indisponivel");
                        }
                    }
                });
    }

    private void showRewardedInternal(String callbackId) {
        if (rewardedAd == null) { jsCallbackStatus(callbackId, "indisponivel"); return; }
        final boolean[] earned = {false};
        rewardedAd.setFullScreenContentCallback(new FullScreenContentCallback() {
            @Override public void onAdDismissedFullScreenContent() {
                rewardedAd = null;
                loadRewarded();
                if (earned[0]) jsCallback(callbackId, true);
                else jsCallbackStatus(callbackId, "nao-concluido");
            }
            @Override public void onAdFailedToShowFullScreenContent(AdError e) {
                rewardedAd = null;
                loadRewarded();
                jsCallbackStatus(callbackId, "indisponivel");
            }
        });
        rewardedAd.show(MainActivity.this, reward -> earned[0] = true);
    }

    private void showBannerInternal(String adUnitId, String callbackId) {
        if (bannerView != null) { // já visível: só confirma
            bannerCallbackId = callbackId;
            jsCallback(callbackId, true);
            return;
        }
        bannerCallbackId = callbackId;
        bannerView = new AdView(MainActivity.this);
        bannerView.setAdUnitId(adUnitId != null && !adUnitId.isEmpty()
                ? adUnitId : BANNER_ID);
        bannerView.setAdSize(AdSize.BANNER);
        bannerView.setAdListener(new AdListener() {
            @Override public void onAdLoaded() { jsCallback(bannerCallbackId, true); }
            @Override public void onAdFailedToLoad(LoadAdError e) {
                String cb = bannerCallbackId;
                bannerCallbackId = null;
                hideBannerInternal();
                jsCallback(cb, false);
            }
        });
        bannerContainer.removeAllViews();
        bannerContainer.addView(bannerView);
        bannerView.loadAd(new AdRequest.Builder().build());
    }

    private void jsCallbackStatus(String id, String status) {
        if (id == null) return;
        runOnUiThread(() -> webView.evaluateJavascript(
                "window.__estudoTurboAnuncioCallback && window.__estudoTurboAnuncioCallback('"
                        + id.replace("'", "") + "','" + status + "');", null));
    }

    private void jsCallback(String id, boolean ok) {
        if (id == null) return;
        runOnUiThread(() -> webView.evaluateJavascript(
                "window.__estudoTurboAnuncioCallback && window.__estudoTurboAnuncioCallback('"
                        + id.replace("'", "") + "'," + ok + ");", null));
    }

    /** Ponte chamada pelo site. Métodos rodam fora da UI thread. */
    public class AndroidBridge {

        @JavascriptInterface
        public boolean openOAuth(String url) {
            final boolean[] result = {false};
            // Custom Tabs precisa abrir na thread principal; a chamada JS
            // aguarda o retorno para saber se conseguiu abrir.
            if (Looper.myLooper() == Looper.getMainLooper()) {
                return openOAuthExternal(url);
            }
            final Object lock = new Object();
            runOnUiThread(() -> {
                result[0] = openOAuthExternal(url);
                synchronized (lock) { lock.notifyAll(); }
            });
            synchronized (lock) {
                try { lock.wait(5000); } catch (InterruptedException ignored) { }
            }
            return result[0];
        }

        @JavascriptInterface
        public boolean showBanner(String adUnitId, String local, String callbackId) {
            runOnUiThread(() -> {
                if (!adsReady) {
                    // Consentimento/inicialização ainda não terminaram:
                    // guarda o pedido e mostra assim que o AdMob liberar.
                    pendingBannerUnit = adUnitId;
                    pendingBannerCallback = callbackId;
                    handler.postDelayed(() -> {
                        if (callbackId != null && callbackId.equals(pendingBannerCallback)) {
                            pendingBannerUnit = null;
                            pendingBannerCallback = null;
                            jsCallback(callbackId, false);
                        }
                    }, 30000);
                    return;
                }
                showBannerInternal(adUnitId, callbackId);
            });
            return true;
        }

        @JavascriptInterface
        public void hideBanner() {
            runOnUiThread(() -> {
                pendingBannerUnit = null;
                pendingBannerCallback = null;
                hideBannerInternal();
            });
        }

        @JavascriptInterface
        public boolean showInterstitial(String adUnitId, String local, String callbackId) {
            runOnUiThread(() -> {
                if (interstitialAd != null) {
                    showInterstitialInternal(callbackId);
                    return;
                }
                // Ainda carregando: espera carregar e mostra, em vez de
                // responder "não" na hora e perder o anúncio.
                if (pendingInterstitialCallback != null) {
                    jsCallback(pendingInterstitialCallback, false);
                }
                pendingInterstitialCallback = callbackId;
                loadInterstitial();
                handler.postDelayed(() -> {
                    if (callbackId != null && callbackId.equals(pendingInterstitialCallback)) {
                        pendingInterstitialCallback = null;
                        jsCallback(callbackId, false);
                    }
                }, 30000);
            });
            return true;
        }

        @JavascriptInterface
        public boolean showRewarded(String adUnitId, String local, String callbackId) {
            runOnUiThread(() -> {
                if (rewardedAd != null) {
                    showRewardedInternal(callbackId);
                    return;
                }
                // Ainda carregando: espera carregar e mostra; sem
                // recompensa continua não liberando.
                if (pendingRewardedCallback != null) {
                    jsCallbackStatus(pendingRewardedCallback, "indisponivel");
                }
                pendingRewardedCallback = callbackId;
                loadRewarded();
                handler.postDelayed(() -> {
                    if (callbackId != null && callbackId.equals(pendingRewardedCallback)) {
                        pendingRewardedCallback = null;
                        jsCallbackStatus(callbackId, "indisponivel");
                    }
                }, 30000);
            });
            return true;
        }

        @JavascriptInterface
        public boolean buyPremium(String sku, String callbackId) {
            pendingPremiumSku = sku;
            pendingPremiumCallback = callbackId;
            runOnUiThread(() -> buyPremiumInternal(sku, callbackId));
            return true;
        }

        @JavascriptInterface
        public boolean restorePremium(String sku, String callbackId) {
            runOnUiThread(() -> restorePremiumInternal(sku, callbackId));
            return true;
        }
    }

    private void initBilling() {
        billingClient = BillingClient.newBuilder(this)
                .setListener((result, purchases) -> {
                    if (result.getResponseCode() == BillingClient.BillingResponseCode.OK && purchases != null) {
                        for (Purchase purchase : purchases) handlePremiumPurchase(purchase, pendingPremiumCallback);
                    } else if (pendingPremiumCallback != null) {
                        premiumCallback(pendingPremiumCallback, false, "");
                    }
                    pendingPremiumCallback = null;
                })
                .enablePendingPurchases(PendingPurchasesParams.newBuilder().enableOneTimeProducts().build())
                .enableAutoServiceReconnection()
                .build();
        billingClient.startConnection(new BillingClientStateListener() {
            @Override public void onBillingSetupFinished(BillingResult result) { }
            @Override public void onBillingServiceDisconnected() { }
        });
    }

    private void premiumCallback(String id, boolean ok, String token) {
        if (id == null) return;
        String safeId = id.replace("'", "");
        String safeToken = token == null ? "" : token.replace("'", "").replace("\\", "");
        runOnUiThread(() -> webView.evaluateJavascript(
                "window.__estudoTurboPremiumCallback && window.__estudoTurboPremiumCallback('"
                        + safeId + "'," + ok + ",'" + safeToken + "');", null));
    }

    private void handlePremiumPurchase(Purchase purchase, String callbackId) {
        if (purchase.getPurchaseState() != Purchase.PurchaseState.PURCHASED) {
            premiumCallback(callbackId, false, "");
            return;
        }
        if (!purchase.isAcknowledged()) {
            AcknowledgePurchaseParams params = AcknowledgePurchaseParams.newBuilder()
                    .setPurchaseToken(purchase.getPurchaseToken()).build();
            billingClient.acknowledgePurchase(params, result ->
                    premiumCallback(callbackId,
                            result.getResponseCode() == BillingClient.BillingResponseCode.OK,
                            purchase.getPurchaseToken()));
        } else {
            premiumCallback(callbackId, true, purchase.getPurchaseToken());
        }
    }

    private void buyPremiumInternal(String sku, String callbackId) {
        if (billingClient == null || !billingClient.isReady()) {
            premiumCallback(callbackId, false, "");
            return;
        }
        QueryProductDetailsParams.Product product = QueryProductDetailsParams.Product.newBuilder()
                .setProductId(sku).setProductType(BillingClient.ProductType.SUBS).build();
        QueryProductDetailsParams params = QueryProductDetailsParams.newBuilder()
                .setProductList(Collections.singletonList(product)).build();
        billingClient.queryProductDetailsAsync(params, (result, detailsList) -> {
            if (result.getResponseCode() != BillingClient.BillingResponseCode.OK
                    || detailsList == null || detailsList.isEmpty()
                    || detailsList.get(0).getSubscriptionOfferDetails() == null
                    || detailsList.get(0).getSubscriptionOfferDetails().isEmpty()) {
                premiumCallback(callbackId, false, "");
                pendingPremiumCallback = null;
                return;
            }
            ProductDetails details = detailsList.get(0);
            String offerToken = details.getSubscriptionOfferDetails().get(0).getOfferToken();
            BillingFlowParams.ProductDetailsParams productParams =
                    BillingFlowParams.ProductDetailsParams.newBuilder()
                            .setProductDetails(details).setOfferToken(offerToken).build();
            BillingFlowParams flowParams = BillingFlowParams.newBuilder()
                    .setProductDetailsParamsList(Collections.singletonList(productParams)).build();
            BillingResult launch = billingClient.launchBillingFlow(this, flowParams);
            if (launch.getResponseCode() != BillingClient.BillingResponseCode.OK) {
                premiumCallback(callbackId, false, "");
                pendingPremiumCallback = null;
            }
        });
    }

    private void restorePremiumInternal(String sku, String callbackId) {
        if (billingClient == null || !billingClient.isReady()) {
            premiumCallback(callbackId, false, "");
            return;
        }
        QueryPurchasesParams params = QueryPurchasesParams.newBuilder()
                .setProductType(BillingClient.ProductType.SUBS).build();
        billingClient.queryPurchasesAsync(params, (result, purchases) -> {
            if (result.getResponseCode() == BillingClient.BillingResponseCode.OK && purchases != null) {
                for (Purchase purchase : purchases) {
                    if (purchase.getProducts().contains(sku)
                            && purchase.getPurchaseState() == Purchase.PurchaseState.PURCHASED) {
                        handlePremiumPurchase(purchase, callbackId);
                        return;
                    }
                }
            }
            premiumCallback(callbackId, false, "");
        });
    }

    private void hideBannerInternal() {
        if (bannerView != null) {
            bannerContainer.removeView(bannerView);
            bannerView.destroy();
            bannerView = null;
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode != REQ_FILE || fileCallback == null) return;
        Uri[] result = null;
        if (resultCode == RESULT_OK) {
            if (data != null && data.getClipData() != null && data.getClipData().getItemCount() > 0) {
                int n = data.getClipData().getItemCount();
                result = new Uri[n];
                for (int i = 0; i < n; i++) result[i] = data.getClipData().getItemAt(i).getUri();
            } else if (data != null && data.getData() != null) {
                result = new Uri[]{data.getData()};
            } else if (cameraUri != null) {
                result = new Uri[]{cameraUri};
            }
        }
        fileCallback.onReceiveValue(result);
        fileCallback = null;
        cameraUri = null;
    }

    @Override
    public void onBackPressed() {
        if (webView.canGoBack()) webView.goBack();
        else super.onBackPressed();
    }

    @Override
    protected void onPause() {
        if (bannerView != null) bannerView.pause();
        // Grava cookies/armazenamento ao sair: fechar rapidinho nao pode
        // perder a sessao guardada do WebView.
        try { CookieManager.getInstance().flush(); } catch (Exception ignored) { }
        webView.onPause();
        super.onPause();
    }

    @Override
    protected void onResume() {
        super.onResume();
        webView.onResume();
        if (bannerView != null) bannerView.resume();
    }

    @Override
    protected void onSaveInstanceState(Bundle outState) {
        super.onSaveInstanceState(outState);
        webView.saveState(outState);
    }

    @Override
    protected void onDestroy() {
        hideBannerInternal();
        webView.destroy();
        super.onDestroy();
    }
}
