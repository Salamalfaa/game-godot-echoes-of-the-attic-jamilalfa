$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent $PSScriptRoot
$audioRoot = Join-Path $projectRoot 'audio'
New-Item -ItemType Directory -Force -Path (Join-Path $audioRoot 'music') | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $audioRoot 'sfx') | Out-Null

$source = @'
using System;
using System.IO;

public static class AtticAudioGenerator
{
    const int Rate = 44100;

    static void Tone(float[] left, float[] right, double start, double seconds, double hz, float gain, float pan, double decay, double vibrato)
    {
        int first = Math.Max(0, (int)(start * Rate));
        int count = Math.Min((int)(seconds * Rate), left.Length - first);
        float lg = (float)Math.Sqrt((1.0 - pan) * 0.5);
        float rg = (float)Math.Sqrt((1.0 + pan) * 0.5);
        for (int i = 0; i < count; i++)
        {
            double t = (double)i / Rate;
            double attack = Math.Min(1.0, t / 0.018);
            double release = Math.Min(1.0, (seconds - t) / 0.12);
            double bend = hz * (1.0 + vibrato * Math.Sin(2.0 * Math.PI * 4.1 * t));
            double phase = 2.0 * Math.PI * bend * t;
            double tone = Math.Sin(phase) + 0.22 * Math.Sin(phase * 2.003) + 0.08 * Math.Sin(phase * 3.01);
            float value = (float)(gain * attack * release * Math.Exp(-decay * t) * tone);
            int index = first + i;
            left[index] += value * lg;
            right[index] += value * rg;
        }
    }

    static void Pad(float[] left, float[] right, double start, double seconds, double hz, float gain, float pan)
    {
        int first = Math.Max(0, (int)(start * Rate));
        int count = Math.Min((int)(seconds * Rate), left.Length - first);
        float lg = (float)Math.Sqrt((1.0 - pan) * 0.5);
        float rg = (float)Math.Sqrt((1.0 + pan) * 0.5);
        for (int i = 0; i < count; i++)
        {
            double t = (double)i / Rate;
            double envelope = Math.Min(1.0, t / 0.45) * Math.Min(1.0, (seconds - t) / 0.65);
            double sway = 0.78 + 0.22 * Math.Sin(2.0 * Math.PI * 0.18 * t);
            double phase = 2.0 * Math.PI * hz * t;
            double value = Math.Sin(phase) + 0.55 * Math.Sin(phase * 1.004) + 0.22 * Math.Sin(phase * 0.5);
            float sample = (float)(gain * envelope * sway * value);
            int index = first + i;
            left[index] += sample * lg;
            right[index] += sample * rg;
        }
    }

    static void Air(float[] left, float[] right, double start, double seconds, float gain, int seed)
    {
        int first = Math.Max(0, (int)(start * Rate));
        int count = Math.Min((int)(seconds * Rate), left.Length - first);
        Random random = new Random(seed);
        float low = 0.0f;
        for (int i = 0; i < count; i++)
        {
            double t = (double)i / Rate;
            double envelope = Math.Min(1.0, t / 0.3) * Math.Min(1.0, (seconds - t) / 0.45);
            low = low * 0.965f + ((float)random.NextDouble() * 2.0f - 1.0f) * 0.035f;
            float swell = (float)(0.45 + 0.55 * Math.Sin(2.0 * Math.PI * 0.12 * t));
            float sample = (float)(gain * envelope * swell) * low;
            int index = first + i;
            left[index] += sample * 0.82f;
            right[index] += sample * 0.74f;
        }
    }

    static void Write(string path, float[] left, float[] right)
    {
        using (BinaryWriter writer = new BinaryWriter(File.Create(path)))
        {
            int dataBytes = left.Length * 4;
            writer.Write(new char[] { 'R', 'I', 'F', 'F' });
            writer.Write(36 + dataBytes);
            writer.Write(new char[] { 'W', 'A', 'V', 'E' });
            writer.Write(new char[] { 'f', 'm', 't', ' ' });
            writer.Write(16);
            writer.Write((short)1);
            writer.Write((short)2);
            writer.Write(Rate);
            writer.Write(Rate * 4);
            writer.Write((short)4);
            writer.Write((short)16);
            writer.Write(new char[] { 'd', 'a', 't', 'a' });
            writer.Write(dataBytes);
            for (int i = 0; i < left.Length; i++)
            {
                short l = (short)(Math.Tanh(left[i] * 1.24) * 30000.0);
                short r = (short)(Math.Tanh(right[i] * 1.24) * 30000.0);
                writer.Write(l);
                writer.Write(r);
            }
        }
    }

