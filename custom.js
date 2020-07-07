document.addEventListener("DOMContentLoaded", function(event) {
  // Enable controls on all video tags
  var vids = document.getElementsByTagName('video');
  for ( var i = 0; i < vids.length; i++ ) {
    vids.item(i).controls = true;
  }
});
