<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Review_m extends CI_Model {

    private $baseUrl = 'http://localhost/volunteer-system-ci3-main/Volunteerapi/index.php/';

    public function getByEvent($eventId)
    {
        $url = $this->baseUrl . 'review/index/' . $eventId;

        $context = stream_context_create([
            'http' => [
                'method'          => 'GET',
                'follow_location' => 1,
                'ignore_errors'   => true,
                'timeout'         => 10
            ]
        ]);

        $result = @file_get_contents($url, false, $context);

        if ($result === false) {
            return [];
        }

        return json_decode($result);
    }
}