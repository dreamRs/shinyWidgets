import $ from "jquery";
import "shiny";
import { updateLabel } from "../modules/utils";
import Treeview from "quercus.js";
import "quercus.js/src/treeview.css";

// Recherche récursive du premier nœud vérifiant `predicate`
function findInTree(data, predicate) {
  for (const node of data || []) {
    if (predicate(node)) {
      return node;
    }
    if (node.children) {
      const result = findInTree(node.children, predicate);
      if (result) {
        return result;
      }
    }
  }
  return null;
}

// `selected` contient des ID de nœuds (cf. documentation R) ; pour rester
// compatible avec l'ancien comportement, on accepte aussi le libellé du nœud.
function findNode(data, value, nameKey) {
  var target = String(value);
  var byId = findInTree(data, node => node.id !== undefined && String(node.id) === target);
  if (byId) return byId;
  return findInTree(data, node => node[nameKey] !== undefined && String(node[nameKey]) === target);
}

function getNameKey(el) {
  return $(el).attr("data-name-key") || "text";
}


var quercusWidgetBinding = new Shiny.InputBinding();

$.extend(quercusWidgetBinding, {
  store: [],
  updateStore: (el, instance) => {
    quercusWidgetBinding.store[el.id] = instance;
  },
  find: scope => {
    return $(scope).find(".quercus-widget");
  },
  getType: el => {
    if ($(el).attr("data-return") == "all") {
      return "sw.tree.all";
    }
    return "sw.tree";
  },
  getValue: el => {
    var tree = quercusWidgetBinding.store[el.id];
    var checked = tree.getSelectedNodes();
    if (checked.length < 1)
      return null;
    var returnValue = $(el).attr("data-return");
    if (returnValue != "all") {
      // "text" = libellé du nœud, lu avec la clé nodeNameKey
      var key = returnValue == "text" ? getNameKey(el) : returnValue;
      checked = checked.map((a) => {
        return a[key];
      });
    }
    return checked;
  },
  setValue: (el, values) => {
    var tree = quercusWidgetBinding.store[el.id];
    // clear values
    const selectedValues = tree.getSelectedNodes();
    selectedValues.forEach(value => {
      tree.selectNodeById(value.id, false);
    });
    // select the one provided
    var nameKey = getNameKey(el);
    [].concat(values || []).forEach(value => {
      var result = findNode(tree.options.data, value, nameKey);
      if (result) {
        tree.selectNodeById(result.id, true);
      }
    });
  },
  subscribe: (el, callback) => {
    $(el).on("change.quercusWidgetBinding", function(e) {
      callback();
    });
  },
  unsubscribe: el => {
    $(el).off(".quercusWidgetBinding");
  },
  receiveMessage: (el, data) => {
    if (data.hasOwnProperty("label")) {
      var label = $("#" + el.id + "-label");
      updateLabel(data.label, label);
    }
    if (data.hasOwnProperty("data")) {
      var tree = quercusWidgetBinding.store[el.id];
      tree.setData(data.data);
    }
    if (data.hasOwnProperty("selected")) {
      quercusWidgetBinding.setValue(el, data.selected);
    }
    $(el).trigger("change");
  },
  initialize: el => {
    var data = el.querySelector('script[data-for="' + el.id + '"]');
    var config = JSON.parse(data.text);
    //console.log(config);
    config.onSelectionChange = function() {
      $(el).trigger("change");
    };
    const tree = new window.Treeview(config);
    quercusWidgetBinding.updateStore(el, tree);
    if (config.hasOwnProperty("selected")) {
      quercusWidgetBinding.setValue(el, config.selected);
    }
  }
});

Shiny.inputBindings.register(
  quercusWidgetBinding,
  "shinyWidgets.quercusWidgetBinding"
);

