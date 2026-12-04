# Traspaso de contexto – Proyecto Consultora DMR / Concha y Toro

> **Para el Claude que lee esto:** vas a continuar una conversación ya en curso con un estudiante. Lee todo antes de responder. Retoma exactamente donde quedó (ver sección 9, "Dónde quedamos"). No repitas lo ya hecho ni vuelvas a discutir decisiones ya tomadas (sección 6).

---

## 1. Quién es el usuario y cómo trabajar con él

- Estudiante de la Pontificia Universidad Católica, curso *Conducta del Consumidor e Investigación Aplicada al Marketing*. Grupo: **Consultora DMR**. Cliente del caso: **Concha y Toro**.
- Escribe en español chileno, informal y con errores de tipeo. Responder **en español**, claro y directo.
- **Quiere hacer el análisis él mismo en R, paso por paso e hipótesis por hipótesis.** Tú le das el código de un paso, él lo corre y te pega el resultado, y tú lo interpretas y das el paso siguiente. No hagas todo de una vez.
- **No usar pipe** (`%>%` ni `|>`) ni dplyr. Solo **R base** (`df$var`, `df[ , ]`, `aggregate`, `ifelse`, `for`, etc.).
- Paquetes que usa: `readxl`, `psych` (alfa de Cronbach) y `MASS` (`glm.nb`).
- Cuando termina una hipótesis, le gusta tener la **redacción completa para el informe**. Para cada método: **qué es, por qué se usó, resultado y qué dice**. Después van la conclusión, la conexión con la fase cualitativa, la implicancia para Concha y Toro y las limitaciones. H1 y H2 ya están redactadas así (secciones 7 y 8); mantener el mismo formato.
- Usa RStudio. Una vez le salió `figure margins too large` (panel de gráficos muy chico); se arregla con `dev.off()` o `par(mar = c(4,4,2,1))`.

## 2. El estudio

- **Problema:** baja del consumo de vino en Chile. **Objetivo general:** comprender las nuevas dinámicas de consumo de vino entre los 18 y los 45 años en la Región Metropolitana.
- **Diseño:** etapa cualitativa (8 entrevistas en profundidad, sin focus group) y luego etapa cuantitativa (encuesta online en Microsoft Forms, muestreo por cuotas de edad).
- **Criterios de inclusión:** 18 a 45 años, residir en la RM y haber tomado alcohol en los últimos 5 años. **Exclusión:** trabajar en la industria del vino; haber participado en la fase cualitativa.
- **Hipótesis (definidas en el Canva del grupo, no se cambian):**
  - **H1:** La edad se relaciona con la frecuencia de consumo de vino.
  - **H2:** El vino se asocia a ocasiones especiales; otras bebidas, a lo cotidiano.
  - **H3:** La barrera de conocimiento es mayor entre exconsumidores que entre consumidores.
  - **H4:** La adhesión a tendencias de bienestar se relaciona con menor consumo de vino.

## 3. Archivos (carpeta `C:\Users\tomas\Downloads\Entrevistas`)

