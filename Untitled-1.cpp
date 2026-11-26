#include <iostream>
#include <iomanip>
#include <string>
#include <vector>

void imprimirLinea(const std::vector<int>& anchos) {
    for (int ancho : anchos) {
        std::cout << "+" << std::string(ancho, '-');
    }
    std::cout << "+\n";
}

void imprimirFila(const std::vector<std::string>& celdas, const std::vector<int>& anchos) {
    for (size_t i = 0; i < celdas.size() && i < anchos.size(); ++i) {
        std::string texto = celdas[i];
        if (texto.length() > static_cast<size_t>(anchos[i] - 2)) {
            texto = texto.substr(0, anchos[i] - 2);
        }
        std::cout << "| " << std::left << std::setw(anchos[i] - 2) << texto << " ";
    }
    std::cout << "|\n";
}

void imprimirTabla(const std::string& titulo,
                   const std::vector<std::string>& encabezados,
                   const std::vector<std::vector<std::string>>& filas,
                   const std::vector<int>& anchos) {
    std::cout << "\n=== " << titulo << " ===\n";
    imprimirLinea(anchos);
    imprimirFila(encabezados, anchos);
    imprimirLinea(anchos);

    for (const auto& fila : filas) {
        imprimirFila(fila, anchos);
    }

    imprimirLinea(anchos);
}

int main() {
    imprimirTabla(
        "REPORTE DE EMPLEADOS (EMPRESA UNI)",
        {"NumEmp", "Nombre", "ApPaterno", "ApMaterno", "FechaNac", "RFC", "NombreCentro", "DescPuesto", "EsDirectivo"},
        {
            {"1", "Jesus", "Vega", "Castro", "26/03/1988", "VECJ880326", "Tiendas Angel Flores Ropa", "Vendedor", "No"},
            {"2", "Jose", "Perez", "Lopez", "01/01/1980", "LOPJ800101", "La Primavera Cajas", "Gerente", "Si"}
        },
        {8, 12, 13, 13, 12, 15, 28, 18, 14}
    );

    std::cout << "\nPresiona Enter para salir...";
    std::cin.get();
    return 0;
}