if (is_highlighted) {
    prompt_alpha = lerp(prompt_alpha, 1, 0.1);
    if (prompt_alpha > 0.99) prompt_alpha = 1;
} else {
    prompt_alpha = 0;
}