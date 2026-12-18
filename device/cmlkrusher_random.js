// The Random button, as in the original: only the sections that are on get
// new settings, and no switch, Master, Volume or Dry/Wet changes.
//
//   Dist on:   Mech = gaussian(mean 0, deviation 0.6), Tube = gaussian(0, 1),
//              each clipped to 0..1 (so each is 0 half the time)
//   Filter on: Cutoff, Res = uniform 0..1
//   Comp on:   Amount = uniform 0..1, Phat = on with probability 0.5
//
// Inlet: the same "dist_on 1" style messages that go to gen~, so the script
// knows which sections are on; bang to randomize.
// Outlets: Mech, Tube, Cutoff, Res, Amount (0..100, as the dials take them),
// Phat (0/1).
//
// Runs in the Max 8 [js] object: ES5 only.

inlets = 1;
outlets = 6;
autowatch = 1;

var OUT_MECH = 0;
var OUT_TUBE = 1;
var OUT_CUTOFF = 2;
var OUT_RES = 3;
var OUT_COMP = 4;
var OUT_PHAT = 5;

var sections = { dist_on: 1, filter_on: 0, comp_on: 0 };

function anything() {
	if (sections.hasOwnProperty(messagename) && arguments.length > 0) {
		sections[messagename] = arguments[0];
	}
}

function uniform() {
	return Math.random();
}

// Normal distribution by the polar method, clipped to lo..hi.
function gaussian(mean, deviation, lo, hi) {
	var u, v, s;
	do {
		u = 2 * Math.random() - 1;
		v = 2 * Math.random() - 1;
		s = u * u + v * v;
	} while (s >= 1 || s === 0);
	var value = mean + Math.sqrt(-2 * Math.log(s) / s) * u * deviation;
	return Math.min(Math.max(value, lo), hi);
}

function bang() {
	if (sections.dist_on >= 0.5) {
		outlet(OUT_MECH, 100 * gaussian(0, 0.6, 0, 1));
		outlet(OUT_TUBE, 100 * gaussian(0, 1, 0, 1));
	}
	if (sections.filter_on >= 0.5) {
		outlet(OUT_CUTOFF, 100 * uniform());
		outlet(OUT_RES, 100 * uniform());
	}
	if (sections.comp_on >= 0.5) {
		outlet(OUT_COMP, 100 * uniform());
		outlet(OUT_PHAT, uniform() < 0.5 ? 1 : 0);
	}
}
