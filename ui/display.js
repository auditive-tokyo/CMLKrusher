// Drawing code for the three displays (jsui, mgraphics). ES5: Max 8's jsui
// does not take newer JavaScript.
//
// tools/build_display.py puts this after the curve functions translated from
// dsp/cmlkrusher.genexpr (mech_shape, tube_shape, lowpass_coeffs,
// comp_curve_gain, ...) and writes device/cmlkrusher_display.js. Edit this
// file, not the generated one.
//
// The box's first argument picks the view: dist, filter or comp. The controls
// arrive as the same "name value" messages gen~ gets (mech 0.34, filter_on 1),
// plus "sr <Hz>" from dspstate~.

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;
autowatch = 1;

var view = jsarguments.length > 1 ? String(jsarguments[1]) : "dist";

var state = {
	dist_on: 1, mech: 0, tube: 0,
	filter_on: 0, cutoff: 1, res: 0,
	comp_on: 0, comp: 0,
	sr: 48000
};

var COLOR_BACKGROUND = [0.12, 0.12, 0.12, 1];
var COLOR_GRID = [1, 1, 1, 0.1];
var COLOR_ACTIVE = [0.42, 0.82, 0.92, 1];
var COLOR_INACTIVE = [0.55, 0.55, 0.55, 1];
var POINTS = 96;
var PAD = 2;

var FREQ_LOW = 20;
var FREQ_HIGH = 20000;
var DB_TOP = 24;
var DB_BOTTOM = -36;

function anything() {
	if (arguments.length > 0 && state.hasOwnProperty(messagename)) {
		state[messagename] = Number(arguments[0]);
		mgraphics.redraw();
	}
}

// ---------------------------------------------------------------- curves

// Same conditions as the DSP: each stage runs only when it is switched on
// and, for the distortion stages, turned above 0.
function dist_out(x) {
	var y = x;
	var mech = clamp(state.mech, 0, 1);
	var tube = clamp(state.tube, 0, 1);
	if (state.dist_on >= 0.5 && mech > 0) {
		y = mech_shape(y, mech);
	}
	if (state.dist_on >= 0.5 && tube > 0) {
		y = tube_shape(y, tube);
	}
	return y;
}

// Steady-state curve for a constant level: the input gain from the amount,
// then the limiter curve above 0.31. The DSP only ever lowers the gain, so
// where the curve would raise it (small amounts) the level passes as it is.
function comp_out(x) {
	if (state.comp_on < 0.5) {
		return x;
	}
	var ig = 1 / (1 - min(clamp(state.comp, 0, 1), 0.99));
	var level = x * ig;
	return level > 0.31 ? level * min(comp_curve_gain(level, ig), 1) : level;
}

function filter_db(hz) {
	if (state.filter_on < 0.5) {
		return 0;
	}
	var c = lowpass_coeffs(clamp(state.cutoff, 0, 1), clamp(state.res, 0, 1), state.sr);
	var b0 = c[0], b1 = c[1], a1 = c[2], a2 = c[3];
	var w = twopi * hz / state.sr;
	var c1 = Math.cos(w), s1 = Math.sin(w);
	var c2 = Math.cos(2 * w), s2 = Math.sin(2 * w);
	var nr = b0 + b1 * c1 + b0 * c2, ni = -(b1 * s1 + b0 * s2);
	var dr = 1 + a1 * c1 + a2 * c2, di = -(a1 * s1 + a2 * s2);
	var power = (nr * nr + ni * ni) / (dr * dr + di * di);
	return 10 * log10(max(power, 1e-12));
}

// ---------------------------------------------------------------- drawing

function paint() {
	var size = mgraphics.size;
	var w = size[0], h = size[1];
	var left = PAD, top = PAD, width = w - 2 * PAD, height = h - 2 * PAD;

	mgraphics.set_source_rgba(COLOR_BACKGROUND);
	mgraphics.rectangle_rounded(0, 0, w, h, 4, 4);
	mgraphics.fill();

	var on, points;
	if (view === "filter") {
		on = state.filter_on >= 0.5;
		points = filter_points(left, top, width, height);
	} else if (view === "comp") {
		on = state.comp_on >= 0.5;
		points = curve_points(comp_out, 0, left, top, width, height);
	} else {
		on = state.dist_on >= 0.5;
		points = curve_points(dist_out, -1, left, top, width, height);
	}

	// Keep the line inside the box (a resonance peak can rise above the top).
	mgraphics.set_source_rgba(on ? COLOR_ACTIVE : COLOR_INACTIVE);
	mgraphics.set_line_width(1.5);
	mgraphics.set_line_join("round");
	for (var i = 0; i < points.length; i++) {
		var y = clamp(points[i][1], top, top + height);
		if (i === 0) {
			mgraphics.move_to(points[i][0], y);
		} else {
			mgraphics.line_to(points[i][0], y);
		}
	}
	mgraphics.stroke();
}

// Transfer curve on a square grid from `low` to 1 on both axes, with the
// unity line behind it.
function curve_points(curve, low, left, top, width, height) {
	function px(v) { return left + (v - low) / (1 - low) * width; }
	function py(v) { return top + (1 - (v - low) / (1 - low)) * height; }

	mgraphics.set_source_rgba(COLOR_GRID);
	mgraphics.set_line_width(1);
	mgraphics.move_to(px(low), py(low));
	mgraphics.line_to(px(1), py(1));
	if (low < 0) {
		mgraphics.move_to(px(0), top);
		mgraphics.line_to(px(0), top + height);
		mgraphics.move_to(left, py(0));
		mgraphics.line_to(left + width, py(0));
	}
	mgraphics.stroke();

	var points = [];
	for (var i = 0; i <= POINTS; i++) {
		var x = low + (1 - low) * i / POINTS;
		points.push([px(x), py(curve(x))]);
	}
	return points;
}

// Magnitude response on a log frequency axis, with 0 dB, 100 Hz, 1 kHz and
// 10 kHz lines behind it.
function filter_points(left, top, width, height) {
	var high = min(FREQ_HIGH, state.sr * 0.5);
	var span = Math.log(high / FREQ_LOW);
	function px(hz) { return left + Math.log(hz / FREQ_LOW) / span * width; }
	function py(db) { return top + (DB_TOP - db) / (DB_TOP - DB_BOTTOM) * height; }

	mgraphics.set_source_rgba(COLOR_GRID);
	mgraphics.set_line_width(1);
	mgraphics.move_to(left, py(0));
	mgraphics.line_to(left + width, py(0));
	var marks = [100, 1000, 10000];
	for (var m = 0; m < marks.length; m++) {
		if (marks[m] < high) {
			mgraphics.move_to(px(marks[m]), top);
			mgraphics.line_to(px(marks[m]), top + height);
		}
	}
	mgraphics.stroke();

	var points = [];
	for (var i = 0; i <= POINTS; i++) {
		var hz = FREQ_LOW * Math.exp(span * i / POINTS);
		points.push([px(hz), py(filter_db(hz))]);
	}
	return points;
}
