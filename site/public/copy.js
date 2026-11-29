document.addEventListener("click", async (event) => {
  const button = event.target.closest("button[data-copy]")
  if (!button) return
  try {
    await navigator.clipboard.writeText(button.dataset.copy)
    button.textContent = "Copied"
    setTimeout(() => (button.textContent = "Copy"), 1500)
  } catch {
    button.textContent = "Press ⌘C"
  }
})
