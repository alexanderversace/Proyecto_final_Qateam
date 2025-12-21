
function fn() {

  var env = karate.env || 'qa';

  var config = {
    env: env,
    baseUrl: 'https://api.qateamperu.com',

    // 🔐 TOKEN GLOBAL (no expuesto en los feature)
    authToken: '39|ijHkJCNAtVNOylLqwebVe75lkYGihz2hoMzywXTy'
  };

  return config;
}