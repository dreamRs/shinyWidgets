import $ from "jquery";
import "shiny";
import { updateLabel } from "../modules/utils";
import dayjs from "dayjs";
import utc from "dayjs/plugin/utc";
import timezone from "dayjs/plugin/timezone";
dayjs.extend(utc);
dayjs.extend(timezone);
import AirDatepicker from "air-datepicker";
import "air-datepicker/air-datepicker.css";
import "../css/air-datepicker.css";
import localeAR from "air-datepicker/locale/ar";
import localeBG from "air-datepicker/locale/bg";
import localeCS from "air-datepicker/locale/cs";
import localeDA from "air-datepicker/locale/da";
import localeDE from "air-datepicker/locale/de";
import localeEN from "air-datepicker/locale/en";
import localeES from "air-datepicker/locale/es";
import localeFI from "air-datepicker/locale/fi";
import localeFR from "air-datepicker/locale/fr";
import localeHR from "air-datepicker/locale/hr";
import localeHU from "air-datepicker/locale/hu";
import localeIT from "air-datepicker/locale/it";
import localeJA from "air-datepicker/locale/ja";
import localeKO from "air-datepicker/locale/ko";
import localeNL from "air-datepicker/locale/nl";
import localePL from "air-datepicker/locale/pl";
import localePTBR from "air-datepicker/locale/pt-BR";
import localePT from "air-datepicker/locale/pt";
import localeRO from "air-datepicker/locale/ro";
import localeRU from "air-datepicker/locale/ru";
import localeSI from "air-datepicker/locale/si";
import localeSK from "air-datepicker/locale/sk";
import localeTH from "air-datepicker/locale/th";
import localeTR from "air-datepicker/locale/tr";
import localeUK from "air-datepicker/locale/uk";
import localeZH from "air-datepicker/locale/zh";

let locales = {
  AR: localeAR,
  BG: localeBG,
  CS: localeCS,
  DA: localeDA,
  DE: localeDE,
  EN: localeEN,
  ES: localeES,
  FI: localeFI,
  FR: localeFR,
  HR: localeHR,
  HU: localeHU,
  IT: localeIT,
  JA: localeJA,
  KO: localeKO,
  NL: localeNL,
  PL: localePL,
  "PT-BR": localePTBR,
  PT: localePT,
  RO: localeRO,
  RU: localeRU,
  SI: localeSI,
  SK: localeSK,
  TH: localeTH,
  TR: localeTR,
  UK: localeUK,
  ZH: localeZH
};



function format_date(date) {
  return dayjs(date).format('YYYY-MM-DD');
}

// Convertit une valeur venant de R en Date JS.
// Avec un fuseau `tz`, on renvoie une Date locale dont l'heure "murale"
// est celle de `tz` : c'est ce qu'affiche le calendrier, et getValue()
// renvoie cette heure murale que le handler R `air.datetime` relit avec `tz`.
function as_date(options) {
  var tz = options.tz;
  if (tz !== undefined && tz !== null && tz !== "") {
    // nombre = POSIXct en epoch (ms) ; chaîne = date/heure exprimée dans tz
    var d = typeof options.date === "number" ?
      dayjs(options.date).tz(tz) :
      dayjs.tz(options.date, tz);
    return new Date(d.year(), d.month(), d.date(), d.hour(), d.minute(), d.second());
  }
  return dayjs(options.date).toDate();
}

function format_value(date, timepicker) {
  var d = dayjs(date);
  return timepicker ? d.format("YYYY-MM-DD HH:mm:ss") : d.format("YYYY-MM-DD");
}

function today_button(date) {
  return {
    content: dp => dp.locale.today,
    onClick: dp => {
      dp.selectDate(date);
      dp.setViewDate(date);
    }
  };
}

function get_config(el) {
  var config = $(el)
      .parent()
      .parent()
      .find('script[data-for="' + el.id + '"]');
  return JSON.parse(config.html());
}

function onRenderCell(disabledDates, disabledDaysOfWeek, highlightedDates) {
  return ({ date, cellType, datepicker }) => {
    if (cellType == "day") {
      var disabled = false,
        highlighted = 0,
        formatted = format_date(date);

      disabled = disabledDates.filter(function(date) {
        return date == formatted;
      }).length;

      if (disabledDaysOfWeek.includes(dayjs(date).day())) {
        disabled = true;
      }

      highlighted = highlightedDates.filter(function(date) {
        return date == formatted;
      }).length;

      var html = date.getDate();
      var classes = "";
      if (highlighted > 0) {
        html = date.getDate() + '<span class="dp-note"></span>';
        classes = "airdatepicker-highlighted";
      }

      return {
        html: html,
        classes: classes,
        disabled: disabled > 0
      };
    }
  };
}

