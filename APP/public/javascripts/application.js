// Place your application-specific JavaScript functions and classes here
// This file is automatically included by javascript_include_tag :defaults

// lors du chargement...
window.onload = initialisation

// fonction listant tous les liens et .attendant. un clic pour appeler la fonction afficherLoading()
function initialisation() {
    //affecte les "listeners" pour le "onmouseover" des liens de titre des menus
    //
    $$('a').each( function(s) {
         var a = s.onclick;
         s.onclick = function(s){afficherLoading(); a.apply(s);};
    });

    // on s'occupe aussi des submit
    var inputs = document.getElementsByTagName("input");
    for (var i = 0; i < inputs.length; i++) {
        // en cas de clic sur un submit on affiche l'image de chargement
        if (inputs[i].type == "submit" || inputs[i].type == "image") {
            inputs[i].onclick = afficherLoading;  //inputs[i].id
           //inputs[i].addEventListener('click', afficherLoading(inputs[i]), true);
        }
        // on s'assure que lors d'un clic dans un champ texte on sélectionne le contenu
        if (inputs[i].type == "text") {
            inputs[i].onclick = selectionner_input_text(inputs[i].id);
        }
        if (inputs[i].type == "textarea") {
            inputs[i].onclick = selectionner_input_text(inputs[i].id);
        }
    }
    //
    var monDiv = document.getElementById("input_fermer_notice_and_error");
    monDiv.onclick = cacher_div_notice_and_error;
}

// cette fonction sert à sélectionner le champ d'un input text/textarea
function selectionner_input_text(id) {
    var monDiv = document.getElementById(id);
    monDiv.onfocus = monDiv.select;
}

// sert à afficher le div avec une image de chargement
function afficherLoading() {    //id
    // en cas de clic sur un élément ouvrant une nouvelle page, on n'affiche pas le chargement
    //if (id != "ouvre_autre_page") {
        var monDiv = document.getElementById("div_loading_area");
        monDiv.style.display = 'block';
    //}
}

// sert à cacher le div avec une image de chargement
function cacherLoading() {
    var monDiv = document.getElementById("div_loading_area");
    monDiv.style.display = 'none';
}

// sert à cacher le div affichant les messages d'erreurs et de réussite de création-sauvegarde, entre autres...
function cacher_div_notice_and_error() {
    var monDiv = document.getElementById("div_notice");
    if (monDiv) {
        monDiv.style.display = 'none';
    }
    var monDiv = document.getElementById("div_error");
    if (monDiv) {
        monDiv.style.display = 'none';
    }
    monDiv.style.display = 'none';
    var monDiv = document.getElementById("div_flash");
    monDiv.style.display = 'none';
    var monDiv = document.getElementById("div_fermer");
    monDiv.style.display = 'none';
    //
    cacherLoading();
}

// montrer la div div_menu_gestion_scenario_qualite_concurrence et cache la div div_menu_gestion_scenario_marche
function montrer_div_menu_gestion_scenario_qualite_concurrence() {
    var monDiv = document.getElementById("div_menu_gestion_scenario_marche");
    monDiv.style.display = 'none';
    var monDiv = document.getElementById("div_menu_gestion_scenario_qualite_concurrence");
    monDiv.style.display = 'block';
    var monDiv = document.getElementById("div_menu_gestion_scenario_action_evenement");
    monDiv.style.display = 'none';
}

// montrer la div div_menu_gestion_scenario_marche et cache la div div_menu_gestion_scenario_qualite_concurrence
function montrer_div_menu_gestion_scenario_marche() {
    var monDiv = document.getElementById("div_menu_gestion_scenario_marche");
    monDiv.style.display = 'block';
    var monDiv = document.getElementById("div_menu_gestion_scenario_qualite_concurrence");
    monDiv.style.display = 'none';
    var monDiv = document.getElementById("div_menu_gestion_scenario_action_evenement");
    monDiv.style.display = 'none';
}

// montre le div action événement et cache les autres
function montrer_div_menu_gestion_scenario_action_evenements() {
    var monDiv = document.getElementById("div_menu_gestion_scenario_marche");
    monDiv.style.display = 'none';
    var monDiv = document.getElementById("div_menu_gestion_scenario_qualite_concurrence");
    monDiv.style.display = 'none';
    var monDiv = document.getElementById("div_menu_gestion_scenario_action_evenement");
    monDiv.style.display = 'block';
}


function updateSelected(newSelected){
 $$('.selected_entry').each( function (s) { s.removeClassName('selected_entry'); });
 if (newSelected != null){
   newSelected.target.addClassName('selected_entry');
 }
}