    static float[] Channel(int seconds) { return new float[Rate * seconds]; }

    static void Normalize(float[] left, float[] right, float targetPeak)
    {
        double peak = 0.0;
        for (int i = 0; i < left.Length; i++)
        {
            peak = Math.Max(peak, Math.Abs(left[i]));
            peak = Math.Max(peak, Math.Abs(right[i]));
        }
        if (peak < 0.000001) return;
        float gain = (float)(targetPeak / peak);
        for (int i = 0; i < left.Length; i++)
        {
            left[i] *= gain;
            right[i] *= gain;
        }
    }

    static void FadeLoopEdges(float[] left, float[] right, double seconds = 0.025)
    {
        int count = Math.Min((int)(seconds * Rate), left.Length / 2);
        if (count < 2) return;
        for (int i = 0; i < count; i++)
        {
            double t = (double)i / (count - 1);
            double fadeIn = 0.5 - 0.5 * Math.Cos(Math.PI * t);
            double fadeOut = 0.5 + 0.5 * Math.Cos(Math.PI * t);
            int tail = left.Length - count + i;
            left[i] *= (float)fadeIn;
            right[i] *= (float)fadeIn;
            left[tail] *= (float)fadeOut;
            right[tail] *= (float)fadeOut;
        }
    }

    static void MakeAmbience(string path)
    {
        int seconds = 12;
        float[] l = Channel(seconds), r = Channel(seconds);
        Pad(l, r, 0.0, seconds, 55.00, 0.052f, -0.12f);
        Pad(l, r, 0.0, seconds, 82.41, 0.024f, 0.14f);
        Air(l, r, 0.0, seconds, 0.12f, 7139);
        Tone(l, r, 0.3, 5.8, 164.81, 0.015f, -0.22f, 0.20, 0.001);
        Tone(l, r, 6.0, 5.2, 196.00, 0.013f, 0.20f, 0.22, 0.001);
        FadeLoopEdges(l, r);
        Write(path, l, r);
    }

    static void MakeTension(string path)
    {
        int seconds = 8;
        float[] l = Channel(seconds), r = Channel(seconds);
        Pad(l, r, 0.0, seconds, 46.25, 0.080f, 0.0f);
        Pad(l, r, 0.0, seconds, 69.30, 0.034f, 0.12f);
        Air(l, r, 0.0, seconds, 0.046f, 3251);
        for (int i = 0; i < 4; i++)
        {
            double t = i * 2.0;
            Tone(l, r, t, 0.75, 46.25, 0.044f, (i % 2 == 0) ? -0.12f : 0.12f, 1.8, 0.0004);
        }
        FadeLoopEdges(l, r);
        Write(path, l, r);
    }

    static void MakeStep(string path)
    {
        int seconds = 1;
        float[] l = Channel(seconds), r = Channel(seconds);
        Drum(l, r, 0.0, 0, 0.16f, -0.10f, 8841);
        Drum(l, r, 0.014, 2, 0.045f, 0.12f, 8842);
        Tone(l, r, 0.0, 0.22, 78.00, 0.095f, 0.02f, 14.0, 0.0003);
        Tone(l, r, 0.025, 0.17, 156.00, 0.035f, 0.05f, 17.0, 0.0003);
        Write(path, l, r);
    }

    static void MakeClick(string path)
    {
        int seconds = 1;
        float[] l = Channel(seconds), r = Channel(seconds);
        Drum(l, r, 0.0, 2, 0.14f, -0.12f, 2507);
        Tone(l, r, 0.0, 0.16, 1046.50, 0.080f, -0.10f, 18.0, 0.0);
        Tone(l, r, 0.022, 0.19, 1567.98, 0.042f, 0.16f, 19.0, 0.0);
        Write(path, l, r);
    }

