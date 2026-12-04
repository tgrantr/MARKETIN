install.packages("readxl")
install.packages("MASS")
install.packages("psych")
library(readxl)
library(MASS)
library(psych)

df <- read_excel("Encuestas.xlsx")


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

df <- df[df$edad <= 45, ]

df$mail <- NULL
df$nom  <- NULL
df$mod  <- NULL

likert <- c("oc_celeb","oc_cena","oc_carrete","oc_casa",
            "con_a","con_b","con_c","con_d",
            "bie_a","bie_b","bie_c","bie_d")

for (v in likert) {
  df[[v]] <- as.numeric(substr(df[[v]], 1, 1))
}

summary(df[, likert]) 

df$tramo    <- ifelse(df$edad <= 29, "18-29", "30-45")
df$habitual <- ifelse(df$tipo_vino == "Tomo vino una vez al mes o más", 1, 0)
df$mujer    <- ifelse(df$genero == "Femenino", 1, 0)
df$familia_propia <- ifelse(df$vive == "Con pareja" | df$hijos == "Sí", 1, 0)
df$nse_alto <- ifelse(df$est_sost %in% c("Universitaria completa",
                                         "Postgrado (magíster o doctorado)"), 1, 0)
df$f_vino <- as.numeric(df$f_vino)
df$edad<- as.numeric(df$edad)


hist(df$f_vino, main = "Veces que tomó vino (30 días)", xlab = "Veces")

# H1----

#test de normalidad
shapiro.test(df$f_vino)
shapiro.test(df$edad)

#spearman
cor.test(df$edad, df$f_vino, method = "spearman", exact = FALSE)

# U de man
mw <- wilcox.test(f_vino ~ tramo, data = df, exact = FALSE)
z  <- qnorm(mw$p.value / 2)
r  <- abs(z) / sqrt(nrow(df))
r

#regresiones con dist negativa
m1 <- glm.nb(f_vino ~ edad, data = df)
m2 <- glm.nb(f_vino ~ edad + familia_propia, data = df)

# H2 ----

#ver si miden lo mismo
alpha(df[, c("oc_celeb", "oc_cena")])$total
alpha(df[, c("oc_carrete", "oc_casa")])$total

#indices por ocasion
df$especial  <- (df$oc_celeb + df$oc_cena) / 2
df$cotidiano <- (df$oc_carrete + df$oc_casa) / 2


df$dif_ocasion <- df$especial - df$cotidiano

#ver si son normales las weas ptlw no lo son
shapiro.test(df$dif_ocasion)
hist(df$dif_ocasion, main = "Especial - Cotidiano", xlab = "Diferencia")

median(df$especial)
median(df$cotidiano)

wp <- wilcox.test(df$especial, df$cotidiano, paired = TRUE, exact = FALSE)
wp

z <- qnorm(wp$p.value / 2)
r <- abs(z) / sqrt(nrow(df))
r

# prefieren vino en lo especial
sum(df$especial > df$cotidiano) 
 # da lo mismo
sum(df$especial == df$cotidiano)  
# prefieren vino en lo cotidiano
sum(df$especial < df$cotidiano)    
# empates en "nada probable"
sum(df$especial == df$cotidiano & df$especial == 1)   
# empates en "probable" o más
sum(df$especial == df$cotidiano & df$especial >= 4)   

nunca <- df$especial == 1 & df$cotidiano == 1
table(df$tramo[nunca])

table(df$ll_asado)
table(df$ll_carrete)
table(df$ll_casanueva)
table(df$ll_suegros)

vino_esp <- df$ll_casanueva == "Vino" | df$ll_suegros == "Vino"
vino_cot <- df$ll_asado == "Vino" | df$ll_carrete == "Vino"

mean(vino_esp)    # proporción que lleva vino a lo especial
mean(vino_cot)    # proporción que lleva vino a lo cotidiano

tabla <- table(vino_esp, vino_cot)
tabla
mcnemar.test(tabla)
