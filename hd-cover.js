// hd-cover.js — Spicetify extension
// Replaces the small now-playing cover art (64 px) with the 640 px version,
// so themes that enlarge the cover (e.g. StarryNight's spinning disc) stay sharp.
(function hdCover() {
  if (!window.Spicetify?.Player?.data) {
    setTimeout(hdCover, 500);
    return;
  }

  function bigUrl() {
    const u = Spicetify.Player.data?.item?.metadata?.image_xlarge_url;
    if (!u || u.includes("localfile")) return null;
    return "https://i.scdn.co/image/" + u.substring(u.lastIndexOf(":") + 1);
  }

  function fix() {
    const url = bigUrl();
    if (!url) return;
    document.querySelectorAll('[data-testid="cover-art-container"] img').forEach((img) => {
      if (img.src !== url) {
        img.removeAttribute("srcset");
        img.src = url;
      }
    });
  }

  Spicetify.Player.addEventListener("songchange", () => setTimeout(fix, 300));
  new MutationObserver(fix).observe(document.body, {
    subtree: true,
    childList: true,
    attributes: true,
    attributeFilter: ["src", "srcset"],
  });
  fix();
  console.log("[hd-cover] active");
})();
