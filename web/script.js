const yearSpan = document.querySelector("#year");
if (yearSpan) {
    yearSpan.textContent = new Date().getFullYear();
}

function textToList(text) {
    const list = document.createElement("ol");
    if (typeof text != "string")
        return list;

    let textSelection = "";
    for (let i = 0; i < text.length; i++) {
        const curr = text[i];

        if (curr != "[" && curr != "]")
            textSelection += curr;

        if (curr == "]") {
            const textSection = document.createElement("li");
            textSection.textContent = textSelection;
            list.appendChild(textSection);
            textSelection = "";
        }
    }
    return list;
}