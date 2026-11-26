document.addEventListener("DOMContentLoaded", () => {
  document.getElementById('year').textContent = new Date().getFullYear();
  document.getElementById('backend-url').value = window.APP_CONFIG.BACKEND_URL;
  console.log(window.APP_CONFIG.BACKEND_URL)
});


async function executeHTTPRequest(event) {
  event.preventDefault();
  // récupération de l'url
  const backendUrl = document.getElementById('backend-url').value;

  const responsePre = document.getElementById("backend-response");
  try {
    const response = await fetch(backendUrl);
    if (!response.ok) {
      throw new Error(`Erreur lors de la requête : ${response.status}`);
    }

    const result = await response.text();

    // mise à jour de l'interface
    responsePre.textContent = result;
  } catch (error) {
    responsePre.textContent = error.message;
    console.error(error.message);
  }
}
