#install.packages("ggplot2")
#install.packages("showtext")
#install.packages("magick")
#install.packages("cowplot")
library(ggplot2)
library(showtext)
library(magick)
library(cowplot)

# W analizie skupilam się na relacji miedzy 
# ogolna liczba psow przebywajacych w schroniskach,
# a liczba adopcji w latach 2005-2024 aby 
# sprawdzic czy wzrost liczby psow w 
# schroniskach przeklada sie na wzrost
# liczby adopcji


font_add(family = "Hauora", regular = "Hauora-Bold.otf")
font_add(family = "Clash", regular = "ClashGrotesk-Bold.otf")

showtext_auto()

dane <- read.csv("01-schroniska_zwierzeta_polska.csv")

colnames(dane)[1] <- "Rok"
colnames(dane)[2] <- "Liczba_psow_calosc"
colnames(dane)[3] <- "Liczba_psow_adoptowanych"

wykres <- ggplot(dane, aes(x=Rok)) + 
  geom_ribbon(aes(ymin = Liczba_psow_adoptowanych, ymax = Liczba_psow_calosc,
                  fill = "Psy bez domu")) +
  geom_line(aes(y=Liczba_psow_calosc, color = "Wszystkie psy w schroniskach"),
            linewidth = 1.5) +
  geom_line(aes(y=Liczba_psow_adoptowanych, color = "Psy adoptowane ze schronisk"), linewidth = 1.5) +
  scale_y_continuous(breaks = seq(0, 160000, by = 10000), labels = scales::label_number()) +
  scale_color_manual(name = "", values = c("Wszystkie psy w schroniskach" ="#092e5a" ,
                                           "Psy adoptowane ze schronisk" = "#ed4c3f")) +
  scale_fill_manual(name = "", values = c("Psy bez domu" = "#cddbe5")) +
  labs(title = "Problem bezdomności psów w Polsce",
       subtitle = "(2005 - 2024)",
       x = "Rok", y = "Liczba psów") + 
  theme_minimal(base_family = "Hauora") +
  theme(plot.title = element_text(family = "Clash Grotesk",color ="#092e5a", size = 17, face = "bold", hjust = 0.5),
        plot.subtitle = element_text(size = 12, face = "bold", hjust = 0.5),
        legend.position = "top",legend.box = "horizontal",                
    plot.background = element_rect(fill = "#f0f4f7", color = NA), 
    panel.background = element_rect(fill = "#f0f4f7", color = NA))

# W latach 2005 - 2015 liczba psow oraz adopcji
#w schroniskach rosla, natomiast od roku 2016 mozemy
# zauwazyc drastyczny spadek liczby psow w schroniskach,
# niestety od roku 2018 mozemy zauwazyc spadek
# w liczbie adopcji psow, wracajac do poziomu sprzed 2010
# roku
