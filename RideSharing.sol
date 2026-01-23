// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RideSharing {
    
    struct Pengemudi {
        address dompet;
        string nama;
        bool terdaftar;
    }

    struct Penumpang {
        address dompet;
        string nama;
        bool terdaftar;
    }

    struct Pesanan {
        address penumpang;
        address pengemudi;
        uint256 biaya;
        bool pesananDiterima;
        bool perjalananSelesai;
        bool konfirmasiPenumpang;
        bool danaTerkirim;
    }

    mapping(address => Pengemudi) public daftarPengemudi;
    mapping(address => Penumpang) public daftarPenumpang;
    mapping(uint256 => Pesanan) public pesananPerjalanan;
    uint256 public totalPesanan;

    function registrasiPengemudi(string memory _nama) public {
        daftarPengemudi[msg.sender] = Pengemudi(msg.sender, _nama, true);
    }

    function registrasiPenumpang(string memory _nama) public {
        daftarPenumpang[msg.sender] = Penumpang(msg.sender, _nama, true);
    }

    function buatPesanan() public payable {
        require(msg.value > 0, "Biaya harus lebih dari 0");
        totalPesanan++;
        pesananPerjalanan[totalPesanan] = Pesanan({
            penumpang: msg.sender,
            pengemudi: address(0),
            biaya: msg.value,
            pesananDiterima: false,
            perjalananSelesai: false,
            konfirmasiPenumpang: false,
            danaTerkirim: false
        });
    }

    function terimaPesanan(uint256 _id) public {
        require(daftarPengemudi[msg.sender].terdaftar, "Hanya pengemudi terdaftar");
        require(pesananPerjalanan[_id].pengemudi == address(0), "Pesanan sudah diambil");
        
        pesananPerjalanan[_id].pengemudi = msg.sender;
        pesananPerjalanan[_id].pesananDiterima = true;
    }

    function selesaikanPerjalanan(uint256 _id) public {
        require(msg.sender == pesananPerjalanan[_id].pengemudi, "Hanya pengemudi pesanan ini");
        pesananPerjalanan[_id].perjalananSelesai = true;
    }

    function konfirmasiSelesai(uint256 _id) public {
        Pesanan storage p = pesananPerjalanan[_id];
        require(msg.sender == p.penumpang, "Hanya penumpang pesanan ini");
        require(p.perjalananSelesai, "Pengemudi belum lapor selesai");
        
        p.konfirmasiPenumpang = true;
        p.danaTerkirim = true;
        
        payable(p.pengemudi).transfer(p.biaya);
    }
}