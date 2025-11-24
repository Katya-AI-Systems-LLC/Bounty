#[cfg(test)]
mod tests {
    use super::*;

    #[tokio::test]
    async fn test_polkadot_bridge_connection() {
        let mut bridge = PolkadotBridge::new("wss://rpc.polkadot.io")
            .expect("Failed to create bridge");

        let result = bridge.connect().await;
        assert!(result.is_ok());
    }

    #[tokio::test]
    async fn test_polkadot_bridge_get_balance() {
        let bridge = PolkadotBridge::new("wss://rpc.polkadot.io")
            .expect("Failed to create bridge");

        let balance = bridge.get_balance("5GrwvaEF5zXb26Fz9rcQpDWS57CtERHpNehXCPcNoHGKutQY").await;
        assert!(balance.is_ok());
    }
}

