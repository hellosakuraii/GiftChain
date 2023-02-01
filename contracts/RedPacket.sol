// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;
contract RedPacket {
    struct Packet { address creator; uint256 total; uint256 remaining; uint256 claimedCount; uint256 count; bool random; mapping(address => bool) claimed; }
    mapping(bytes32 => Packet) private idToPacket;
    event RedPacketCreated(bytes32 indexed packetId, address indexed creator, uint256 total, uint256 count, bool random);
    event RedPacketClaimed(bytes32 indexed packetId, address indexed claimer, uint256 amount);
    function createRedPacket(bytes32 packetId, uint256 count, bool random) external payable {
        require(msg.value > 0, "NO_VALUE"); require(count > 0, "BAD_COUNT");
        Packet storage p = idToPacket[packetId]; require(p.creator == address(0), "EXISTS");
        p.creator = msg.sender; p.total = msg.value; p.remaining = msg.value; p.count = count; p.random = random; p.claimedCount = 0;
        emit RedPacketCreated(packetId, msg.sender, msg.value, count, random);
    }
    function _randomAmount(Packet storage p) internal view returns (uint256) {
        uint256 remainingPackets = p.count - p.claimedCount; if (remainingPackets == 1) return p.remaining;
        uint256 max = p.remaining / remainingPackets * 2;
        return 1 + (uint256(keccak256(abi.encodePacked(block.timestamp, msg.sender, p.remaining))) % max);
    }
    function claimRedPacket(bytes32 packetId) external {
        Packet storage p = idToPacket[packetId]; require(p.creator != address(0), "NOT_FOUND");
        require(!p.claimed[msg.sender], "DUP"); require(p.claimedCount < p.count && p.remaining > 0, "EMPTY");
        uint256 amount = p.random ? _randomAmount(p) : p.remaining / (p.count - p.claimedCount);
        if (amount > p.remaining) amount = p.remaining;
        p.claimed[msg.sender] = true; p.claimedCount += 1; p.remaining -= amount; payable(msg.sender).transfer(amount);
        emit RedPacketClaimed(packetId, msg.sender, amount);
    }
}
