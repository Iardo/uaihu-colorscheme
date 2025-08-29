# comment
# @version ^0.3.10
"""
@title Example token
@notice Docstring comment
"""
from vyper.interfaces import ERC20
import interfaces.Speaker as Speaker

implements: ERC20

MAX_COUNT: constant(uint256) = 10
GREETING: constant(String[32]) = "Hello, world"
OWNER: immutable(address)

event Transfer:
    sender: indexed(address)
    receiver: indexed(address)
    value: uint256

struct Holder:
    account: address
    amount: uint256

enum Status:
    ACTIVE
    INACTIVE

name: public(String[64])
balances: public(HashMap[address, uint256])
holders: DynArray[Holder, 100]
active: bool
ratio: decimal

@deploy
def __init__(supply: uint256):
    OWNER = msg.sender
    self.name = "Token"
    self.balances[msg.sender] = supply
    self.active = True
    self.ratio = 3.14

@internal
@pure
def _square(value: uint256) -> uint256:
    return value * value

@external
@view
def balance_of(account: address) -> uint256:
    return self.balances[account]

@external
@payable
@nonreentrant("lock")
def transfer_to(receiver: address, amount: uint256) -> bool:
    assert self.balances[msg.sender] >= amount, "insufficient"
    assert receiver != empty(address) and not self.active == False
    self.balances[msg.sender] -= amount
    self.balances[receiver] += self._square(amount)

    for i: uint256 in range(MAX_COUNT):
        if i % 2 == 0:
            continue
        elif i == 5:
            break
        else:
            pass

    log Transfer(msg.sender, receiver, amount)
    raw_call(receiver, b"", value=msg.value)
    return True
