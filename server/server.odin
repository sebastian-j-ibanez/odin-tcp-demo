package server

import "core:fmt"
import "core:net"

ADDR :: net.Endpoint{net.IP4_Loopback, 8005}

run_server :: proc() {
	fmt.printf("listening at %w...", ADDR)
	socket, err := net.listen_tcp(ADDR)
	if err != nil {
		fmt.panicf("error: %w", err)
	}

	buf, allocErr := make_slice([]u8, 1024)
	if allocErr != nil {
		fmt.panicf("allocation failed")
	}

	client, _, acceptErr := net.accept_tcp(socket)
	if acceptErr != nil {
		fmt.panicf("unable to accept connection: %w", acceptErr)
	}

	bytes_recv, netErr := net.recv_tcp(client, buf)
	if netErr != nil {
		fmt.panicf("unable to receive packet: %w", netErr)
	}

	fmt.printf("bytes received: %d\n", bytes_recv)
	fmt.printf("message: %s\n", string(buf))
}

