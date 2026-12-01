package config

import (
	"log"
	"os"
	"strconv"

	"github.com/joho/godotenv"
)

type Config struct {
	DatabaseURL string
	DBMaxConns  int
}

func Load() (*Config, error) {
	if err := godotenv.Load(); err != nil {
		log.Println("Failed to load .env file, using system environment variables")
	}
	return &Config{
		DatabaseURL: env("DATABASE_URL", ""),
		DBMaxConns:  envInt("DB_MAX_CONNS", 10),
	}, nil
}

func env(key, fallback string) string {
	if v, ok := os.LookupEnv(key); ok && v != "" {
		return v
	}
	return fallback
}

func envInt(key string, fallback int) int {
	if v, ok := os.LookupEnv(key); ok && v != "" {
		if iv, err := strconv.Atoi(v); err == nil {
			return iv
		}
	}
	return fallback
}
