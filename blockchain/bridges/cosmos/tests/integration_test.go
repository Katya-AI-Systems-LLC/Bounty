package main

import (
	"context"
	"testing"
)

func TestCosmosBridge_Connect(t *testing.T) {
	bridge, err := NewCosmosBridge("https://rpc.cosmos.network:443")
	if err != nil {
		t.Fatalf("Failed to create bridge: %v", err)
	}

	ctx := context.Background()
	err = bridge.Connect(ctx)
	if err != nil {
		t.Fatalf("Failed to connect: %v", err)
	}
}

func TestCosmosBridge_GetBalance(t *testing.T) {
	bridge, err := NewCosmosBridge("https://rpc.cosmos.network:443")
	if err != nil {
		t.Fatalf("Failed to create bridge: %v", err)
	}

	ctx := context.Background()
	err = bridge.Connect(ctx)
	if err != nil {
		t.Fatalf("Failed to connect: %v", err)
	}

	balance, err := bridge.GetBalance(ctx, "cosmos1...")
	if err != nil {
		t.Fatalf("Failed to get balance: %v", err)
	}

	if balance == nil {
		t.Error("Balance should not be nil")
	}
}

