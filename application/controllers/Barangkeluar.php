<?php
defined('BASEPATH') or exit('No direct script access allowed');

class Barangkeluar extends CI_Controller
{
    public function __construct()
    {
        parent::__construct();
        cek_login();

        $this->load->model('Admin_model', 'admin');
        $this->load->library('form_validation');
    }

    public function index()
    {
        $data['title'] = "Barang Keluar";
        $data['barangkeluar'] = $this->admin->getBarangkeluar();
        $this->template->load('templates/dashboard', 'barang_keluar/data', $data);
    }

    private function _validasi()
    {
        $this->form_validation->set_rules('tanggal_keluar', 'Tanggal Keluar', 'required|trim');
        $this->form_validation->set_rules('barang_id', 'Barang', 'required');
        $this->form_validation->set_rules('jeniss_id', 'Jenis Barang', 'required');
        $this->form_validation->set_rules('keterangan', 'Keterangan', 'required');

        $input  = $this->input->post('barang_id', true);
        $barang = $this->admin->get('barang', ['id_barang' => $input]);

        // Pastikan data barang ada sebelum akses stok
        if ($barang && isset($barang['stok'])) {
            $stok = $barang['stok'];
        } else {
            $stok = 0; // default kalau tidak ada barang
        }

        $stok_valid = $stok + 1;

        $this->form_validation->set_rules(
            'jumlah_keluar',
            'Jumlah Keluar',
            "required|trim|numeric|greater_than[0]|less_than[{$stok_valid}]",
            [
                'less_than' => "Jumlah Keluar tidak boleh lebih dari {$stok}"
            ]
        );
    }

    public function add()
    {
        $this->_validasi();
        if ($this->form_validation->run() == false) {
            $data['title'] = "Barang Keluar";
            $data['jenis'] = $this->admin->get('jenis');
            $data['barang'] = $this->admin->get('barang', null, ['stok >' => 0]);

            // Mendapatkan dan men-generate kode transaksi barang keluar
            $kode = 'T-BK-' . date('ymd');
            $kode_terakhir = $this->admin->getMax('barang_keluar', 'id_barang_keluar', $kode);

            if ($kode_terakhir) {
                $kode_tambah = substr($kode_terakhir, -5, 5);
                $kode_tambah++;
            } else {
                $kode_tambah = 1; // default mulai dari 00001 kalau data belum ada
            }

            $number = str_pad($kode_tambah, 5, '0', STR_PAD_LEFT);
            $data['id_barang_keluar'] = $kode . $number;

            $this->template->load('templates/dashboard', 'barang_keluar/add', $data);
        } else {
            $input = $this->input->post(null, true);
            $insert = $this->admin->insert('barang_keluar', $input);

            if ($insert) {
                set_pesan('Data berhasil disimpan.');
                redirect('barangkeluar');
            } else {
                set_pesan('Opps ada kesalahan!', false);
                redirect('barangkeluar/add');
            }
        }
    }

    public function delete($getId)
    {
        $id = encode_php_tags($getId);

        // Pastikan ID valid
        if (empty($id)) {
            set_pesan('ID tidak valid!', false);
            redirect('barangkeluar');
            return;
        }

        // Cek apakah data ada sebelum hapus
        $cek = $this->admin->get('barang_keluar', ['id_barang_keluar' => $id]);
        if (!$cek) {
            set_pesan('Data tidak ditemukan!', false);
            redirect('barangkeluar');
            return;
        }

        // Proses hapus data
        if ($this->admin->delete('barang_keluar', 'id_barang_keluar', $id)) {
            set_pesan('Data berhasil dihapus.');
        } else {
            set_pesan('Data gagal dihapus.', false);
        }

        redirect('barangkeluar');
    }
}
