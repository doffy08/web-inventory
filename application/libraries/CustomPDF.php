<?php
defined('BASEPATH') or exit('No direct script access allowed');
require_once APPPATH . 'third_party/fpdf/fpdf.php';

class CustomPDF extends FPDF
{
    // Header laporan
    function Header()
    {
        $this->SetFont('Arial', 'B', 12);
        $this->Cell(0, 10, 'Sistem Inventory - Laporan', 0, 1, 'C');
        $this->Ln(2);
    }

    // Footer laporan
    function Footer()
    {
        $this->SetY(-15);
        $this->SetFont('Arial', 'I', 8);
        $this->Cell(0, 10, 'Halaman ' . $this->PageNo() . '/{nb}', 0, 0, 'C');
    }
}
