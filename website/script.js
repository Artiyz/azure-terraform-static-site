document.addEventListener("DOMContentLoaded", () => {
  const button = document.getElementById("status-button");
  const status = document.getElementById("status-text");

  if (!button || !status) {
    console.error("Deployment-check elements were not found.");
    return;
  }

  button.addEventListener("click", () => {
    status.textContent =
      "Success: the website and JavaScript were deployed through Terraform.";
  });
});
