// Only close if it's currently open (or finish opening first)
if (state == "open" || state == "opening") {
    state = "closing";
}
