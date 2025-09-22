shader_type canvas_item;

uniform float shake_intensity = 0.0; // Насколько сильно трясется
uniform float shake_speed = 20.0;    // Как быстро трясется

void vertex() {
	vec2 shake = vec2(0.0); // Вектор смещения
	
	if (VERTEX.y < 0.0) { // Только вершины выше центра (например, верх дерева)
		shake.x = sin(TIME * shake_speed + VERTEX.y) * shake_intensity;
	}
	
	VERTEX.xy += shake; // Применяем смещение
}