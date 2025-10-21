<?php
defined('BASEPATH') or exit('No direct script access allowed');

class Profile extends CI_Controller
{
    protected $user;

    public function __construct()
    {
        parent::__construct();
        cek_login();

        $this->load->model('Admin_model', 'admin');
        $this->load->library('form_validation');

        // Ambil data user dari session
        $userId = $this->session->userdata('login_session')['user'] ?? null;
        $this->user = $userId ? $this->admin->get('user', ['id_user' => $userId]) : null;
    }

    public function index()
    {
        $data['title'] = "Profile";
        $data['user']  = $this->user;
        $this->template->load('templates/dashboard', 'profile/user', $data);
    }

    private function _validasi()
    {
        $db       = $this->admin->get('user', ['id_user' => $this->input->post('id_user', true)]);
        $username = $this->input->post('username', true);
        $email    = $this->input->post('email', true);

        if ($db) {
            $uniq_username = ($db['username'] == $username) ? '' : '|is_unique[user.username]';
            $uniq_email    = ($db['email'] == $email) ? '' : '|is_unique[user.email]';
        } else {
            // Kalau user tidak ditemukan, username & email dianggap harus unik
            $uniq_username = '|is_unique[user.username]';
            $uniq_email    = '|is_unique[user.email]';
        }

        $this->form_validation->set_rules('username', 'Username', 'required|trim|alpha_numeric' . $uniq_username);
        $this->form_validation->set_rules('email', 'Email', 'required|trim|valid_email' . $uniq_email);
        $this->form_validation->set_rules('no_telp', 'Nomor Telepon', 'required|trim|numeric');
    }

    public function setting()
    {
        $this->_validasi();

        if ($this->form_validation->run() == false) {
            $data['title'] = "Profile";
            $data['user']  = $this->user;
            $this->template->load('templates/dashboard', 'profile/setting', $data);
        } else {
            $input  = $this->input->post(null, true);
            $update = $this->admin->update('user', 'id_user', $input['id_user'], $input);

            if ($update) {
                set_pesan('Perubahan berhasil disimpan.');
            } else {
                set_pesan('Perubahan tidak disimpan.', false);
            }
            redirect('profile/setting');
        }
    }

    public function ubahpassword()
    {
        $this->form_validation->set_rules('password_lama', 'Password Lama', 'required|trim');
        $this->form_validation->set_rules('password_baru', 'Password Baru', 'required|trim|min_length[3]|differs[password_lama]');
        $this->form_validation->set_rules('konfirmasi_password', 'Konfirmasi Password', 'matches[password_baru]');

        if ($this->form_validation->run() == false) {
            $data['title'] = "Ubah Password";
            $this->template->load('templates/dashboard', 'profile/ubahpassword', $data);
        } else {
            $input = $this->input->post(null, true);

            if (password_verify($input['password_lama'], userdata('password'))) {
                $new_pass = ['password' => password_hash($input['password_baru'], PASSWORD_DEFAULT)];
                $query    = $this->admin->update('user', 'id_user', userdata('id_user'), $new_pass);

                if ($query) {
                    set_pesan('Password berhasil diubah.');
                } else {
                    set_pesan('Gagal ubah password.', false);
                }
            } else {
                set_pesan('Password lama salah.', false);
            }
            redirect('profile/ubahpassword');
        }
    }
}
