s.boot;

/*

For this piece, I'm planning to:

- Use four oscillators and four filters, two in each stereo channel
- Each osc will have envs for volume, frequency, filter frequency, and resonance. Consider making the number of nodes in each env open ended.
- The piece will use both binaural beating and beating between frequencies in each speaker.

*/

(
SynthDef(
	\drone,
	{
		| out, vols, freqs, ffreqs, resons |
		var maxNodes = 16;
		var resEnv = Env(Array.fill(maxNodes, 1), Array.fill(maxNodes - 1, 1 / maxNodes), Array.fill(maxNodes - 1, -4), maxNodes - 2, nil);
		var osc = LFTri.ar();

		Out.ar(out, snd);
	}
).add;
)


(
var synthGroup = Group(s),
score = [
	[
		0, // channel
		[
			Env([-inf, -4, -inf], [30, 30], 4), // volume env
			Env([110, 111, 110.5], [25, 35], 4), // frequency env
			Env([220, 225, 210], [25, 35], 4), // filter frequency env
			Env([0, 1.2, 0], [40, 20], 4) // resonance env
		]
	],
	[
		1, // channel
		[
			Env([-inf, -4, -inf], [30, 30], 4), // volume env
			Env([110, 110.2, 109.8], [25, 35], 4), // frequency env
			Env([220, 225, 210], [25, 35], 4), // filter frequency env
			Env([0, 1.2, 0], [40, 20], 4) // resonance env
		]
	],
	];

r = Routine({
	score.do({
		|note, c|
		var out = note[0],
		vols = note[1, 0],
		freqs = note[1, 1],
		ffreqs = note[1, 2],
		resons = note[1, 2];

		Synth(\drone,
			[
				\out, out,
				\vols, vols,
				\freqs, freqs,
				\ffreqs, ffreqs,
				\resons, resons],
			synthGroup
		);
		});
	});
)