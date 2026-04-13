s.options.numInputBusChannels = 0;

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
		osc = LFTri.ar(freq: freq, mul: mul.lag(0.5));
		filter = MoogLadder.ar(in: osc, ffreq: ffreq, res: res);
		Out.ar(out, filter * mul);
	}
).add;
)

(
var freq = 110, freqLow = 108, freqHigh = 112, ffreq = 220, ffreqLow = 216, ffreqHigh = 226;

w = Window("Oscillations", Rect(850, 50, 400, 675))
.front
.alwaysOnTop_(true);

v = View(w, Rect(20, 20, w.bounds.width - 20, w.bounds.height - 20));

f = v.addFlowLayout();

~ampSpec = ControlSpec(0.0, 1.0, 4);

// Oscillator 1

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

~osc1FilterFreqLabel = StaticText(v, 120@20)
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
f.nextLine;
f.nextLine;
f.nextLine;
f.nextLine;
f.nextLine;
f.nextLine;
f.nextLine;

// Oscillator 2

~osc2 = Synth.new(
	\voice,
	[
		\freq, freq;
		\ffreq, ffreq;
		\mul, 0.5;
		\out, 0;
		\res, 1;
	]
).register;

~osc2Freq = Slider(v, 150@30)
.action_({
	arg obj;
	var osc2Freq = obj.value.linexp(0,1,freqLow,freqHigh);
	if(
		~osc2.isPlaying,
		{
			~osc2.set(\freq, osc2Freq);
		};
	);
	~osc2FreqBox.value_(osc2Freq);
})
.value_(freq.explin(freqLow,freqHigh,0,1));

~osc2FreqBox = NumberBox(v, 80@30)
.value_(freq)
.clipLo_(freqLow)
.clipHi_(freqHigh)
.decimals_(2)
.action_({
	arg obj;
	~osc2Freq.valueAction_(obj.value.explin(freqLow,freqHigh,0,1));
});

~osc2FreqLabel = StaticText(v, 80@20)
.string_("Osc 2 Freq");

f.nextLine;

~osc2FilterFreq = Slider(v, 150@30)
.action_({
	arg obj;
	var osc2FilterFreq = obj.value.linexp(0,1,ffreqLow,ffreqHigh);
	if(
		~osc2.isPlaying,
		{
			~osc2.set(\ffreq, osc2FilterFreq);
		}
	);
	~osc2FilterFreqBox.value_(osc2FilterFreq);
})
.value_(ffreq.explin(ffreqLow,ffreqHigh,0,1));

~osc2FilterFreqBox = NumberBox(v, 80@30)
.value_(ffreq)
.clipLo_(ffreqLow)
.clipHi_(ffreqHigh)
.decimals_(2)
.action_({
	arg obj;
	~osc2FilterFreq.valueAction_(obj.value.explin(ffreqLow,ffreqHigh,0,1));
});

~osc2FilterFreqLabel = StaticText(v, 120@20)
.string_("Osc 2 Filter Freq");

f.nextLine;

~osc2Res = Slider(v, 150@30)
.action_({
	arg obj;
	var osc2Res = obj.value.linlin(0,1,0,1.5);
	if(
		~osc2.isPlaying,
		{~osc2.set(\res, osc2Res)}
	);
	~osc2ResBox.value_(osc2Res);
})
.value_(0.5.linlin(0,1,0,1.5));

~osc2ResBox = NumberBox(v, 80@30)
.value_(0.5)
.clipLo_(0)
.clipHi_(1.5)
.decimals_(2)
.action_({
	arg obj;
	~osc2Res.valueAction_(obj.value.linlin(0,1.5,0,1));
});

~osc2ResLabel = StaticText(v, 120@20)
.string_("Osc 2 Resonance");

f.nextLine;

~osc2Mul = Slider(v, 150@30)
.action_({
	arg obj;
	var osc2Mul = ~ampSpec.map(obj.value);
	if(
		~osc2.isPlaying,
		{~osc2.set(\mul, osc2Mul)}
	);
	~osc2MulBox.value_(osc2Mul.ampdb);
})
.value_(0.5);

~osc2MulBox = NumberBox(v, 80@30)
.value_(0.5.ampdb)
.clipLo_(0.ampdb)
.clipHi_(1.ampdb)
.decimals_(2)
.action_({
	arg obj;
	~osc2Mul.valueAction_(obj.value.dbamp);
});

~osc2MulLabel = StaticText(v, 120@20)
.string_("Osc 2 Level");

f.nextLine;
f.nextLine;
f.nextLine;
f.nextLine;
f.nextLine;
f.nextLine;
f.nextLine;
f.nextLine;

// Oscillator 3

~osc3 = Synth.new(
	\voice,
	[
		\freq, freq;
		\ffreq, ffreq;
		\mul, 0.5;
		\out, 1;
		\res, 1;
	]
).register;

~osc3Freq = Slider(v, 150@30)
.action_({
	arg obj;
	var osc3Freq = obj.value.linexp(0,1,freqLow,freqHigh);
	if(
		~osc3.isPlaying,
		{
			~osc3.set(\freq, osc3Freq);
		};
	);
	~osc3FreqBox.value_(osc3Freq);
})
.value_(freq.explin(freqLow,freqHigh,0,1));

~osc3FreqBox = NumberBox(v, 80@30)
.value_(freq)
.clipLo_(freqLow)
.clipHi_(freqHigh)
.decimals_(2)
.action_({
	arg obj;
	~osc3Freq.valueAction_(obj.value.explin(freqLow,freqHigh,0,1));
});

~osc3FreqLabel = StaticText(v, 80@20)
.string_("Osc 3 Freq");

f.nextLine;

~osc3FilterFreq = Slider(v, 150@30)
.action_({
	arg obj;
	var osc3FilterFreq = obj.value.linexp(0,1,ffreqLow,ffreqHigh);
	if(
		~osc3.isPlaying,
		{
			~osc3.set(\ffreq, osc3FilterFreq);
		}
	);
	~osc3FilterFreqBox.value_(osc3FilterFreq);
})
.value_(ffreq.explin(ffreqLow,ffreqHigh,0,1));

~osc3FilterFreqBox = NumberBox(v, 80@30)
.value_(ffreq)
.clipLo_(ffreqLow)
.clipHi_(ffreqHigh)
.decimals_(2)
.action_({
	arg obj;
	~osc3FilterFreq.valueAction_(obj.value.explin(ffreqLow,ffreqHigh,0,1));
});

~osc3FilterFreqLabel = StaticText(v, 120@20)
.string_("Osc 3 Filter Freq");

f.nextLine;

~osc3Res = Slider(v, 150@30)
.action_({
	arg obj;
	var osc3Res = obj.value.linlin(0,1,0,1.5);
	if(
		~osc3.isPlaying,
		{~osc3.set(\res, osc3Res)}
	);
	~osc3ResBox.value_(osc3Res);
})
.value_(0.5.linlin(0,1,0,1.5));

~osc3ResBox = NumberBox(v, 80@30)
.value_(0.5)
.clipLo_(0)
.clipHi_(1.5)
.decimals_(2)
.action_({
	arg obj;
	~osc3Res.valueAction_(obj.value.linlin(0,1.5,0,1));
});

~osc3ResLabel = StaticText(v, 120@20)
.string_("Osc 3 Resonance");

f.nextLine;

~osc3Mul = Slider(v, 150@30)
.action_({
	arg obj;
	var osc3Mul = ~ampSpec.map(obj.value);
	if(
		~osc3.isPlaying,
		{~osc3.set(\mul, osc3Mul)}
	);
	~osc3MulBox.value_(osc3Mul.ampdb);
})
.value_(0.5);

~osc3MulBox = NumberBox(v, 80@30)
.value_(0.5.ampdb)
.clipLo_(0.ampdb)
.clipHi_(1.ampdb)
.decimals_(2)
.action_({
	arg obj;
	~osc3Mul.valueAction_(obj.value.dbamp);
});

~osc3MulLabel = StaticText(v, 120@20)
.string_("Osc 3 Level");

f.nextLine;
f.nextLine;
f.nextLine;
f.nextLine;
f.nextLine;
f.nextLine;
f.nextLine;
f.nextLine;

// Oscillator 4

~osc4 = Synth.new(
	\voice,
	[
		\freq, freq;
		\ffreq, ffreq;
		\mul, 0.5;
		\out, 1;
		\res, 1;
	]
).register;

~osc4Freq = Slider(v, 150@30)
.action_({
	arg obj;
	var osc4Freq = obj.value.linexp(0,1,freqLow,freqHigh);
	if(
		~osc4.isPlaying,
		{
			~osc4.set(\freq, osc4Freq);
		};
	);
	~osc4FreqBox.value_(osc4Freq);
})
.value_(freq.explin(freqLow,freqHigh,0,1));

~osc4FreqBox = NumberBox(v, 80@30)
.value_(freq)
.clipLo_(freqLow)
.clipHi_(freqHigh)
.decimals_(2)
.action_({
	arg obj;
	~osc4Freq.valueAction_(obj.value.explin(freqLow,freqHigh,0,1));
});

~osc4FreqLabel = StaticText(v, 80@20)
.string_("Osc 4 Freq");

f.nextLine;

~osc4FilterFreq = Slider(v, 150@30)
.action_({
	arg obj;
	var osc4FilterFreq = obj.value.linexp(0,1,ffreqLow,ffreqHigh);
	if(
		~osc4.isPlaying,
		{
			~osc4.set(\ffreq, osc4FilterFreq);
		}
	);
	~osc4FilterFreqBox.value_(osc4FilterFreq);
})
.value_(ffreq.explin(ffreqLow,ffreqHigh,0,1));

~osc4FilterFreqBox = NumberBox(v, 80@30)
.value_(ffreq)
.clipLo_(ffreqLow)
.clipHi_(ffreqHigh)
.decimals_(2)
.action_({
	arg obj;
	~osc4FilterFreq.valueAction_(obj.value.explin(ffreqLow,ffreqHigh,0,1));
});

~osc4FilterFreqLabel = StaticText(v, 120@20)
.string_("Osc 4 Filter Freq");

f.nextLine;

~osc4Res = Slider(v, 150@30)
.action_({
	arg obj;
	var osc4Res = obj.value.linlin(0,1,0,1.5);
	if(
		~osc4.isPlaying,
		{~osc4.set(\res, osc4Res)}
	);
	~osc4ResBox.value_(osc4Res);
})
.value_(0.5.linlin(0,1,0,1.5));

~osc4ResBox = NumberBox(v, 80@30)
.value_(0.5)
.clipLo_(0)
.clipHi_(1.5)
.decimals_(2)
.action_({
	arg obj;
	~osc4Res.valueAction_(obj.value.linlin(0,1.5,0,1));
});

~osc4ResLabel = StaticText(v, 120@20)
.string_("Osc 4 Resonance");

f.nextLine;

~osc4Mul = Slider(v, 150@30)
.action_({
	arg obj;
	var osc4Mul = ~ampSpec.map(obj.value);
	if(
		~osc4.isPlaying,
		{~osc4.set(\mul, osc4Mul)}
	);
	~osc4MulBox.value_(osc4Mul.ampdb);
})
.value_(0.5);

~osc4MulBox = NumberBox(v, 80@30)
.value_(0.5.ampdb)
.clipLo_(0.ampdb)
.clipHi_(1.ampdb)
.decimals_(2)
.action_({
	arg obj;
	~osc4Mul.valueAction_(obj.value.dbamp);
});

~osc4MulLabel = StaticText(v, 120@20)
.string_("Osc 4 Level");

CmdPeriod.doOnce({ w.close });

)