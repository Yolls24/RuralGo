document.addEventListener("DOMContentLoaded", function () {
    // Coordonnées centrées (exemple : France)
    var map = L.map('map').setView([46.2276, 2.2137], 6);
  
    // Tiles OpenStreetMap
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
        attribution: '&copy; OpenStreetMap contributors'
    }).addTo(map);
  
    // Exemple de services (à remplacer par les coordonnées réelles depuis la base)
    var services = [
      { name: "Courses à domicile", lat: 48.8566, lon: 2.3522 },
      { name: "Jardinage", lat: 45.7640, lon: 4.8357 },
      { name: "Livraison repas", lat: 43.6047, lon: 1.4442 }
    ];
  
    services.forEach(function(service) {
      var marker = L.marker([service.lat, service.lon]).addTo(map);
      marker.bindPopup("<b>" + service.name + "</b><br><a href='https://www.google.com/maps/dir/?api=1&destination=" + service.lat + "," + service.lon + "' target='_blank'>Y aller</a>");
    });
  });
  