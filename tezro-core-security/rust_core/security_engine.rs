use std::collections::HashMap;
use std::net::Ipv4Addr;

#[derive(Debug)]
pub struct GatewaySecurity {
    pub target_gateway: Ipv4Addr,
    pub allowed_macs: Vec<String>,
}

impl GatewaySecurity {
    pub fn new() -> Self {
        Self {
            // ٹیزرو ڈیفالٹ ٹیسٹنگ گیٹ وے آئی پی
            target_gateway: Ipv4Addr::new(192, 168, 43, 1),
            allowed_macs: vec![
                "00:0a:95:9d:68:16".to_string(),
                "3c:5a:37:f4:11:88".to_string(),
            ],
        }
    }

    /// 🚨 لوکل نیٹ ورک پر روگ ہاٹ اسپاٹ یا مشکوک گیٹ وے کا تجزیہ کرنا
    pub fn analyze_gateway(&self, current_gateway: &str, mac_address: &str) -> HashMap<String, String> {
        let mut report = HashMap::new();
        let parsed_ip: Result<Ipv4Addr, _> = current_gateway.parse();

        report.insert("engine_version".to_string(), "v2.6-RustCore".to_string());

        match parsed_ip {
            Ok(ip) => {
                if ip == self.target_gateway {
                    // اگر آئی پی میچ ہو جائے لیکن میک ایڈریس تصدیق شدہ نہ ہو تو فلیگ کریں
                    if !self.allowed_macs.contains(&mac_address.to_lowercase()) {
                        report.insert("status".to_string(), "CRITICAL_ALERT".to_string());
                        report.insert("msg".to_string(), "روگ ہاٹ اسپاٹ کی نشاندہی: آئی پی مروجہ ہے مگر میک ایڈریس مشکوک ہے!".to_string());
                    } else {
                        report.insert("status".to_string(), "SECURE".to_string());
                        report.insert("msg".to_string(), "ٹیزرو نیٹ ورک گیٹ وے محفوظ ہے اور تصدیق شدہ ہے۔".to_string());
                    }
                } else {
                    report.insert("status".to_string(), "UNKNOWN_GATEWAY".to_string());
                    report.insert("msg".to_string(), "غیر معروف وائی فائی نیٹ ورک یا بدلا ہوا آئی پی گیٹ وے۔".to_string());
                }
            }
            Err(_) => {
                report.insert("status".to_string(), "INVALID_IP_FORMAT".to_string());
                report.insert("msg".to_string(), "آئی پی فارمیٹ درست نہیں ہے۔".to_string());
            }
        }

        report
    }
}

fn main() {
    let security = GatewaySecurity::new();
    
    // ٹیسٹنگ لاگ برائے روگ ہاٹ اسپاٹ سیکیورٹی فلو
    let test_ip = "192.168.43.1";
    let suspicious_mac = "ff:ff:ff:ff:ff:ff";
    
    let analysis = security.analyze_gateway(test_ip, suspicious_mac);
    println!("🛡️ [Tezro Rust Security Engine Logging]:\n{:#?}", analysis);
}
