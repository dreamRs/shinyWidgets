import $ from "jquery";
import "shiny";
import { updateLabel } from "../modules/utils";
import "virtual-select-plugin/dist/virtual-select.min.css";
import "virtual-select-plugin/dist/virtual-select.min.js";
import "tooltip-plugin/dist/tooltip.min.css";
import "tooltip-plugin/dist/tooltip.min.js";

function transpose(data) {
  var res = [];
  var key, i;
  for (key in data) {
    for (i = 0; i < data[key].length; i++) {
      res[i] = res[i] || {};
      if (data[key][i] !== undefined) res[i][key] = data[key][i];
    }
  }
  return res;
}

function makeOptions(options) {
  var newOptions;
  if (options.type == "vector") {
    newOptions = options.choices.map(x => {
      return { label: x, value: x };
    });
  } else if (options.type == "transpose") {
    newOptions = transpose(options.choices);
  } else if (options.type == "transpose_group") {
    var choices = options.choices;
    for (var i = 0; i < choices.length; i++) {
      choices[i].options = transpose(choices[i].options);
    }
    newOptions = choices;
  } else {
    newOptions = options.choices;
  }
  return newOptions;
}

var virtualSelectBinding = new Shiny.InputBinding();

$.extend(virtualSelectBinding, {
  find: scope => {
    return $(scope).find(".virtual-select");
  },
  getValue: el => {
    return el.value;
  },
  setValue: (el, value) => {
    el.setValue(value);
  },
  subscribe: (el, callback) => {
    var updateOn = $(el).attr("data-update");
    if (updateOn == "change") {
      $(el).on("change.virtualSelectBinding", function(e) {
        callback();
      });
    } else {
      // swupdate : mise à jour depuis le serveur (cf. receiveMessage)
      $(el).on("afterClose.virtualSelectBinding reset.virtualSelectBinding swupdate.virtualSelectBinding", function(e) {
        callback();
      });
    }
  },
  unsubscribe: el => {
    $(el).off(".virtualSelectBinding");
  },
  receiveMessage: (el, data) => {
    if (data.hasOwnProperty("label")) {
      var label = $("#" + el.id + "-label");
      updateLabel(data.label, label);
    }

    if (data.hasOwnProperty("options")) {
      var newOptions = makeOptions(data.options);
      el.setOptions(newOptions);
    }

    if (data.hasOwnProperty("value")) {
      el.setValue(data.value);
    }

    if (data.hasOwnProperty("disable")) {
      if (data.disable) {
        el.disable();
      } else {
        el.enable();
      }
    }

    if (data.hasOwnProperty("disabledChoices")) {
      el.setDisabledOptions(data.disabledChoices, true);
    }

    if (data.hasOwnProperty("open")) {
      if (data.open) {
        el.open();
      } else {
        el.close();
      }
    }

    // avec updateOn = "close", une valeur modifiée par le serveur
    // doit être renvoyée sans attendre la fermeture du menu
    if (
      $(el).attr("data-update") != "change" &&
      (data.hasOwnProperty("value") || data.hasOwnProperty("options"))
    ) {
      $(el).trigger("swupdate");
    }
  },
  initialize: el => {
    var data = el.querySelector('script[data-for="' + el.id + '"]');
    data = JSON.parse(data.text);
    var config = data.config;
    config.options = makeOptions(data.options);
    if (config.onServerSearch) {
      config.onServerSearch = window[config.onServerSearch];
    }
    if (config.labelRenderer) {
      config.labelRenderer = window[config.labelRenderer];
    }
    if (config.selectedLabelRenderer) {
      config.selectedLabelRenderer = window[config.selectedLabelRenderer];
    }
    config.ele = el;
    VirtualSelect.init(config);
    if (data.stateInput) {
      $(el).on("afterOpen", function(e) {
        Shiny.setInputValue(el.id + "_open", true);
      });
      $(el).on("afterClose", function(e) {
        Shiny.setInputValue(el.id + "_open", false);
      });
    }
  }
});

Shiny.inputBindings.register(
  virtualSelectBinding,
  "shinyWidgets.virtualSelectBinding"
);

