# Hangman Game on FPGA

This project implements the classic **Hangman game** on an **Altera Cyclone III FPGA (EP3C16F484C6)** with the **VGA port** to display the graphics on a connected monitor. 

The game was developed using **Intel Quartus II 9.0 Web Edition**, and consists of guessing a series of words without making more than 5 mistakes. The program includes several words, and once all of them are completed, the game repeats starting with the word that was played first.  

**Note:** A PS/2 keyboard is required to play the game.

---

## Functionality

Once the program starts, the Hangman game begins immediately. The first thing you will see looks similar to the image below:  

![Begining Screen](img/begining.png)

The white bars indicate the number of characters in the word to be guessed. When a key corresponding to a letter is pressed on the keyboard, the positions containing that letter in the word will be filled. If the letter is not present, a new part of the hangman is drawn:  

![Midgame Screen](img/midgame.png)

When the hangman is fully drawn, the game ends and a game-over message is displayed at the bottom of the screen:  

![Game Over Screen](docs/img/game_over.png)

> **Note:** The images shown above were generated using **artificial intelligence** to provide a cleaner visual representation. They are faithfully inspired by actual screenshots of the program running on the FPGA.