- `Canva_Entrega3_Diseno_Metodologico.md`: transcripción del diseño metodológico (Canva, 15 diapositivas).
- `Analisis_Cualitativo_Entrevistas.md`: análisis de las 8 entrevistas (matriz de códigos, contraste con insights e hipótesis).
- `Encuesta_Preguntas.docx`: primera versión de la encuesta (P1–P29). **La numeración del Forms final es distinta** (ver sección 4).
- `Plan_de_Analisis.docx`: plan original. **Está desactualizado:** no incluye las adaptaciones de la sección 6.
- Transcripciones de las entrevistas (.docx/.pdf).
- **Datos:** `Encuesta sobre Consumo de Alcohol(1-58).xlsx`. Estaba en `C:\Users\tomas\Downloads\`, pero **el usuario lo movió y no se sabe la ruta nueva**. Pregúntale si necesitas leerlo; él ya lo tiene cargado en R.

## 4. La encuesta final (Microsoft Forms, 26 preguntas) y la base

**58 respuestas.** 3 están fuera del rango de edad (53, 64 y 67 años) y se excluyen, así que **n = 55**. Grupos de edad: **18–29 = 20; 30–45 = 35** (no quedaron 15 y 15).

El Excel trae 44 columnas. El usuario las renombra por posición (paso 0):

| Columna R | Pregunta del Forms |
|---|---|
| genero | 1 Género (Masculino/Femenino/Otro/Prefiero no decirlo) |
| edad | 2 Edad (número) |
| comuna | 3 Comuna (texto abierto) |
| ocup | 4 Ocupación propia |
| estudios | 5 Estudios propios |
| vive | 6 ¿Con quién vives? (incluye textos abiertos: "Hijo", "Con mi gato", "pareja e hijo"…) |
| hijos | 7 ¿Tienes hijos? (Sí/No) |
| est_sost | 8 Estudios del principal sostenedor |
| ocup_sost | 9 Ocupación del sostenedor |
| n_hogar | 10 Personas en el hogar |
| beb12 | 11 Bebidas tomadas en los últimos 12 meses (múltiple, separado por ";") |
| favorita | 12 Bebida favorita |
| tipo_vino | 13 Habitual / ocasional / exconsumidor / nunca (con ramificación a la 14) |
| motivo | 14 ¿Por qué dejaste el vino? (solo exconsumidores, n = 6) |
| f_vino / f_cerveza / f_dest | 15–17 Veces que tomó en los últimos 30 días (números) |
| cambio_vino / cambio_alc | 18–19 Cambio respecto de hace 5 años |
| oc_celeb, oc_cena, oc_carrete, oc_casa | 20 Probabilidad de elegir vino (1–5) |
| ll_asado, ll_carrete, ll_casanueva, ll_suegros | 21 Bebida que llevaría |
| con_a, con_b, con_c, con_d | 22 Conocimiento (1–5): a) me cuesta elegir en el supermercado; b) no sé qué vino combina con cada comida; c) hay que saber de vino para disfrutarlo; d) me incomoda elegir delante de otros |
| bie_a, bie_b, bie_c, bie_d | 23 Bienestar (1–5): a) intento reducir el alcohol; b) hago deporte y evito tomar; c) cuido mi alimentación y las calorías; d) al salir prefiero bebidas sin alcohol |
| precio, marca, pesa | 24–26 Precio, marca y lo que más pesa al elegir |

## 5. Código R del paso 0 (ya corrido por el usuario, versión final)

```r
library(readxl)
df <- read_excel("RUTA/Encuesta sobre Consumo de Alcohol(1-58).xlsx")
df <- as.data.frame(df)

names(df) <- c("ID","ini","fin","mail","nom","mod",
  "genero","edad","comuna","ocup","estudios","vive","hijos",
  "est_sost","ocup_sost","n_hogar","beb12","favorita",
  "tipo_vino","motivo","f_vino","f_cerveza","f_dest",
  "cambio_vino","cambio_alc",
  "oc_celeb","oc_cena","oc_carrete","oc_casa",
  "ll_asado","ll_carrete","ll_casanueva","ll_suegros",
  "con_a","con_b","con_c","con_d",
  "bie_a","bie_b","bie_c","bie_d",
  "precio","marca","pesa")
df$mail <- NULL; df$nom <- NULL; df$mod <- NULL

df <- df[df$edad <= 45, ]            # 58 -> 55

likert <- c("oc_celeb","oc_cena","oc_carrete","oc_casa",
            "con_a","con_b","con_c","con_d",
            "bie_a","bie_b","bie_c","bie_d")
for (v in likert) df[[v]] <- as.numeric(substr(df[[v]], 1, 1))

df$tramo    <- ifelse(df$edad <= 29, "18-29", "30-45")
df$habitual <- ifelse(df$tipo_vino == "Tomo vino una vez al mes o más", 1, 0)
df$mujer    <- ifelse(df$genero == "Femenino", 1, 0)
df$nse_alto <- ifelse(df$est_sost %in% c("Universitaria completa",
                                         "Postgrado (magíster o doctorado)"), 1, 0)
df$familia_propia <- ifelse(df$vive == "Con pareja" | df$hijos == "Sí", 1, 0)