var AirDatepickerBindings = new Shiny.InputBinding();
$.extend(AirDatepickerBindings, {
  store: [],
  updateStore: (el, instance) => {
    AirDatepickerBindings.store[el.id] = instance;
  },
  initialize: el => {
    var config = get_config(el);
    var options = config.options;
    var tz = config.tz;

    options.locale = locales[config.language];

    if (config.hasOwnProperty("value")) {
      var dateraw = config.value;
      var datedefault = [];
      for (var i = 0; i < dateraw.length; i++) {
        datedefault[i] = as_date({date: dateraw[i], tz: tz});
      }
      options.selectedDates = datedefault;
    }

    if (options.hasOwnProperty("minDate")) {
      options.minDate = as_date({date: options.minDate, tz: tz});
    }
    if (options.hasOwnProperty("maxDate")) {
      options.maxDate = as_date({date: options.maxDate, tz: tz});
    }
    if (options.hasOwnProperty("startDate")) {
      options.startDate = as_date({date: options.startDate, tz: tz});
    }
    if (config.todayButtonAsDate && config.hasOwnProperty("todayButtonDate")) {
      // air-datepicker v3 n'a plus d'option todayButton : on remplace le bouton "today"
      var todayDate = as_date({date: config.todayButtonDate, tz: tz});
      var buttons = [].concat(options.buttons || []);
      options.buttons = buttons.map(b => b === "today" ? today_button(todayDate) : b);
    }
    delete options.todayButton;

    // disable dates
    var disabledDates = [];

    var disabledDaysOfWeek = [];
    if (config.hasOwnProperty("disabledDaysOfWeek")) {
      disabledDaysOfWeek = config.disabledDaysOfWeek;
    }
    var highlightedDates = [];
    if (config.hasOwnProperty("highlightedDates")) {
      highlightedDates = config.highlightedDates;
    }
    options.onRenderCell = onRenderCell(disabledDates, disabledDaysOfWeek, highlightedDates);

    if (config.updateOn == "close") {
      options.onHide = function(isFinished) {
        if (isFinished) {
          $(el).trigger("changeInput");
        }
      };
    } else {
      options.onSelect = function(date, formattedDate, datepicker) {
        $(el).trigger("changeInput");
      };
    }

    var dp = new AirDatepicker(el, options);
    if (config.hasOwnProperty("startView")) {
      dp.date = as_date({date: config.startView, tz: tz});
    }
    if (config.hasOwnProperty("disabledDates")) {
      dp.disableDate(config.disabledDates);
    }
    AirDatepickerBindings.updateStore(el, dp);
    // mémorise les règles de rendu pour les mises à jour partielles
    AirDatepickerBindings.renderRules[el.id] = {
      disabledDaysOfWeek: disabledDaysOfWeek,
      highlightedDates: highlightedDates
    };
  },
  renderRules: {},
  find: scope => {
    return $(scope).find(".sw-air-picker");
  },
  getId: el => {
    return $(el).attr("id");
  },
  getType: el => {
    var config = get_config(el);
    if (config.options.timepicker) {
      return "air.datetime";
    } else {
      return "air.date";
    }
  },
  getValue: el => {
    var config = get_config(el);
    var dp = AirDatepickerBindings.store[el.id];
    var sd = dp.selectedDates;
    var timepicker = config.options.timepicker;
    var res;
    if (typeof sd != "undefined" && sd.length > 0) {
      res = sd.map(function(e) {
        return format_value(e, timepicker);
      });
      return {date: res, tz: config.tz};
    } else {
      return null;
    }
  },
  setValue: (el, options) => {
    var value = [].concat(options.value);
    var tz = options.hasOwnProperty("tz") ? options.tz : get_config(el).tz;
    var newdate = [];
    for (var i = 0; i < value.length; i++) {
      newdate[i] = as_date({date: value[i], tz: tz});
    }
    var dp = AirDatepickerBindings.store[el.id];
    dp.clear();
    dp.selectDate(newdate);
  },
  subscribe: (el, callback) => {
    $(el).on("changeInput.AirDatepickerBinding", function(event) {
      callback();
    });
  },
  unsubscribe: el => {
    $(el).off(".AirDatepickerBinding");
  },
  receiveMessage: (el, data) => {
    var dp = AirDatepickerBindings.store[el.id];
    //console.log(data);
    if (data.clear) {
      dp.clear();
    }
    if (data.show) {
      dp.show();
    }
    if (data.hide) {
      dp.hide();
    }

    if (data.hasOwnProperty("label")) {
      var label = $("#" + el.id + "-label");
      updateLabel(data.label, label);
    }

    var tz = get_config(el).tz;
    if (data.config.hasOwnProperty("options")) {
      var options = data.config.options;

      if (options.hasOwnProperty("minDate")) {
        options.minDate = as_date({date: options.minDate, tz: tz});
      }
      if (options.hasOwnProperty("maxDate")) {
        options.maxDate = as_date({date: options.maxDate, tz: tz});
      }

      if (
        options.hasOwnProperty("disabledDaysOfWeek") ||
        options.hasOwnProperty("highlightedDates")
      ) {
        // on part des règles courantes pour ne pas perdre celle qui n'est pas mise à jour
        var rules = AirDatepickerBindings.renderRules[el.id] || {
          disabledDaysOfWeek: [],
          highlightedDates: []
        };
        if (options.hasOwnProperty("disabledDaysOfWeek")) {
          rules.disabledDaysOfWeek = [].concat(options.disabledDaysOfWeek || []);
          delete options.disabledDaysOfWeek;
        }
        if (options.hasOwnProperty("highlightedDates")) {
          rules.highlightedDates = [].concat(options.highlightedDates || []);
          delete options.highlightedDates;
        }
        AirDatepickerBindings.renderRules[el.id] = rules;
        options.onRenderCell = onRenderCell([], rules.disabledDaysOfWeek, rules.highlightedDates);
      }

      dp.update(options);

      if (options.hasOwnProperty("disabledDates")) {
        if (dp.disabledDates.size > 0) {
          dp.disabledDates.forEach(function (value) {
            dp.enableDate(value);
          });
        }
        dp.disableDate(options.disabledDates);
      }

      if (options.hasOwnProperty("startView")) {
        dp.date = as_date({date: options.startView, tz: tz});
      }
    }

    if (data.hasOwnProperty("placeholder")) {
      $("#" + data.id)[0].placeholder = data.placeholder;
    }

    if (data.config.hasOwnProperty("value")) {
      AirDatepickerBindings.setValue(el, data.config.value);
    }

    $(el).trigger("changeInput");
  }
});
Shiny.inputBindings.register(
  AirDatepickerBindings,
  "shinyWidgets.AirDatepicker"
);

