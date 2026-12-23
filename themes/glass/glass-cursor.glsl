// Glass for the cursor on the page: a clear bead of it over a character,
// which stays sharp to be read through it, bent only at the rim, its
// colours drifting apart there, with light caught all round its edge as
// the selection's glass, glass-selected.glsl, catches it.

const float RIM = 2.5;     // how far in the rim bends and catches light, in logical pixels
const float BEND = 1.5;    // how far the rim draws in from, in logical pixels
const float DRIFT = 0.6;   // how far the colours drift apart there, in logical pixels

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
	float d = iShape(fragCoord);
	vec2 n = vec2(iShape(fragCoord + vec2(1.0, 0.0)) - iShape(fragCoord - vec2(1.0, 0.0)),
	              iShape(fragCoord + vec2(0.0, 1.0)) - iShape(fragCoord - vec2(0.0, 1.0)));
	n = dot(n, n) > 0.0 ? normalize(n) : vec2(0.0, 1.0); // outward

	float edge = clamp(1.0 + d / (RIM * iScale), 0.0, 1.0); // 1 at the edge
	edge *= edge;
	vec2 lens = fragCoord - n * BEND * iScale * edge;
	vec2 drift = n * DRIFT * iScale * edge;
	vec3 color = vec3(iBackdrop(lens + drift).r, iBackdrop(lens).g, iBackdrop(lens - drift).b);

	float light = edge * (0.25 + 0.75 * abs(dot(n, normalize(vec2(-1.0, 1.0)))));
	fragColor = vec4(mix(color, vec3(1.0), light * 0.45), 1.0);
}