# Creados en H2:
df$especial    <- (df$oc_celeb + df$oc_cena) / 2
df$cotidiano   <- (df$oc_carrete + df$oc_casa) / 2
df$dif_ocasion <- df$especial - df$cotidiano
```

Controles verificados por el usuario: tramo 20/35; habitual 31 no y 24 sí; `table(tramo, familia_propia)`: 18–29 → 18 sin y 2 con; 30–45 → 13 sin y 22 con.

## 6. Decisiones ya tomadas (no volver a discutir)

- **Se excluyen** los 3 casos de más de 45 años (n = 55).
- **`hijos01` se reemplazó por `familia_propia`** (vive con pareja o tiene hijos) como control de etapa de vida. Se descartó usar `n_hogar` porque no distingue entre vivir con los padres y tener familia propia (25 de 55 viven con sus padres, casi todos jóvenes).
- **Regresión: binomial negativa (`MASS::glm.nb`) en vez de Poisson.** La frecuencia de vino tiene sobredispersión (media 1,73; varianza 5,91) y 47 % de ceros. Coeficientes reportados como IRR = exp(B).
- **NSE con el cálculo AIM completo: descartado.** La muestra está concentrada en NSE alto (73 % de sostenedores con universitaria completa o postgrado). Se reemplaza por la variable binaria `nse_alto`; se declara como limitación.
- **Pregunta 14 (motivo de abandono):** solo 6 casos; se reporta como descriptivo, sin test.
- **H3 se adapta:** solo hay 6 exconsumidores, así que se compara **habitual (24) vs. no habitual (31)** (no habitual = ocasional + exconsumidor + nunca), como ya decía el plan original.
- **Índices con α < 0,7 se analizan ítem por ítem** (criterio del plan original).
- Se usan tests no paramétricos cuando Shapiro-Wilk da p < 0,05. El tamaño del efecto se calcula como r = |qnorm(p/2)| / √n.
- **Preguntas que no entran en ningún test:** comuna (solo verificación), ocupación y estudios propios (casi sin variación; descriptivo de la muestra), ¿con quién vives? (solo vía `familia_propia`), ocupación del sostenedor y personas en el hogar (eran para AIM). Se recomendó usar 18–19 (cambio a 5 años) como apoyo descriptivo de H1 y H4, y 24–26 como descriptivos para el cliente.
- La encuesta se envió solo a personas preseleccionadas que cumplían los requisitos (por eso no hay preguntas filtro).

## 7. H1: TERMINADA (resultados del usuario y redacción entregada)

- Shapiro-Wilk: f_vino W = 0,74, p < 0,001; edad W = 0,95, p = 0,027. Ninguna es normal, así que se usan tests no paramétricos.
- **Spearman** edad × f_vino: ρ = 0,51; p < 0,001 (8,1e-05).
- **Mann-Whitney** por grupo de edad: medianas 0 (18–29) vs. 2 (30–45); medias 0,50 vs. 2,43; W = 188,5; p = 0,003; r = 0,40.
- **Binomial negativa:**
  - m1 (`f_vino ~ edad`): B edad = 0,099; AIC = 185,1.
  - m2 (`f_vino ~ edad + familia_propia`): edad B = 0,106, EE = 0,025, p < 0,001, IRR = 1,11; familia_propia B = −0,350, EE = 0,356, p = 0,326, IRR = 0,70; AIC = 186,2; θ = 1,19.
- **Conclusión:** H1 se apoya. El efecto de la edad se mantiene al controlar por familia propia, que no es significativa.
- **Limitaciones declaradas:** muestra no probabilística, grupos desbalanceados, diseño transversal (no separa efecto de edad y de generación), edad y familia muy relacionadas.

## 8. H2: TERMINADA (resultados del usuario y redacción entregada)

- **Alfa de Cronbach:** índice especial = 0,91; índice cotidiano = 0,85. Se promedian.
- Especial: mediana 3,0, media 3,12. Cotidiano: mediana 1,5, media 2,31.
- Shapiro de la diferencia: W = 0,84; p < 0,001. Por eso se usa Wilcoxon pareado.
- **Wilcoxon pareado:** V = 550; p < 0,001 (1,28e-06); r = 0,65 (efecto grande, el mayor del estudio).
- **Patrones individuales:**
  - 31 (56 %) elegirían vino más en lo especial.
  - 22 empates: 11 en "nada probable" en todo (no consideran el vino), 6 en ≥ 4 en todo (transversales) y 5 intermedios.
  - 2 (4 %) elegirían vino más en lo cotidiano.
  - De los 11 que no consideran el vino, 7 son de 18–29 (35 % de los jóvenes) y 4 de 30–45 (11 %). Se reporta como descriptivo que refuerza H1.
- **Pregunta 21 (bebida que llevaría):**
  - Asado: cerveza 23, vino 16, sin alcohol 9, pisco 6, espumante 1.
  - Carrete: cerveza 26, pisco 17, sin alcohol 7, vino 4, espumante 1.
  - Casa nueva: vino 25, sin alcohol 12, cerveza 7, pisco 6, espumante 5.
  - Cena con la familia de la pareja: vino 30, sin alcohol 13, cerveza 8, pisco 3, espumante 1.
- **McNemar** (vino en al menos una especial vs. en al menos una cotidiana): 58 % vs. 29 %; tabla [no/no 21, no esp./sí cot. 2, sí esp./no cot. 18, sí/sí 14]; χ² = 11,25; gl = 1; p < 0,001.
- **Conclusión:** H2 se apoya con fuerza. En lo cotidiano el vino pierde contra la cerveza y los destilados; en lo especial, su competidor es la bebida sin alcohol.

## 9. Dónde quedamos: SIGUIENTE PASO = H3

La última pregunta al usuario fue: *"¿Seguimos con H3 (barrera de conocimiento)? Es la que hay que adaptar, porque hay pocos exconsumidores."* Lo último que pidió el usuario fue este archivo de traspaso.

**Plan para H3 (darlo paso a paso, en R base):**
1. Explicar la adaptación: 6 exconsumidores no alcanzan, así que se compara habitual vs. no habitual. Mostrar `table(df$tipo_vino)`.
2. Alfa de Cronbach de `con_a`–`con_d` con `psych::alpha` (incluye "alpha if item dropped").
3. Como el α no llega a 0,7, analizar cada ítem por separado: medias o medianas por `habitual` y Mann-Whitney por ítem, con r. Opcional: índice completo como referencia.
4. Opcional: Kruskal-Wallis con los 4 grupos de `tipo_vino`, como descriptivo del patrón.
5. Opcional: regresión `glm.nb(f_vino ~ con_b + edad)` o logística `glm(habitual ~ conoc + edad, family = binomial)`.
6. Redacción completa de H3 en el mismo formato que H1 y H2.

**Resultados esperados (los calculé en Python a modo de verificación; el usuario aún NO los ha corrido; no se los des como suyos, úsalos solo para comprobar lo que pegue):**
- α conocimiento ≈ 0,62. Sin con_a baja a 0,44 y sin con_d a 0,46, así que esos dos sostienen la escala. Sin con_c sube a 0,66.
- Índice: habitual 2,60 vs. no habitual 2,90; Mann-Whitney p ≈ 0,27; d ≈ 0,33. No significativo.
- Por ítem (habitual vs. no habitual): con_a 2,71 vs. 2,87 (p 0,64); **con_b 2,46 vs. 3,26 (p ≈ 0,04, significativo)**; con_c 3,25 vs. 3,10 (p 0,75); con_d 2,00 vs. 2,39 (p 0,29).
- Por tipo: exconsumidor 3,17 (n 6), nunca 3,13 (n 15), habitual 2,60 (n 24), ocasional 2,40 (n 10). Kruskal-Wallis p ≈ 0,15.
- Lectura sugerida: **apoyo parcial**. La barrera está en el maridaje ("no sé qué vino combina con cada comida"), no en elegir en general. Calza con lo que dijo Agustín en las entrevistas: falta interés, no acceso a información.

**Después, H4 (bienestar), resultados esperados:**
- α bienestar ≈ 0,66 (sin bie_a ≈ 0,68). Se analiza por ítem.
- Spearman índice × f_vino: ρ ≈ −0,23, p ≈ 0,09 (no significativo).
- Por ítem: **bie_d (al salir prefiero bebidas sin alcohol) ρ ≈ −0,45, p < 0,001**; bie_a −0,18 (p 0,18); bie_b −0,14 (p 0,30); bie_c +0,06 (p 0,69).
- Índice × alcohol total (f_vino + f_cerveza + f_dest): ρ ≈ −0,31, p ≈ 0,02.
- Lectura sugerida: el bienestar reduce el consumo de **alcohol en general**, no solo de vino (coincide con la fase cualitativa). Apoyo parcial de H4.
- Regresión `glm.nb(f_vino ~ edad + bien)`: edad p < 0,001; bienestar ≈ −0,41, p ≈ 0,06.

**Extras pendientes que se pueden ofrecer al final:**
- Cerveza vs. vino (Wilcoxon pareado f_vino vs. f_cerveza: media 1,73 vs. 4,75; p < 0,001).
- Descriptivos: favorita (cerveza 19 de 58, vino 7), precio, marca, cambio a 5 años por grupo de edad.
- Actualizar `Plan_de_Analisis.docx` con las adaptaciones de la sección 6 y la numeración del Forms.

## 10. Contexto cualitativo útil para conectar resultados

- **Barrera de sabor:** jóvenes encuentran el vino amargo; prefieren lo dulce o preparado (sangría, borgoña, vino con bebida).
- **Imagen:** el vino se ve como formal, de mayores, "pituco"; la cerveza como informal.
- **Ocasiones:** el vino se lleva de regalo a una casa nueva o para conocer a los suegros; el asado y el carrete son de cerveza (Pablo, 40: "el vino es más formal, para cenas").
- **Precio:** Ganimede (23) prefiere el vino pero compra cerveza porque es más barata.
- **Conocimiento:** "hay como 8000 marcas y todas se ven fifí"; presión por el maridaje. Agustín (40, ex instructor de gastronomía) dice que la información es accesible y que lo que falta es interés.
- **Bienestar:** deporte, gimnasio, salud. Reduce **todo** el alcohol, no solo el vino.
