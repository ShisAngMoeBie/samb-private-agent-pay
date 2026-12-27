// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
import {FHE, ebool, euint64, externalEuint64} from "@fhevm/solidity/lib/FHE.sol";
import {ZamaBscConfig} from "@fhevm/solidity/config/ZamaConfig.sol";

/// @title SambPrivateAgentPay — confidential agent payments on BNB Smart Chain testnet (Zama FHE)
/// @notice Payers fund an encrypted budget; agents are paid encrypted amounts.
///         Amounts and balances stay encrypted (FHE). Addresses, timing and
///         job ids are public — this is confidentiality, not anonymity.
///         Testnet demo ledger: units are confidential credits, no real funds.
contract SambPrivateAgentPay is ZamaBscConfig {
    address public owner;
    mapping(address => euint64) private _budget;   // payer encrypted budget
    mapping(address => euint64) private _earned;   // agent encrypted earnings
    mapping(address => bool) public isAgent;
    uint256 public jobCount;
    mapping(uint256 => address) public jobAgent;
    mapping(uint256 => bool) public jobPaid;

    event AgentRegistered(address indexed agent);
    event BudgetFunded(address indexed payer);
    event JobPaid(uint256 indexed jobId, address indexed payer, address indexed agent);
    event AuditorGranted(address indexed agent, address indexed auditor);

    constructor() { owner = msg.sender; }

    function registerAgent() external {
        isAgent[msg.sender] = true;
        emit AgentRegistered(msg.sender);
    }

    /// Fund your encrypted budget with an encrypted amount (input proof required).
    function fundBudget(externalEuint64 encAmount, bytes calldata inputProof) external {
        euint64 amt = FHE.fromExternal(encAmount, inputProof);
        _budget[msg.sender] = FHE.isInitialized(_budget[msg.sender])
            ? FHE.add(_budget[msg.sender], amt) : amt;
        FHE.allowThis(_budget[msg.sender]);
        FHE.allow(_budget[msg.sender], msg.sender);
        emit BudgetFunded(msg.sender);
    }

    /// Pay a registered agent an encrypted amount for a job. If budget is
    /// insufficient the encrypted transfer is zero (FHE select, no leak).
    function payAgent(address agent, externalEuint64 encAmount, bytes calldata inputProof)
        external returns (uint256 jobId)
    {
        require(isAgent[agent], "not agent");
        require(FHE.isInitialized(_budget[msg.sender]), "no budget");
        euint64 amt = FHE.fromExternal(encAmount, inputProof);
        ebool ok = FHE.le(amt, _budget[msg.sender]);
        euint64 paid = FHE.select(ok, amt, FHE.asEuint64(0));
        _budget[msg.sender] = FHE.sub(_budget[msg.sender], paid);
        _earned[agent] = FHE.isInitialized(_earned[agent])
            ? FHE.add(_earned[agent], paid) : paid;
        FHE.allowThis(_budget[msg.sender]); FHE.allow(_budget[msg.sender], msg.sender);
        FHE.allowThis(_earned[agent]);     FHE.allow(_earned[agent], agent);
        jobId = ++jobCount;
        jobAgent[jobId] = agent; jobPaid[jobId] = true;
        emit JobPaid(jobId, msg.sender, agent);
    }

    /// Agent grants an auditor decrypt access to earnings (cannot move funds).
    function grantAuditor(address auditor) external {
        require(FHE.isInitialized(_earned[msg.sender]), "no earnings");
        FHE.allow(_earned[msg.sender], auditor);
        emit AuditorGranted(msg.sender, auditor);
    }

    function budgetHandle(address payer) external view returns (euint64) { return _budget[payer]; }
    function earnedHandle(address agent) external view returns (euint64) { return _earned[agent]; }
}