    static void MakePickup(string path)
    {
        int seconds = 2;
        float[] l = Channel(seconds), r = Channel(seconds);
        Pad(l, r, 0.0, 1.65, 130.81, 0.032f, 0.0f);
        Tone(l, r, 0.04, 0.64, 659.25, 0.105f, -0.20f, 2.8, 0.0007);
        Tone(l, r, 0.22, 0.70, 783.99, 0.088f, 0.02f, 2.8, 0.0007);
        Tone(l, r, 0.43, 0.82, 987.77, 0.076f, 0.22f, 2.5, 0.0007);
        Tone(l, r, 0.67, 1.05, 1318.51, 0.046f, 0.08f, 2.2, 0.0007);
        Write(path, l, r);
    }

    static void MakeWhisper(string path)
    {
        int seconds = 3;
        float[] l = Channel(seconds), r = Channel(seconds);
        Air(l, r, 0.0, 2.8, 0.46f, 5501);
        Pad(l, r, 0.0, 2.75, 58.27, 0.056f, -0.12f);
        Tone(l, r, 0.20, 2.0, 116.54, 0.024f, 0.13f, 1.0, 0.007);
        Tone(l, r, 0.35, 1.7, 174.61, 0.016f, -0.20f, 1.4, 0.005);
        Write(path, l, r);
    }

    static void MakeDoor(string path)
    {
        int seconds = 3;
        float[] l = Channel(seconds), r = Channel(seconds);
        Pad(l, r, 0.0, 2.75, 55.00, 0.065f, 0.0f);
        Drum(l, r, 0.08, 0, 0.12f, 0.0f, 3349);
        Tone(l, r, 0.10, 1.85, 73.42, 0.085f, -0.08f, 1.3, 0.001);
        Tone(l, r, 0.32, 1.55, 146.83, 0.036f, 0.10f, 1.5, 0.004);
        Air(l, r, 0.0, 2.7, 0.16f, 7777);
        Write(path, l, r);
    }

    static void MakeMusicBoxNote(string path, double frequency)
    {
        int seconds = 1;
        float[] l = Channel(seconds), r = Channel(seconds);
        Tone(l, r, 0.0, 0.74, frequency, 0.15f, -0.04f, 3.2, 0.001);
        Tone(l, r, 0.008, 0.64, frequency * 2.01, 0.045f, 0.08f, 4.2, 0.0005);
        Tone(l, r, 0.015, 0.54, frequency * 3.98, 0.015f, -0.12f, 5.5, 0.0002);
        Write(path, l, r);
    }

    static void MakeTitle(string path)
    {
        int seconds = 32;
        float[] l = Channel(seconds), r = Channel(seconds);
        double beat = 0.78;
        double bar = beat * 4.0;
        double[][] chords = new double[][] {
            new double[] { 87.31, 130.81, 174.61, 220.00 },
            new double[] { 65.41, 98.00, 130.81, 164.81 },
            new double[] { 73.42, 110.00, 146.83, 174.61 },
            new double[] { 58.27, 87.31, 116.54, 146.83 },
            new double[] { 49.00, 73.42, 98.00, 116.54 },
            new double[] { 55.00, 82.41, 110.00, 130.81 }
        };
        for (int b = 0; b < 10; b++)
        {
            double start = b * bar;
            double[] chord = chords[b % chords.Length];
            double padLength = bar + (b == 9 ? 0.8 : 0.0);
            for (int n = 0; n < chord.Length; n++)
                Pad(l, r, start, padLength, chord[n], 0.055f, (n % 2 == 0) ? -0.25f : 0.25f);
            Tone(l, r, start, 2.7, chord[0] * 0.5, 0.115f, -0.22f, 0.32, 0.001);
            Tone(l, r, start + beat * 2.0, 2.5, chord[1] * 0.5, 0.09f, 0.22f, 0.38, 0.001);
            int[] arpeggio = new int[] { 1, 2, 3, 2, 1, 2, 3, 1 };
            for (int step = 0; step < 8; step++)
            {
                int note = arpeggio[step];
                double hz = chord[note] * 2.0;
                Tone(l, r, start + step * beat * 0.5, 0.62, hz, 0.045f, step % 2 == 0 ? -0.42f : 0.42f, 3.8, 0.001);
            }
        }
        int[] melody = new int[] { 587, 440, 523, 698, 659, 587, 523, 440, 587, 440, 523, 698, 784, 698, 659, 587, 523, 587, 698, 784, 698, 659, 587, 523, 587, 440, 523, 698, 784, 698, 659, 587, 523, 587, 698, 784, 698, 659, 587, 523 };
        for (int i = 0; i < melody.Length; i++)
            Tone(l, r, 1.2 + i * 0.72, 1.05, melody[i], 0.105f, (i % 3 - 1) * 0.16f, 2.1, 0.0015);
        FadeLoopEdges(l, r);
        Normalize(l, r, 0.88f);
        Write(path, l, r);
    }

