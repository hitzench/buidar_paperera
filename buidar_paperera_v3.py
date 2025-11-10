import ctypes
import sys
import tkinter as tk
from tkinter import messagebox

def is_admin():
    """Comprova si l'script s'està executant amb privilegis d'administrador."""
    try:
        return ctypes.windll.shell32.IsUserAnAdmin()
    except:
        return False

def buidar_paperera_inteligent():
    """
    Funció principal que primer comprova els permisos i després buida la paperera.
    """
    # Amaguem la finestra principal de tkinter que no volem veure.
    root = tk.Tk()
    root.withdraw()

    # --- PAS 1: Comprovació de permisos ---
    if not is_admin():
        messagebox.showerror(
            "Error de Permisos", 
            "Aquesta aplicació necessita privilegis d'Administrador per funcionar.\n\n"
            "Si us plau, fes clic dret sobre l'executable i selecciona 'Executar com a administrador'."
        )
        return # Aturem l'execució aquí mateix.

    # --- PAS 2: Si tenim permisos, intentem buidar ---
    flags = 0x1 | 0x2 | 0x4  # No confirmació, no progrés, no so.

    try:
        resultat = ctypes.windll.shell32.SHEmptyRecycleBinW(None, None, flags)
        
        if resultat == 0:
            messagebox.showinfo("Fet!", "La paperera de reciclatge s'ha buidat correctament.")
        else:
            # Si encara dona error tenint permisos, el motiu pot ser un altre.
            messagebox.showerror(
                "Error", 
                f"No s'ha pogut buidar la paperera. Codi d'error: {resultat}\n\n"
                "Això pot passar si hi ha un arxiu bloquejat o en ús dins de la paperera."
            )
            
    except Exception as e:
        messagebox.showerror("Excepció Inesperada", f"Ha ocorregut una excepció: {e}")

# Punt d'entrada de l'script.
if __name__ == "__main__":
    buidar_paperera_inteligent()