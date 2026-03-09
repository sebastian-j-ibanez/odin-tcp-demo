package main

import "client"
import "core:os"
import "server"

main :: proc() {
	if len(os.args) <= 1 {
		panic("expected a command: hello-tcp [server | client]")
	}

	switch os.args[1] {
	case "server":
		server.run_server()
	case "client":
		client.run_client()
	case:
		panic("expected 'server' or 'client'")
	}
}