    static double NoteHz(int midi)
    {
        return 440.0 * Math.Pow(2.0, (midi - 69) / 12.0);
    }

    static void Lead(float[] left, float[] right, double start, double seconds, double hz, float gain, float pan)
    {
        int first = Math.Max(0, (int)(start * Rate));
        int count = Math.Min((int)(seconds * Rate), left.Length - first);
        float lg = (float)Math.Sqrt((1.0 - pan) * 0.5);
        float rg = (float)Math.Sqrt((1.0 + pan) * 0.5);
        for (int i = 0; i < count; i++)
        {
            double t = (double)i / Rate;
            double attack = Math.Min(1.0, t / 0.035);
            double release = Math.Min(1.0, (seconds - t) / 0.09);
            double vibrato = 1.0 + 0.0022 * Math.Sin(2.0 * Math.PI * 5.2 * t);
            double phase = 2.0 * Math.PI * hz * vibrato * t;
            double voice = Math.Sin(phase) + 0.34 * Math.Sin(phase * 2.0) + 0.16 * Math.Sin(phase * 3.0) + 0.065 * Math.Sin(phase * 4.0);
            double swell = 0.84 + 0.16 * Math.Sin(2.0 * Math.PI * 2.3 * t);
            float sample = (float)(gain * attack * release * swell * voice);
            int index = first + i;
            left[index] += sample * lg;
            right[index] += sample * rg;
        }
    }

    static void Drum(float[] left, float[] right, double start, int kind, float gain, float pan, int seed)
    {
        double seconds = kind == 0 ? 0.32 : (kind == 1 ? 0.24 : (kind == 2 ? 0.16 : 1.55));
        int first = Math.Max(0, (int)(start * Rate));
        int count = Math.Min((int)(seconds * Rate), left.Length - first);
        Random random = new Random(seed);
        float previousNoise = 0.0f;
        float lg = (float)Math.Sqrt((1.0 - pan) * 0.5);
        float rg = (float)Math.Sqrt((1.0 + pan) * 0.5);
        for (int i = 0; i < count; i++)
        {
            double t = (double)i / Rate;
            float noise = (float)random.NextDouble() * 2.0f - 1.0f;
            double sample;
            if (kind == 0)
            {
                double phase = 2.0 * Math.PI * (118.0 * t - 110.0 * t * t);
                sample = Math.Sin(phase) * Math.Exp(-t * 16.0) + noise * 0.06 * Math.Exp(-t * 48.0);
            }
            else if (kind == 1)
            {
                double crisp = noise - previousNoise * 0.72;
                sample = crisp * 0.72 * Math.Exp(-t * 23.0) + 0.24 * Math.Sin(2.0 * Math.PI * 185.0 * t) * Math.Exp(-t * 18.0);
            }
            else if (kind == 2)
            {
                double crisp = noise - previousNoise * 0.82;
                sample = crisp * Math.Exp(-t * 34.0);
            }
            else
            {
                double shimmer = noise - previousNoise * 0.94;
                sample = shimmer * 0.82 * Math.Exp(-t * 3.0) + 0.10 * Math.Sin(2.0 * Math.PI * 720.0 * t) * Math.Exp(-t * 4.8);
            }
            previousNoise = noise;
            float value = (float)(gain * sample);
            int index = first + i;
            left[index] += value * lg;
            right[index] += value * rg;
        }
    }

    static int IntroChord(int bar)
    {
        int position;
        if (bar < 4) return new int[] { 0, 1, 2, 3 }[bar];
        if (bar < 12) { position = (bar - 4) % 8; return new int[] { 2, 3, 0, 1, 2, 3, 4, 5 }[position]; }
        if (bar < 20) { position = (bar - 12) % 8; return new int[] { 4, 5, 2, 1, 4, 5, 3, 5 }[position]; }
        if (bar < 28) { position = (bar - 20) % 8; return new int[] { 0, 1, 2, 3, 0, 1, 3, 1 }[position]; }
        if (bar < 32) return new int[] { 0, 1, 2, 3 }[bar - 28];
        if (bar < 40) { position = (bar - 32) % 8; return new int[] { 2, 3, 0, 1, 2, 3, 4, 5 }[position]; }
        if (bar < 48) { position = (bar - 40) % 8; return new int[] { 4, 3, 0, 5, 4, 3, 1, 5 }[position]; }
        if (bar < 56) { position = (bar - 48) % 8; return new int[] { 0, 1, 2, 3, 0, 1, 3, 1 }[position]; }
        return new int[] { 5, 3, 0, 0 }[bar - 56];
    }

