#include "mesh_chat.hpp"
#include <iostream>
#include <string>
#include <thread>
#include <atomic>
#include <csignal>
#include <cstdlib>
#include <sstream>
#include <iomanip>

std::atomic<bool> running{true};

// Signal handler for clean shutdown
void signalHandler(int signal) {
    std::cout << "\nShutting down..." << std::endl;
    running = false;
}

// Print usage information
void printUsage(const std::string& program_name) {
    std::cout << "Usage: " << program_name << " [options]" << std::endl;
    std::cout << "Options:" << std::endl;
    std::cout << "  -n, --name NAME     Set the node name (default: random)" << std::endl;
    std::cout << "  -p, --port PORT     Set the service port (default: 0 = auto)" << std::endl;
    std::cout << "  -h, --help          Show this help message" << std::endl;
}

// Print command help
void printCommands() {
    std::cout << "\nAvailable commands:" << std::endl;
    std::cout << "  /list       - List connected peers" << std::endl;
    std::cout << "  /msg ID MSG - Send a private message to a peer" << std::endl;
    std::cout << "  /exit       - Exit the chat" << std::endl;
    std::cout << "  /help       - Show this help" << std::endl;
    std::cout << "\nEnter a message to broadcast to all peers" << std::endl;
}

int main(int argc, char* argv[]) {
    // Parse command line arguments
    std::string node_name;
    uint16_t service_port = 0;
    
    for (int i = 1; i < argc; ++i) {
        std::string arg = argv[i];
        if (arg == "-h" || arg == "--help") {
            printUsage(argv[0]);
            return 0;
        } else if ((arg == "-n" || arg == "--name") && i + 1 < argc) {
            node_name = argv[++i];
        } else if ((arg == "-p" || arg == "--port") && i + 1 < argc) {
            service_port = static_cast<uint16_t>(std::stoi(argv[++i]));
        } else {
            std::cerr << "Unknown option: " << arg << std::endl;
            printUsage(argv[0]);
            return 1;
        }
    }
    
    // Generate a random node name if not provided
    if (node_name.empty()) {
        std::random_device rd;
        std::mt19937 gen(rd());
        std::uniform_int_distribution<> dis(1000, 9999);
        node_name = "user" + std::to_string(dis(gen));
    }
    
    // Set up signal handlers for clean shutdown
    std::signal(SIGINT, signalHandler);
    std::signal(SIGTERM, signalHandler);
    
    // Create and start the chat
    MeshChat chat(node_name, service_port);
    
    // Set up callbacks
    chat.setMessageCallback([&chat](const std::string& peer_id, const std::string& message) {
        std::cout << "\r[" << peer_id << "] " << message << std::endl;
        std::cout << "[" << chat.getLocalNodeId() << "] " << std::flush;
    });
    
    chat.setPeerEventCallback([&chat](const std::string& peer_id, bool connected) {
        std::cout << "\r" << (connected ? "+++ " : "--- ") << peer_id << " has " 
                  << (connected ? "connected" : "disconnected") << std::endl;
        std::cout << "[" << chat.getLocalNodeId() << "] " << std::flush;
    });
    
    // Start the chat
    if (!chat.start()) {
        std::cerr << "Failed to start chat" << std::endl;
        return 1;
    }
    
    // Print welcome message
    std::cout << "=== Quantum Mesh Chat ===" << std::endl;
    std::cout << "Node ID: " << chat.getLocalNodeId() << std::endl;
    std::cout << "Type /help for a list of commands" << std::endl;
    printCommands();
    
    // Main input loop
    std::string input;
    while (running) {
        std::cout << "[" << chat.getLocalNodeId() << "] " << std::flush;
        
        if (!std::getline(std::cin, input)) {
            // Handle EOF (Ctrl+D)
            break;
        }
        
        // Process commands
        if (input.empty()) {
            continue;
        }
        
        if (input[0] == '/') {
            // Handle commands
            std::istringstream iss(input.substr(1));
            std::string cmd;
            iss >> cmd;
            
            if (cmd == "help") {
                printCommands();
            } else if (cmd == "list") {
                auto peers = chat.getConnectedPeers();
                if (peers.empty()) {
                    std::cout << "No peers connected" << std::endl;
                } else {
                    std::cout << "Connected peers (" << peers.size() << "):" << std::endl;
                    for (const auto& peer : peers) {
                        std::cout << "- " << peer << std::endl;
                    }
                }
            } else if (cmd == "msg" || cmd == "m") {
                std::string peer_id, message;
                iss >> peer_id;
                std::getline(iss, message);
                
                if (peer_id.empty() || message.empty()) {
                    std::cout << "Usage: /msg PEER_ID MESSAGE" << std::endl;
                } else {
                    if (chat.sendMessage(peer_id, message)) {
                        std::cout << "Message sent to " << peer_id << std::endl;
                    } else {
                        std::cout << "Failed to send message to " << peer_id << std::endl;
                    }
                }
            } else if (cmd == "exit" || cmd == "quit") {
                break;
            } else {
                std::cout << "Unknown command: /" << cmd << std::endl;
                printCommands();
            }
        } else {
            // Broadcast message to all peers
            size_t count = chat.broadcastMessage(input);
            if (count == 0) {
                std::cout << "No peers to receive the message" << std::endl;
            }
        }
    }
    
    // Clean up
    chat.stop();
    std::cout << "Chat stopped" << std::endl;
    
    return 0;
}
