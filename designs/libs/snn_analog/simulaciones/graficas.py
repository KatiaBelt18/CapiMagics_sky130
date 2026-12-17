import matplotlib.pyplot as plt
import numpy as np
from spicelib import RawRead

# 1. Cargar tu archivo .raw
raw = RawRead("encoder_tb.raw")  # <-- Cambia por el nombre de tu archivo .raw

# Imprime las trazas disponibles por si el nombre en ngspice tiene mayúsculas o subíndices distintos
print("Trazas disponibles:", raw.get_trace_names())

# 2. Extraer tiempo y señales (ajusta los nombres exactamente como aparezcan en el print)
t = np.real(raw.get_trace("time").get_wave(0)) * 1e6        # Tiempo en µs (0 a 200 µs)

# Señales de voltaje (Gráfica izquierda)
v_in = np.real(raw.get_trace("v(vin)").get_wave(0))         # V
v_in_neg = np.real(raw.get_trace("v(vin_neg)").get_wave(0)) # V
v_x1a = np.real(raw.get_trace("v(x1.a)").get_wave(0))       # V

# Señales de corriente (Gráfica derecha) -> multiplicamos por 1e9 para pasar a nA
i_vmeas = np.real(raw.get_trace("i(vmeas)").get_wave(0)) * 1e9    # nA
i_vmeas2 = np.real(raw.get_trace("i(vmeas2)").get_wave(0)) * 1e9  # nA

# 3. Configuración estética estilo LaTeX / IEEE
plt.rcParams.update({
    "font.family": "serif",
    "font.serif": ["Computer Modern Roman", "Times New Roman", "DejaVu Serif"],
    "font.size": 11,
    "axes.labelsize": 11,
    "axes.titlesize": 11.5,
    "xtick.labelsize": 10,
    "ytick.labelsize": 10,
    "legend.fontsize": 9.5,
    "axes.linewidth": 0.8,
})

fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(10.5, 3.8), dpi=300)

# --- Panel (a): Voltajes ---
ax1.plot(t, v_in, color="#D32F2F", linewidth=1.6, label=r"$V_{\mathrm{in}}$")
ax1.plot(t, v_in_neg, color="#F57C00", linewidth=1.4, linestyle="--", label=r"$V_{\mathrm{in\_neg}}$")
ax1.plot(t, v_x1a, color="#1976D2", linewidth=1.3, label=r"$V_{x1.a}$")

ax1.set_title("(a) Señales de voltaje de entrada y nodo interno", fontweight="bold", pad=10)
ax1.set_xlabel(r"Tiempo ($\mu\mathrm{s}$)")
ax1.set_ylabel(r"Voltaje ($\mathrm{V}$)")
ax1.set_xlim(0, 200)
ax1.set_ylim(-0.05, 1.9)
ax1.set_yticks([0, 0.5, 1.0, 1.5, 1.8])
ax1.grid(True, linestyle="--", alpha=0.4, linewidth=0.6)
ax1.legend(loc="center right", frameon=True, facecolor="white", framealpha=0.9)

# --- Panel (b): Corrientes ---
# Nota: Si en ngspice la corriente de fuente sale negativa, usa -i_vmeas / -i_vmeas2
ax2.plot(t, i_vmeas, color="#1976D2", linewidth=1.6, label=r"$I(\mathrm{vmeas})$")
ax2.plot(t, i_vmeas2, color="#F57C00", linewidth=1.6, linestyle="--", label=r"$I(\mathrm{vmeas2})$")

ax2.set_title("(b) Corrientes diferenciales de salida", fontweight="bold", pad=10)
ax2.set_xlabel(r"Tiempo ($\mu\mathrm{s}$)")
ax2.set_ylabel(r"Corriente ($\mathrm{nA}$)")
ax2.set_xlim(0, 200)
ax2.set_ylim(-10, 300)
ax2.set_yticks([0, 100, 200, 280])
ax2.grid(True, linestyle="--", alpha=0.4, linewidth=0.6)
ax2.legend(loc="upper center", frameon=True, facecolor="white", framealpha=0.9)

plt.tight_layout()
plt.savefig("encoder_voltajes_corrientes.pdf", bbox_inches="tight")
plt.show()