    static int PhraseNote(int bar, int step, int[] verse, int[] build, int[] chorus, int[] bridge, int[] intro)
    {
        int localBar;
        if (bar < 4) return intro[(bar * 8 + step) % intro.Length];
        if (bar < 12) { localBar = bar - 4; return verse[(localBar * 8 + step) % verse.Length]; }
        if (bar < 20) { localBar = bar - 12; return build[(localBar * 8 + step) % build.Length]; }
        if (bar < 28) { localBar = bar - 20; return chorus[(localBar * 8 + step) % chorus.Length]; }
        if (bar < 32) return intro[((bar - 28) * 8 + step) % intro.Length];
        if (bar < 40) { localBar = bar - 32; return verse[(localBar * 8 + step) % verse.Length]; }
        if (bar < 48) { localBar = bar - 40; return bridge[(localBar * 8 + step) % bridge.Length]; }
        if (bar < 56) { localBar = bar - 48; return chorus[(localBar * 8 + step) % chorus.Length]; }
        int[] outro = new int[] { 81, 0, 79, 0, 77, 0, 76, 0, 74, 0, 72, 0, 76, 0, 74, 0, 72, 0, 74, 0, 77, 0, 76, 0, 74, 0, 72, 0, 74, 0, 74, 0 };
        return outro[((bar - 56) * 8 + step) % outro.Length];
    }

