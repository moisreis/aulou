// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails

import "choices.js";

document.addEventListener("DOMContentLoaded", () => {
    const SINGLE_SELECT = document.querySelectorAll(".choices-single-select");

    SINGLE_SELECT.forEach((select) => {
        new Choices(select, {
            removeItemButton: true, // Mostra o botão "X" para remover cada item
            searchEnabled: true,    // Permite buscar opções
            placeholder: true,      // Ativa o placeholder (bom para UX)
            placeholderValue: 'Selecione uma ou mais opções', // Texto padrão
            duplicateItemsAllowed: false, // Não permite adicionar o mesmo item duas vezes
            searchResultLimit: 10,  // Limita resultados da busca (evita UI pesada)
            renderSelectedChoices: 'always', // Sempre renderiza os itens selecionados (padrão para múltiplo)
            shouldSort: true,       // Organiza as opções por ordem alfabética
            shouldSortItems: false, // NÃO muda a ordem dos itens já selecionados (bom para múltiplo)
            searchPlaceholderValue: 'Buscar...', // Placeholder dentro da busca
            itemSelectText: '',     // Remove o texto "Press to select" (fica mais limpo)
        });
    });

    const MULTIPLE_SELECTS = document.querySelectorAll(".choices-multiple-select");

    MULTIPLE_SELECTS.forEach((select) => {
        new Choices(select, {
            removeItemButton: true, // Mostra o botão "X" para remover cada item
            searchEnabled: false,  // Desativa a busca e, consequentemente, o campo de entrada
            placeholder: true,      // Ativa o placeholder (bom para UX)
            placeholderValue: 'Selecione uma ou mais opções', // Texto padrão
            duplicateItemsAllowed: false, // Não permite adicionar o mesmo item duas vezes
            searchResultLimit: 10,  // Limita resultados da busca (evita UI pesada)
            renderSelectedChoices: 'always', // Sempre renderiza os itens selecionados (padrão para múltiplo)
            shouldSort: true,       // Organiza as opções por ordem alfabética
            shouldSortItems: false, // NÃO muda a ordem dos itens já selecionados (bom para múltiplo)
            itemSelectText: '',     // Remove o texto "Press to select" (fica mais limpo)
        });
    });
});


console.log(">>> Application.js loaded correctly!");
window.appTest = "loaded"; // Prevent tree-shaking removal

