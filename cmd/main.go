package main

import (
	"context"
	"fmt"

	"github.com/ndntan911/cdms/internal/config"
	"github.com/ndntan911/cdms/internal/db"
)

func main() {
	cfg, err := config.Load()
	if err != nil {
		fmt.Println("Failed to load config:", err)
		return
	}
	ctx := context.Background()
	pool, err := db.Open(ctx, cfg.DatabaseURL, cfg.DBMaxConns)
	if err != nil {
		fmt.Println("Failed to open database:", err)
		return
	}
	defer pool.Close()

	if err := pool.Ping(ctx); err != nil {
		fmt.Println("Failed to ping database:", err)
		return
	} else {
		fmt.Println("Database connection successful")
	}
}
