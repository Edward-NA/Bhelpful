<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Organizer_m extends CI_Model
{
    private $baseUrl = 'http://localhost/volunteer-system-ci3-main/Volunteerapi/index.php/';

    public function updateEvent($id, $data)
    {
        $url = $this->baseUrl . "Organizer/updateEvent/" . $id;

        $context = stream_context_create([
            'http' => [
                'method'        => 'PUT',
                'header'        => "Content-Type: application/x-www-form-urlencoded\r\n",
                'content'       => http_build_query($data),
                'ignore_errors' => true,
                'timeout'       => 10
            ]
        ]);

        $response = @file_get_contents($url, false, $context);

        if ($response === false) {
            return (object)[
                'status'  => false,
                'message' => 'Failed to connect to API'
            ];
        }

        return json_decode($response);
    }

    public function getMyEvents($userId)
    {
        $url = $this->baseUrl . "Organizer/myEvents?user_id=" . $userId;

        $context = stream_context_create([
            'http' => [
                'method'        => 'GET',
                'ignore_errors' => true,
                'timeout'       => 10
            ]
        ]);

        $response = @file_get_contents($url, false, $context);

        if ($response === false) {
            return [];
        }

        return json_decode($response);
    }
}