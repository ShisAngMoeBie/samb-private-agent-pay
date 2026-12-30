// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

/// @title SambHookePQProof
/// @notice Builder proof: calls BNB Hooke (BEP-736) post-quantum precompiles on Chapel.
/// ML-DSA-65 at 0x71 (9,000 gas), SLH-DSA-SHA2-128s at 0x72 (30,000 gas).
/// Input: publicKey || message(32B) || signature, pure mode, empty context.
/// Returns 32-byte 1 = valid, 0 = invalid. No reward promised; testnet only.
contract SambHookePQProof {
    event Checked(string scheme, bool valid);

    bool public lastMlDsa65;
    bool public lastSlhDsa;
    uint256 public checks;

    function _check(address precompile, bytes memory input) internal returns (bool) {
        (bool ok, bytes memory out) = precompile.staticcall(input);
        bool valid = ok && out.length == 32 && abi.decode(out, (uint256)) == 1;
        checks++;
        return valid;
    }

    function checkMlDsa65(bytes calldata pk, bytes32 message, bytes calldata sig) external returns (bool) {
        require(pk.length == 1952 && sig.length == 3309, "bad lengths");
        lastMlDsa65 = _check(address(0x71), abi.encodePacked(pk, message, sig));
        emit Checked("ML-DSA-65", lastMlDsa65);
        return lastMlDsa65;
    }

    function checkSlhDsa(bytes calldata pk, bytes32 message, bytes calldata sig) external returns (bool) {
        require(pk.length == 32 && sig.length == 7856, "bad lengths");
        lastSlhDsa = _check(address(0x72), abi.encodePacked(pk, message, sig));
        emit Checked("SLH-DSA-SHA2-128s", lastSlhDsa);
        return lastSlhDsa;
    }
}
