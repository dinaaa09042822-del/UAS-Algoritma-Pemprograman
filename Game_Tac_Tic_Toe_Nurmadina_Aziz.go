package main

import (
	"fmt"
)

const SIZE = 5
const WIN = 4

func tampilkanPapan(papan [SIZE][SIZE]string) {
	fmt.Println("\n===== TIC TAC TOE 5x5 =====")

	// Garis atas papan
	for i := 0; i < SIZE; i++ {
		fmt.Print("+---")
	}
	fmt.Println("+")

	// Isi papan
	for i := 0; i < SIZE; i++ {
		for j := 0; j < SIZE; j++ {
			if papan[i][j] == "" {
				fmt.Print("|   ")
			} else {
				fmt.Print("| ", papan[i][j], " ")
			}
		}
		fmt.Println("|")

		// Garis bawah setiap baris
		for j := 0; j < SIZE; j++ {
			fmt.Print("+---")
		}
		fmt.Println("+")
	}

	fmt.Println()
}

func cekPemenang(papan [SIZE][SIZE]string, simbol string) bool {
	arah := [][2]int{
		{0, 1},  // Horizontal
		{1, 0},  // Vertikal
		{1, 1},  // Diagonal kanan
		{1, -1}, // Diagonal kiri
	}

	for i := 0; i < SIZE; i++ {
		for j := 0; j < SIZE; j++ {

			if papan[i][j] != simbol {
				continue
			}

			for _, a := range arah {
				menang := true

				for k := 0; k < WIN; k++ {
					baris := i + k*a[0]
					kolom := j + k*a[1]

					if baris < 0 || baris >= SIZE ||
						kolom < 0 || kolom >= SIZE ||
						papan[baris][kolom] != simbol {
						menang = false
						break
					}
				}

				if menang {
					return true
				}
			}
		}
	}

	return false
}

func main() {
	var papan [SIZE][SIZE]string
	pemain := "X"
	jumlahLangkah := 0

	for {
		tampilkanPapan(papan)

		var baris, kolom int

		fmt.Println("Giliran pemain:", pemain)
		fmt.Print("Masukkan baris (1-5): ")
		fmt.Scan(&baris)

		fmt.Print("Masukkan kolom (1-5): ")
		fmt.Scan(&kolom)

		// Validasi posisi
		if baris < 1 || baris > SIZE ||
			kolom < 1 || kolom > SIZE {
			fmt.Println("Posisi tidak valid! Coba lagi.")
			continue
		}

		// Mengubah input menjadi indeks array
		baris--
		kolom--

		// Memeriksa apakah kotak sudah terisi
		if papan[baris][kolom] != "" {
			fmt.Println("Kotak sudah terisi! Pilih posisi lain.")
			continue
		}

		// Menempatkan simbol pemain
		papan[baris][kolom] = pemain
		jumlahLangkah++

		// Memeriksa kemenangan
		if cekPemenang(papan, pemain) {
			tampilkanPapan(papan)
			fmt.Println("SELAMAT! PEMAIN", pemain, "MENANG!")
			break
		}

		// Memeriksa hasil seri
		if jumlahLangkah == SIZE*SIZE {
			tampilkanPapan(papan)
			fmt.Println("PERMAINAN SERI!")
			break
		}

		// Mengganti pemain
		if pemain == "X" {
			pemain = "O"
		} else {
			pemain = "X"
		}
	}
}