    static void MakeIntro(string path)
    {
        const double bpm = 128.0;
        const int totalBars = 60;
        double beat = 60.0 / bpm;
        double bar = beat * 4.0;
        double ending = totalBars * bar;
        int seconds = (int)Math.Ceiling(ending + 4.0);
        float[] l = Channel(seconds), r = Channel(seconds);
        double[][] chords = new double[][] {
            new double[] { 87.31, 130.81, 174.61, 220.00, 261.63 },
            new double[] { 65.41, 98.00, 130.81, 164.81, 196.00 },
            new double[] { 73.42, 110.00, 146.83, 174.61, 220.00 },
            new double[] { 58.27, 87.31, 116.54, 146.83, 174.61 },
            new double[] { 49.00, 73.42, 98.00, 116.54, 146.83 },
            new double[] { 55.00, 82.41, 110.00, 130.81, 164.81 }
        };
        int[] verse = new int[] {
            74,0,69,72,74,0,77,76, 74,72,69,0,72,74,77,0,
            74,0,69,72,74,0,77,79, 81,0,79,77,76,74,72,0
        };
        int[] build = new int[] {
            69,72,74,76,77,79,81,84, 81,79,77,79,81,84,86,84,
            81,84,86,88,86,84,81,79, 77,79,81,84,86,84,81,0
        };
        int[] chorus = new int[] {
            77,81,84,81,79,81,84,0, 84,86,88,86,84,81,79,77,
            76,77,79,81,84,81,79,0, 81,84,86,88,86,84,81,77
        };
        int[] bridge = new int[] {
            72,0,74,76,77,0,81,79, 77,76,74,0,72,74,77,0,
            76,77,79,81,84,81,79,77, 76,79,81,84,86,84,81,0
        };
        int[] intro = new int[] {
            74,69,72,77,76,74,72,0, 69,72,74,76,77,0,76,74,
            72,0,74,77,81,0,79,77, 76,74,72,69,74,0,72,0
        };
        int[] arpeggio = new int[] { 1, 3, 2, 4, 3, 2, 1, 2 };

        for (int b = 0; b < totalBars; b++)
        {
            double start = b * bar;
            double[] chord = chords[IntroChord(b)];
            bool introSection = b < 4;
            bool verseSection = (b >= 4 && b < 12) || (b >= 32 && b < 40);
            bool buildSection = (b >= 12 && b < 20);
            bool chorusSection = (b >= 20 && b < 28) || (b >= 48 && b < 56);
            bool bridgeSection = b >= 40 && b < 48;
            bool outroSection = b >= 56;
            float intensity = chorusSection ? 1.0f : (buildSection || bridgeSection ? 0.82f : (verseSection ? 0.64f : 0.50f));
            if (outroSection) intensity = 0.42f;

            for (int n = 0; n < chord.Length; n++)
            {
                float padGain = (introSection || outroSection ? 0.030f : 0.025f) * intensity;
                Pad(l, r, start, bar + 0.15, chord[n], n == 0 ? padGain * 1.20f : padGain, n % 2 == 0 ? -0.30f : 0.30f);
            }

            for (int beatIndex = 0; beatIndex < 4; beatIndex += 2)
            {
                double hitTime = start + beatIndex * beat;
                Tone(l, r, hitTime, 0.68, chord[0] * 0.5, 0.14f * intensity, -0.12f, 1.35, 0.0004);
                if (!introSection && !outroSection && !(bridgeSection && b < 44))
                    Drum(l, r, hitTime, 0, (chorusSection ? 0.21f : 0.15f) * intensity, 0.0f, 8100 + b * 8 + beatIndex);
            }

            for (int step = 0; step < 8; step++)
            {
                double hitTime = start + step * beat * 0.5;
                int noteIndex = arpeggio[step];
                float pluckGain = chorusSection ? 0.021f : (verseSection ? 0.035f : 0.030f);
                Tone(l, r, hitTime, 0.32, chord[noteIndex] * 2.0, pluckGain * intensity, step % 2 == 0 ? -0.38f : 0.38f, 5.4, 0.0008);
                if (chorusSection && step % 2 == 0)
                {
                    Tone(l, r, hitTime + 0.015, 0.27, chord[2] * 2.0, 0.042f, -0.18f, 3.7, 0.0006);
                    Tone(l, r, hitTime + 0.045, 0.27, chord[4] * 2.0, 0.036f, 0.18f, 3.7, 0.0006);
                }
                if (!introSection && !outroSection && step % 2 == 0)
                    Drum(l, r, hitTime, 2, (chorusSection ? 0.042f : 0.022f) * intensity, step % 4 == 0 ? -0.24f : 0.24f, 9200 + b * 8 + step);
            }

            if (!introSection && !outroSection)
            {
                for (int beatIndex = 1; beatIndex < 4; beatIndex += 2)
                {
                    if (chorusSection || buildSection || (!bridgeSection && beatIndex == 3))
                        Drum(l, r, start + beatIndex * beat, 1, (chorusSection ? 0.12f : 0.072f) * intensity, 0.10f, 10100 + b * 8 + beatIndex);
                }
            }

            if (b == 12 || b == 20 || b == 48)
                Drum(l, r, start, 3, b == 12 ? 0.14f : 0.24f, 0.12f, 11200 + b);

            for (int step = 0; step < 8; step++)
            {
                int midi = PhraseNote(b, step, verse, build, chorus, bridge, intro);
                if (midi <= 0) continue;
                double hitTime = start + step * beat * 0.5;
                float leadGain = chorusSection ? 0.105f : (buildSection || bridgeSection ? 0.082f : (verseSection ? 0.073f : 0.058f));
                if (b >= 52 && b < 56) midi += 12;
                Lead(l, r, hitTime, beat * 0.48, NoteHz(midi), leadGain, (step % 3 - 1) * 0.18f);
                Tone(l, r, hitTime, 0.18, NoteHz(midi), leadGain * 0.28f, (step % 2 == 0 ? -0.12f : 0.12f), 5.0, 0.0005);
                if (step % 2 == 0)
                    Tone(l, r, hitTime + beat * 0.54, 0.31, NoteHz(midi), leadGain * 0.20f, (step % 3 - 1) * -0.22f, 5.2, 0.0005);
            }
        }

        // Resolve the last A chord into a sustained D-minor home chord.
        double[] finalChord = new double[] { 87.31, 130.81, 174.61, 220.00, 261.63, 349.23 };
        for (int n = 0; n < finalChord.Length; n++)
            Pad(l, r, ending, 4.0, finalChord[n], n == 0 ? 0.046f : 0.034f, (n % 2 == 0) ? -0.20f : 0.20f);
        Tone(l, r, ending + 0.10, 2.7, 698.46, 0.10f, -0.08f, 1.45, 0.0005);
        Tone(l, r, ending + 0.38, 2.2, 880.00, 0.050f, 0.10f, 1.8, 0.0005);
        Air(l, r, 0.0, ending + 3.6, 0.012f, 4819);
        Normalize(l, r, 0.88f);
        Write(path, l, r);
    }

