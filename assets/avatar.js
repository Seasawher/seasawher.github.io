const reducedMotion = matchMedia("(prefers-reduced-motion: reduce)");

document.addEventListener("click", event => {
  const image = event.target.closest(".avatar")?.querySelector("img");
  if (!image) return;

  if (reducedMotion.matches) {
    image.animate({ borderColor: ["#8bbcf7", "white"] }, 350);
    return;
  }

  image.animate({ transform: ["rotateY(0turn)", "rotateY(3turn)"] }, {
    duration: 1600,
    easing: "cubic-bezier(.22, .55, .4, 1)",
    // Each click adds momentum without resetting the current rotation.
    composite: "add",
  });
});
