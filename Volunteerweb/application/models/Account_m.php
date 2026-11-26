<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Account_m extends CI_Model {

    private $baseUrl = 'http://localhost/volunteer-system-ci3-main/Volunteerapi/index.php/';

    private function request($method, $endpoint, $data = [])
    {
        $url = $this->baseUrl . $endpoint;

        $httpOptions = [
            'method'        => strtoupper($method),
            'ignore_errors' => true,
            'timeout'       => 10
        ];

        if (strtoupper($method) === 'POST') {
            $httpOptions['header']  = "Content-Type: application/x-www-form-urlencoded\r\n";
            $httpOptions['content'] = http_build_query($data);
        }

        $context = stream_context_create([
            'http' => $httpOptions
        ]);

        $result = @file_get_contents($url, false, $context);

        if ($result === false) {
            return (object)[
                'status'  => false,
                'message' => 'Failed to connect to API'
            ];
        }

        return json_decode($result);
    }

    public function getProfile($userId)
    {
        return $this->request('POST', 'account/get', [
            'userId' => $userId
        ]);
    }

    public function updateProfile($userId, $data)
    {
        return $this->request('POST', 'account/update', array_merge([
            'id' => $userId
        ], $data));
    }
}