s.boot;

/*

For this piece, I'm planning to:

- Use four oscillators and four filters, two in each channel
- Each osc will have envs for volume, frequency, filter frequency, and resonance. Consider making the number of nodes in each env open ended.
- The piece will use both binaural beating and beating between frequencies in each speaker.

*/

// Instrument
// Parameter envs will be an array of arrays, with parameters for all the envelopes
// Parameter out will be 0 or 1, for hard panning.

SynthDef(
	\drone,
	{
		| envs, out = 0 |
		var snd;

		Out.ar(out, snd);
	}
).add;

(

/*
Score format:
[channel,
[vol levels],
[vol times],
[freqs],
[freq times],
[ffreqs],
[ffreq times],
[resonances],
[resonance times]]
*/

var score = [
	[
		0, // channel
		[-inf, -4, -inf], // volume levels
		[30, 30], // volume times
		[110, 111, 110.5], // frequencies
		[25, 35], // frequency times
		[220, 225, 210], // filter frequencies
		[25, 35], // filter frequency times
		[0, 1.2, 0], // resonances
		[40, 20] // resonance times
	],
];

r = Routine({
	score.do
});
)