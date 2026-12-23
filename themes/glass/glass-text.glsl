// Glass over selected text: a clear pane laid on the page, its text left
// as sharp as it was, with light caught along the rim, which runs round
// all the lines selected as one.

const float RIM = 5.0; // how far in light catches, in logical pixels
const float BEND = 1.5; // how far the rim draws in from, in logical pixels

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
	float d = iShape(fragCoord);
	float t = clamp(1.0 + d / (RIM * iScale), 0.0, 1.0); // 1 at the edge
	vec3 color = iBackdrop(fragCoord).rgb;
	if (t > 0.0) {
		vec2 n = vec2(iShape(fragCoord + vec2(1.0, 0.0)) - iShape(fragCoord - vec2(1.0, 0.0)),
		              iShape(fragCoord + vec2(0.0, 1.0)) - iShape(fragCoord - vec2(0.0, 1.0)));
		n = dot(n, n) > 0.0 ? normalize(n) : vec2(0.0, 1.0); // outward
		color = iBackdrop(fragCoord - n * BEND * iScale * t * t).rgb;
		float light = t * t * (0.35 + 0.65 * abs(dot(n, normalize(vec2(-1.0, 1.0)))));
		color = mix(color, vec3(1.0), light * 0.4);
	}
	fragColor = vec4(color, 1.0);
}