    static void MakeBoot(string path)
    {
        int seconds = 3;
        float[] l = Channel(seconds), r = Channel(seconds);
        Pad(l, r, 0.0, 2.8, 73.42, 0.10f, 0.0f);
        Tone(l, r, 0.10, 2.4, 146.83, 0.12f, -0.16f, 0.65, 0.001);
        Tone(l, r, 0.44, 2.0, 220.00, 0.085f, 0.12f, 0.82, 0.001);
        Tone(l, r, 0.82, 1.7, 293.66, 0.075f, -0.08f, 1.0, 0.001);
        Tone(l, r, 1.18, 1.5, 440.00, 0.055f, 0.18f, 1.2, 0.002);
        Air(l, r, 0.0, 2.8, 0.075f, 3107);
        Write(path, l, r);
    }

    static void MakeLoading(string path)
    {
        int seconds = 10;
        float[] l = Channel(seconds), r = Channel(seconds);
        Pad(l, r, 0.0, 9.8, 110.00, 0.075f, 0.0f);
        Pad(l, r, 0.0, 9.8, 164.81, 0.038f, 0.12f);
        Air(l, r, 0.0, 9.8, 0.09f, 1181);
        for (int i = 0; i < 10; i++)
        {
            double t = i + 0.2;
            Tone(l, r, t, 0.72, new double[] { 440, 523.25, 659.25, 587.33, 523.25 }[i % 5], 0.055f, i % 2 == 0 ? -0.25f : 0.25f, 3.2, 0.001);
        }
        FadeLoopEdges(l, r);
        Normalize(l, r, 0.72f);
        Write(path, l, r);
    }

    static void MakeMove(string path)
    {
        int seconds = 1;
        float[] l = Channel(seconds), r = Channel(seconds);
        Tone(l, r, 0.0, 0.12, 587.33, 0.15f, -0.1f, 17.0, 0.0);
        Tone(l, r, 0.025, 0.11, 880.00, 0.045f, 0.16f, 21.0, 0.0);
        Write(path, l, r);
    }

    static void MakeConfirm(string path)
    {
        int seconds = 1;
        float[] l = Channel(seconds), r = Channel(seconds);
        Tone(l, r, 0.00, 0.38, 440.00, 0.15f, -0.24f, 6.0, 0.001);
        Tone(l, r, 0.09, 0.40, 587.33, 0.13f, 0.04f, 6.0, 0.001);
        Tone(l, r, 0.18, 0.43, 698.46, 0.13f, 0.25f, 6.2, 0.001);
        Tone(l, r, 0.27, 0.48, 880.00, 0.09f, 0.08f, 6.8, 0.001);
        Write(path, l, r);
    }

    static void MakeSettings(string path)
    {
        int seconds = 1;
        float[] l = Channel(seconds), r = Channel(seconds);
        Tone(l, r, 0.00, 0.38, 587.33, 0.11f, -0.2f, 6.4, 0.001);
        Tone(l, r, 0.13, 0.40, 493.88, 0.10f, 0.0f, 6.4, 0.001);
        Tone(l, r, 0.26, 0.42, 659.25, 0.10f, 0.2f, 6.6, 0.001);
        Write(path, l, r);
    }

    static void MakeStart(string path)
    {
        int seconds = 4;
        float[] l = Channel(seconds), r = Channel(seconds);
        Pad(l, r, 0.0, 3.7, 73.42, 0.22f, 0.0f);
        Tone(l, r, 0.0, 2.8, 110.00, 0.24f, -0.22f, 0.28, 0.001);
        Air(l, r, 0.0, 3.4, 0.24f, 779);
        Tone(l, r, 0.30, 2.4, 146.83, 0.14f, -0.12f, 0.45, 0.001);
        Tone(l, r, 0.70, 2.1, 220.00, 0.12f, 0.12f, 0.5, 0.001);
        Tone(l, r, 1.10, 1.8, 293.66, 0.12f, 0.0f, 0.62, 0.001);
        Tone(l, r, 1.45, 1.6, 440.00, 0.13f, 0.16f, 0.82, 0.001);
        Write(path, l, r);
    }

