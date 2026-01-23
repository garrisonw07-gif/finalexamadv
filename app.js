import { ethers } from "ethers";

const INFURA_ID = "YOUR_INFURA_API_KEY";
const networkName = "sepolia";

async function connectBlockchain() {
    let signer = null;
    let provider;

    if (window.ethereum) {
        document.getElementById("account").innerText = address;
        document.getElementById("network").innerText = network.name;
        document.getElementById("status").innerText = "Koneksi Berhasil!";        try {
            const accounts = await window.ethereum.request({ method: "eth_requestAccounts" });
            
            provider = new ethers.BrowserProvider(window.ethereum);
            signer = await provider.getSigner();
            
            const address = await signer.getAddress();
            const network = await provider.getNetwork();

            if (network.name !== networkName && network.chainId !== 11155111n) {
                alert("Harap pindah ke jaringan Sepolia di MetaMask!");
            }

            console.log("--- Koneksi MetaMask Berhasil ---");
            console.log("Alamat Akun Aktif:", address);
            console.log("Nama Jaringan:", network.name === "unknown" ? "Sepolia" : network.name);
            
        } catch (error) {
            console.error("User menolak koneksi atau terjadi kesalahan:", error);
        }
    } 
    
    else {
        console.log("MetaMask tidak ditemukan. Menghubungkan melalui Infura...");
        provider = new ethers.JsonRpcProvider(`https://sepolia.infura.io/v3/${INFURA_ID}`);
        
        const network = await provider.getNetwork();
        console.log("--- Koneksi Infura Berhasil ---");
        console.log("Status: Read-only (Tidak ada akun aktif)");
        console.log("Nama Jaringan:", network.name);
    }
}

connectBlockchain();