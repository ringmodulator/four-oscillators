(
s.options.blockSize = 64; // Can be set to any power of 2. 64 is the default.
s.options.hardwareBufferSize = 64;
s.options.sampleRate = 96000;
s.boot;
)

/*

Tone tester for 4 oscillators piece. This should be a GUI with all parameters that will be used in the final piece.

*/

(
SynthDef(
	\voice,
	{
		| out = 0, freq = 110, ffreq = 220, res = 0.5, mul = 0.5 |
		var osc, filter;
		osc = SinOsc.ar(freq: freq, mul: mul.lag(0.5));
		filter = MoogLadder.ar(in: osc, ffreq: ffreq, res: res);
		Out.ar(out, filter * mul);
	}
).add;
)

(
var freq = 110, freqLow = 100, freqHigh = 120, ffreq = 220, ffreqLow = 180, ffreqHigh = 260;

w = Window("Oscillations", Rect(850, 50, 400, 250))
.front
.alwaysOnTop_(true);

v = View(w, Rect(20, 20, w.bounds.width - 20, w.bounds.height - 20));

f = v.addFlowLayout();

~ampSpec = ControlSpec(0.0, 1.0, 4);

~osc1 = Synth.new(
	\voice,
	[
		\freq, freq;
		\ffreq, ffreq;
		\mul, 0.5;
		\out, 0;
		\res, 1;
	]
).register;

~osc1Freq = Slider(v, 150@30)
.action_({
	arg obj;
	var osc1Freq = obj.value.linexp(0,1,freqLow,freqHigh);
	if(
		~osc1.isPlaying,
		{
			~osc1.set(\freq, osc1Freq);
		};
	);
	~osc1FreqBox.value_(osc1Freq);
})
.value_(freq.explin(freqLow,freqHigh,0,1));

~osc1FreqBox = NumberBox(v, 80@30)
.value_(freq)
.clipLo_(freqLow)
.clipHi_(freqHigh)
.decimals_(2)
.action_({
	arg obj;
	~osc1Freq.valueAction_(obj.value.explin(freqLow,freqHigh,0,1));
});

~osc1FreqLabel = StaticText(v, 80@20)
.string_("Osc 1 Freq");

f.nextLine;

~osc1FilterFreq = Slider(v, 150@30)
.action_({
	arg obj;
	var osc1FilterFreq = obj.value.linexp(0,1,ffreqLow,ffreqHigh);
	if(
		~osc1.isPlaying,
		{
			~osc1.set(\ffreq, osc1FilterFreq);
		}
	);
	~osc1FilterFreqBox.value_(osc1FilterFreq);
})
.value_(ffreq.explin(ffreqLow,ffreqHigh,0,1));

~osc1FilterFreqBox = NumberBox(v, 80@30)
.value_(ffreq)
.clipLo_(ffreqLow)
.clipHi_(ffreqHigh)
.decimals_(2)
.action_({
	arg obj;
	~osc1FilterFreq.valueAction_(obj.value.explin(ffreqLow,ffreqHigh,0,1));
});

~osc1FilterFreqLabel = StaticText(v, 100@20)
.string_("Osc 1 Filter Freq");

f.nextLine;

~osc1Res = Slider(v, 150@30)
.action_({
	arg obj;
	var osc1Res = obj.value.linlin(0,1,0,1.5);
	if(
		~osc1.isPlaying,
		{~osc1.set(\res, osc1Res)}
	);
	~osc1ResBox.value_(osc1Res);
})
.value_(0.5.linlin(0,1,0,1.5));

~osc1ResBox = NumberBox(v, 80@30)
.value_(0.5)
.clipLo_(0)
.clipHi_(1.5)
.decimals_(2)
.action_({
	arg obj;
	~osc1Res.valueAction_(obj.value.linlin(0,1.5,0,1));
});

~osc1ResLabel = StaticText(v, 120@20)
.string_("Osc 1 Resonance");

f.nextLine;

~osc1Mul = Slider(v, 150@30)
.action_({
	arg obj;
	var osc1Mul = ~ampSpec.map(obj.value);
	if(
		~osc1.isPlaying,
		{~osc1.set(\mul, osc1Mul)}
	);
	~osc1MulBox.value_(osc1Mul.ampdb);
})
.value_(0.5);

~osc1MulBox = NumberBox(v, 80@30)
.value_(0.5.ampdb)
.clipLo_(0.ampdb)
.clipHi_(1.ampdb)
.decimals_(2)
.action_({
	arg obj;
	~osc1Mul.valueAction_(obj.value.dbamp);
});

~osc1MulLabel = StaticText(v, 120@20)
.string_("Osc 1 Level");

f.nextLine;

CmdPeriod.doOnce({ w.close });

)