    static void MakeBreath(string path)
    {
        int seconds = 3;
        float[] l = Channel(seconds), r = Channel(seconds);
        Air(l, r, 0.0, 2.75, 1.35f, 2481);
        Tone(l, r, 0.1, 2.2, 174.61, 0.035f, -0.12f, 1.1, 0.001);
        Tone(l, r, 0.2, 2.0, 261.63, 0.022f, 0.12f, 1.5, 0.001);
        Write(path, l, r);
    }

    static void MakeLantern(string path)
    {
        int seconds = 3;
        float[] l = Channel(seconds), r = Channel(seconds);
        Pad(l, r, 0.0, 2.75, 110.00, 0.055f, 0.0f);
        Air(l, r, 0.0, 2.65, 0.18f, 4927);
        Tone(l, r, 0.04, 1.65, 659.25, 0.105f, -0.16f, 2.5, 0.001);
        Tone(l, r, 0.22, 1.55, 987.77, 0.075f, 0.12f, 3.1, 0.001);
        Tone(l, r, 0.52, 1.35, 1318.51, 0.04f, 0.22f, 4.0, 0.001);
        Write(path, l, r);
    }

    static void MakeMemoryReveal(string path)
    {
        int seconds = 4;
        float[] l = Channel(seconds), r = Channel(seconds);
        Pad(l, r, 0.0, 3.8, 130.81, 0.055f, 0.0f);
        Pad(l, r, 0.0, 3.6, 196.00, 0.035f, 0.1f);
        Tone(l, r, 0.08, 0.72, 523.25, 0.12f, -0.24f, 3.2, 0.001);
        Tone(l, r, 0.38, 0.82, 659.25, 0.10f, -0.06f, 3.2, 0.001);
        Tone(l, r, 0.72, 0.90, 587.33, 0.095f, 0.12f, 3.3, 0.001);
        Tone(l, r, 1.12, 1.45, 523.25, 0.085f, 0.24f, 3.4, 0.001);
        Tone(l, r, 1.38, 1.55, 783.99, 0.040f, -0.12f, 3.8, 0.001);
        Write(path, l, r);
    }

    public static void Generate(string root)
    {
        MakeTitle(Path.Combine(root, "music", "title_theme.wav"));
        MakeIntro(Path.Combine(root, "music", "intro_theme.wav"));
        MakeBoot(Path.Combine(root, "sfx", "boot_sting.wav"));
        MakeLoading(Path.Combine(root, "music", "loading_loop.wav"));
        MakeAmbience(Path.Combine(root, "sfx", "ambience_loop.wav"));
        MakeTension(Path.Combine(root, "sfx", "tension_loop.wav"));
        MakeStep(Path.Combine(root, "sfx", "wooden_step.wav"));
        MakeClick(Path.Combine(root, "sfx", "ui_click.wav"));
        MakePickup(Path.Combine(root, "sfx", "diary_pickup.wav"));
        MakeWhisper(Path.Combine(root, "sfx", "shadow_whisper.wav"));
        MakeDoor(Path.Combine(root, "sfx", "old_door.wav"));
        double[] notes = new double[] { 261.63, 293.66, 329.63, 349.23, 392.00, 440.00, 493.88 };
        for (int i = 0; i < notes.Length; i++)
            MakeMusicBoxNote(Path.Combine(root, "sfx", "music_box_" + (i + 1) + ".wav"), notes[i]);
        MakeMove(Path.Combine(root, "sfx", "ui_move.wav"));
        MakeConfirm(Path.Combine(root, "sfx", "ui_confirm.wav"));
        MakeSettings(Path.Combine(root, "sfx", "settings_open.wav"));
        MakeStart(Path.Combine(root, "sfx", "game_start.wav"));
        MakeBreath(Path.Combine(root, "sfx", "calm_breath.wav"));
        MakeLantern(Path.Combine(root, "sfx", "lantern_glow.wav"));
        MakeMemoryReveal(Path.Combine(root, "sfx", "memory_reveal.wav"));
    }
}
'@

Add-Type -TypeDefinition $source
[AtticAudioGenerator]::Generate($audioRoot)
Write-Host "Generated original stereo WAV assets in $audioRoot"
