document.addEventListener("click", async (event) => {
  const button = event.target.closest("button[data-copy]")
  if (!button) return
  try {
    await navigator.clipboard.writeText(button.dataset.copy)
    button.textContent = "Copied"
    button.dataset.copied = ""
  } catch {
    button.textContent = "Press ⌘C"
  }
  clearTimeout(button.resetTimer)
  button.resetTimer = setTimeout(() => {
    button.textContent = "Copy"
    delete button.dataset.copied
  }, 1500)
})
