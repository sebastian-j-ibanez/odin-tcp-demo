package client

import "core:fmt"
import "core:net"

ADDR :: net.Endpoint{net.IP4_Loopback, 8005}

run_client :: proc() {
	fmt.printf("connecting to %d...", ADDR)
	socket, err := net.dial_tcp(ADDR)
	if err != nil {
		fmt.panicf("error: %w", err)
	}

	message := "hello world\n"
	buf := transmute([]u8)message
	bytes_sent, netErr := net.send_tcp(socket, buf)
	if netErr != nil {
		fmt.panicf("unable to send packet")
	}

	fmt.printf("bytes sent: %d\n", bytes_sent)
}

